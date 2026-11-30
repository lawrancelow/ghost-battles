#!/usr/bin/env python3
"""i18n 句型模板抽取（第三階段前清理）
程式入面「拼接句」（"還差" + str(n) + "個"）同 printf 格式句（"好評 %s/%s" % [...]）喺遊戲顯示時已經係一整句，
語言表逐字查唔中。呢個工具由源碼抽出「句型模板」：字面部分照留，變數位置換成 {0}{1}…
例：  "把" + RNAME[k] + "從" + s_(def.short) + "趕走了！"   →  把{0}從{1}趕走了！
      "好評 %s/%s" % [a, b]                              →  好評 {0}/{1}
譯者照模板譯（可以自由調位：Drove {0} out of {1}!），遊戲執行時 DB._tl_tpl() 用模板對整句做匹配、
拆出變數、逐個再查表，再填入譯文模板——所以唔使改 780 個程式位，粵語／繁中模式完全唔經呢條路（零改動）。
用法：templates.py <godot 目錄> <輸出 strings_tpl.json>
"""
import os, re, sys, json, hashlib, collections

ROOT, OUT = sys.argv[1], sys.argv[2]
CJK = re.compile(r'[㐀-鿿豈-﫿]')
FMT = re.compile(r'%(?:%|[-+ 0#]*\d*(?:\.\d+)?[sdifxXeEgGc])')
TOK = re.compile(r'''
   (?P<str>"(?:[^"\\]|\\.)*")
 | (?P<num>\d+(?:\.\d+)?)
 | (?P<id>[A-Za-z_][A-Za-z_0-9]*)
 | (?P<op>==|!=|<=|>=|\+=|-=|\*=|/=|->|:=|&&|\|\||[-+*/%<>=!:,.()\[\]{}&|^~@$])
 | (?P<ws>\s+)
''', re.X)
STOP_KW = {'if', 'else', 'and', 'or', 'not', 'in', 'return', 'elif', 'while', 'for', 'var', 'match', 'is', 'as', 'await', 'func', 'const'}
STOP_OP = {',', ':', '=', '==', '!=', '<', '>', '<=', '>=', '+=', '-=', '*=', '/=', '&&', '||', ';', '->', ':='}
OPEN, CLOSE = '([{', ')]}'

def unesc(s):
    try: return json.loads(s)
    except Exception: return s[1:-1]

def tokens(line):
    out, i = [], 0
    while i < len(line):
        m = TOK.match(line, i)
        if not m: out.append(('op', line[i])); i += 1; continue
        k = m.lastgroup
        if k != 'ws': out.append((k, m.group()))
        i = m.end()
    return out

def strip_comment(line):
    q = False; i = 0
    while i < len(line):
        c = line[i]
        if c == '\\' and q: i += 2; continue
        if c == '"': q = not q
        if c == '#' and not q: return line[:i]
        i += 1
    return line

def operand_right(T, i):
    """由 T[i] 開始向右取一個加法運算元，回傳結束位（不含）"""
    d = 0; j = i
    if j < len(T) and T[j][1] in ('-', '+', 'not'): j += 1
    while j < len(T):
        k, v = T[j]
        if v in OPEN: d += 1
        elif v in CLOSE:
            if d == 0: break
            d -= 1
        elif d == 0 and (v in ('+', '-') or v in STOP_OP or (k == 'id' and v in STOP_KW)): break
        j += 1
    return j

def operand_left(T, i):
    """T[i] 係某運算元最後一個 token，向左搵運算元開頭"""
    d = 0; j = i
    while j >= 0:
        k, v = T[j]
        if v in CLOSE: d += 1
        elif v in OPEN:
            if d == 0: break
            d -= 1
        elif d == 0 and (v in ('+', '-') or v in STOP_OP or (k == 'id' and v in STOP_KW)): break
        j -= 1
    return j + 1

def fmt_tpl(s):
    """printf 句 → 模板；冇佔位符回 None"""
    n = [0]
    if not FMT.search(s.replace('%%', '')): return None
    def rep(m):
        if m.group() == '%%': return '%'
        r = '{%d}' % n[0]; n[0] += 1; return r
    return FMT.sub(rep, s)

def esc_braces(s): return s.replace('{', '｛').replace('}', '｝') if ('{' in s or '}' in s) else s

found = collections.OrderedDict()
def add(tpl, ref, ctx, kind):
    if not CJK.search(re.sub(r'\{\d+\}', '', tpl)): return
    if re.search(r'<[a-zA-Z/][^>]*>', tpl): return   # HTML（舊網頁版拼字），唔經 DB.N 出口
    if not re.search(r'\{\d+\}', tpl): return
    lits = re.split(r'\{\d+\}', tpl)
    if sum(len(CJK.findall(x)) for x in lits) < 1: return
    e = found.setdefault(tpl, {'tpl': tpl, 'kind': kind, 'refs': [], 'n_refs': 0})
    e['n_refs'] += 1
    if len(e['refs']) < 6: e['refs'].append({'at': ref, 'ctx': ctx[:220]})

def scan_line(line, ref):
    T = tokens(line)
    used = set()
    for i, (k, v) in enumerate(T):
        if k != 'str' or i in used: continue
        s = unesc(v)
        # printf 句：字面後面緊接 %
        if i + 1 < len(T) and T[i + 1][1] == '%':
            t = fmt_tpl(s)
            if t: add(esc_braces_keep(t), ref, line.strip(), 'fmt')
        if not CJK.search(s): continue
        # + 拼接鏈
        st = i
        while st >= 2 and T[st - 1][1] == '+':
            a = operand_left(T, st - 2)
            if a >= st - 1: break
            st = a
        en = i + 1
        while en < len(T) and T[en][1] == '+':
            en = operand_right(T, en + 1)
        if st == i and en == i + 1: continue
        # 拆運算元
        parts = []; j = st; cur = []; d = 0
        seg = T[st:en]
        ops = []; buf = []
        for (kk, vv) in seg:
            if vv in OPEN: d += 1
            elif vv in CLOSE: d -= 1
            if d == 0 and vv == '+' and buf:
                ops.append(buf); buf = []; continue
            buf.append((kk, vv))
        if buf: ops.append(buf)
        tpl = ''; n = 0; prev_hole = False; nlit = 0
        for op in ops:
            if len(op) == 1 and op[0][0] == 'str':
                tpl += esc_braces(unesc(op[0][1])); prev_hole = False; nlit += 1
            else:
                if not prev_hole: tpl += '{%d}' % n; n += 1
                prev_hole = True
        for q in range(st, en): used.add(q)
        if n and nlit: add(tpl, ref, line.strip(), 'concat')

def esc_braces_keep(t):
    # printf 轉出嚟嘅 {n} 係佔位；原句本身嘅 { } 已喺 fmt_tpl 前處理
    return t

SKIP_TOP = ('.godot', 'tools', 'addons', 'jsgen')
for dp, ds, fs in os.walk(ROOT):
    rd = os.path.relpath(dp, ROOT)
    if rd.startswith(SKIP_TOP) or '/.godot' in dp: continue
    for f in sorted(fs):
        if not f.endswith('.gd') or f.endswith('_test.gd') or f.startswith('test_'): continue
        p = os.path.join(dp, f); r = os.path.relpath(p, ROOT)
        if r.startswith(('ui/selftest', 'core/tester')): continue
        for no, raw in enumerate(open(p, encoding='utf-8', errors='ignore'), 1):
            line = strip_comment(raw.rstrip('\n'))
            if '"' not in line or not CJK.search(line): continue
            if re.search(r'\b(print|push_error|push_warning|printerr|assert)\s*\(', line): continue
            try: scan_line(line, '%s:%d' % (r, no))
            except Exception as ex: print('skip', r, no, ex, file=sys.stderr)

arr = []
for t, e in found.items():
    e['key'] = 'tpl.' + hashlib.sha1(t.encode()).hexdigest()[:10]
    e['holes'] = len(set(re.findall(r'\{(\d+)\}', t)))
    arr.append(e)
os.makedirs(os.path.dirname(os.path.abspath(OUT)), exist_ok=True)
json.dump({'_note': '句型模板（拼接句＋printf 句）。tpl＝繁中模板，{0}{1}…＝變數位（數字、名、另一句）；譯文要保留全部 {n}，可以調次序。kind：concat＝程式用 + 拼、fmt＝printf 格式。遊戲：DB._tl_tpl() 對整句匹配後填入譯文模板，變數逐個再查表。',
           'items': arr}, open(OUT, 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
c = collections.Counter(e['kind'] for e in arr)
print(json.dumps({'templates': len(arr), 'by_kind': c, 'refs': sum(e['n_refs'] for e in arr)}, ensure_ascii=False))
