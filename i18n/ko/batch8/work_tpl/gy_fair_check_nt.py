#!/usr/bin/env python3
"""亂葬崗推理公平：全詞彙窮舉（用遊戲實際語言表：index → key → 譯文，同遊戲查表一樣）
用法：python3 gy_fair_check.py [--godot <godot 目錄>] [--tab <build_tables 可讀表目錄>]
檢查（每種語言 zh_Hans／en／ja／ko × 兩個模式：現行表〔新專用 key 未譯，退回共用 key〕／注入 new_templates_C.json 建議譯法）：
  A 碑文包含：28 碑文 × 46 碎片，「碎片譯文 ⊂ 碑文譯文」⇔ 中文（大細楷都查）；28 碑文譯文互不相同
  B 一對一：20 姓、14 職業、14 祭品、7 年代顯示互不相同（大細楷不分）
  C 模板：GY_TPL 每個模板有譯文、佔位符同中文一樣
  D 線索句窮舉：所有可能線索（每類型 × 每模板 × 全部值 × ①–⑤）中文句 → 顯示句，必須一對一（兩句唔同中文唔會顯示成同一句）
"""
import json, re, sys, os, itertools
def arg(n, d):
    return sys.argv[sys.argv.index(n) + 1] if n in sys.argv else d
GD = arg('--godot', os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')))
TAB = arg('--tab', '/tmp/c_tab')
src = open(os.path.join(GD, 'native/graveyard.gd'), encoding='utf-8').read()
def const(name):
    m = re.search(r'^const %s :?= (.*)$' % name, src, re.M)
    return json.loads(m.group(1).replace('null', 'null'))
JOBS = {}
for m in re.finditer(r'^\t"([^"]+)": \{"ep": (\[\[.*?\]\]), "last": "([^"]*)"\}', src, re.M):
    JOBS[m.group(1)] = json.loads(m.group(2))
SURN = const('GY_SURN'); OFF = const('GY_OFFERS'); DEC = const('GY_DEC'); ROWW = const('GY_ROWW')
SIDEW = ["左側", None, "右側"]
SURN_K = const('GY_SURN_K'); JOB_K = const('GY_JOB_K'); OFF_K = const('GY_OFFER_K'); DEC_K = const('GY_DEC_K')
TPL = json.loads(re.search(r'^const GY_TPL := (\{.*?^\})', src, re.M | re.S).group(1).replace('\n', '').replace('\t', '').replace(',}', '}'))
TAGS = ["①", "②", "③", "④", "⑤"]
assert len(JOBS) == 14 and list(JOBS) == [k[len('亂葬崗〔職業〕'):] for k in JOB_K], '職業鍵次序同 GY_JOB_K 唔一致'
assert [k[len('亂葬崗〔姓〕'):] for k in SURN_K] == SURN and [k[len('亂葬崗〔祭品〕'):] for k in OFF_K] == OFF
idx = json.load(open(os.path.join(TAB, 'index.json')))
DISP = set(idx['disp'])
NT = json.load(open(arg("--nt", os.path.join(GD, "tools/i18n/new_templates_C.json")), encoding="utf-8"))
PH = re.compile(r'\{[A-Za-z]+\}')
def mk(loc, prop):
    t = json.load(open(os.path.join(TAB, loc + '.json')))
    extra = {e['zh_hant']: e['proposed'][loc] for e in NT if prop and loc in e.get('proposed', {})}
    def N(z):   # 同 DB._nf：查唔到 → 原文；dict_key／internal 只喺顯示層換 → 原文
        if z in extra: return extra[z]
        k = idx['zh'].get(z) or idx['yue'].get(z)
        if k is None or k in DISP: return z
        return t.get(k, z)
    def TX(z):   # 顯示層 tx()：dict_key 都換
        k = idx['zh'].get(z) or idx['yue'].get(z)
        return t.get(k, z) if k else z
    def CK(ck, z):
        r = N(ck)
        if r != ck: return r
        f = N(z)
        return TX(z) if f == z else f
    return N, CK
def run(loc, prop):
    N, CK = mk(loc, prop)
    err = []
    sn = {s: CK(SURN_K[i], s) for i, s in enumerate(SURN)}
    jb = {j: CK(JOB_K[i], j) for i, j in enumerate(JOBS)}
    of = {o: CK(OFF_K[i], o) for i, o in enumerate(OFF)}
    dc = {d: CK(DEC_K[d], DEC[d]) for d in range(2, 9)}
    coll = {}
    for nm, mp in [('姓', sn), ('職業', jb), ('祭品', of), ('年代', dc)]:
        rev = {}
        for z, v in mp.items(): rev.setdefault(v.lower(), []).append(z)
        c = [v for v in rev.values() if len(v) > 1]
        if c: coll[nm] = c
    # A
    eps = [(j, e) for j in JOBS for e, _ in JOBS[j]]
    frags = sorted({q for j in JOBS for _, ks in JOBS[j] for q in ks})
    fsrc = [(j, e, q) for j in JOBS for e, ks in JOBS[j] for q in ks]
    pairs = 0; info = []
    for je, e in eps:
        E = N(e)
        for jq, eq, q in fsrc:
            Q = N(q); a = q in e
            bad = (Q in E) != a or (Q.lower() in E.lower()) != a
            if jq == je and eq != e:   # 同一職業另一句碑文：職業一盤唔重複，呢對永遠唔會同盤出現
                if bad: info.append('（唔會同盤，唔影響）%s ⊂ %s' % (Q, E))
                continue
            pairs += 1
            if bad: err.append('碑文包含 %s ⊂ %s：中文 %s、譯 %s／%s' % (Q, E, a, Q in E, Q.lower() in E.lower()))
    if len({N(e) for _, e in eps}) != len(eps): err.append('碑文譯文有重複')
    # C
    for tp, arr in TPL.items():
        for s in arr:
            d = N(s)
            if d == s and loc != 'zh_Hans': err.append('模板冇譯 %s' % s)
            if sorted(PH.findall(d)) != sorted(PH.findall(s)): err.append('模板佔位符唔同 %s → %s' % (s, d))
    # D 全部可能線索句
    def vals(tp):
        if tp in ('job_is', 'job_not', 'ojob_not'): return list(JOBS)
        if tp in ('off_is', 'off_not'): return OFF
        if tp in ('quote', 'quote_not'): return frags
        if tp == 'age': return list(range(2, 9))
        if tp == 'surname': return SURN
        if tp in ('row_is', 'row_not'): return [0, 1, 2]
        if tp in ('side_is', 'side_not'): return [0, 2]
        if tp in ('tree', 'tree_not', 'same_row'): return [None]
        if tp == 'rel': return ['up', 'down', 'left', 'right']
        if tp == 'died': return ['early', 'late']
    DIR = {"up": "上面", "down": "下面", "left": "左邊", "right": "右邊"}
    def fill(s, tp, v, j, disp):
        def rep(s, p, x):
            i = s.find(p)
            return s if i < 0 else s[:i] + x + s[i + len(p):]
        if disp: s = N(s)
        r = {'{job}': (jb[v] if disp else v) if tp in ('job_is', 'job_not', 'ojob_not') else None,
             '{off}': (of[v] if disp else v) if tp in ('off_is', 'off_not') else None,
             '{q}': (N(v) if disp else v) if tp in ('quote', 'quote_not') else None,
             '{d}': (dc[v] if disp else DEC[v]) if tp == 'age' else None,
             '{sn}': (sn[v] if disp else v) if tp == 'surname' else None,
             '{row}': (N(ROWW[v]) if disp else ROWW[v]) if tp in ('row_is', 'row_not') else None,
             '{side}': (N(SIDEW[v]) if disp else SIDEW[v]) if tp in ('side_is', 'side_not') else None,
             '{J}': TAGS[j] if j is not None else None,
             '{dir}': (N(DIR[v]) if disp else DIR[v]) if tp == 'rel' else None,
             '{when}': (N('早走' if v == 'early' else '晚走') if disp else ('早走' if v == 'early' else '晚走')) if tp == 'died' else None}
        for p, x in r.items():
            if x is not None and p in s: s = rep(s, p, x)
        return s
    lines = {}; nlines = 0; brace = 0
    for tp, arr in TPL.items():
        for s in arr:
            js = [None] if '{J}' not in s else range(5)
            for v in vals(tp):
                for j in js:
                    z = fill(s, tp, v, j, False); d = fill(s, tp, v, j, True); nlines += 1
                    if PH.search(d): brace += 1
                    if d in lines and lines[d] != z: err.append('線索句撞：「%s」／「%s」→ %s' % (lines[d], z, d))
                    lines[d] = z
    return {'pairs': pairs, 'lines': nlines, 'brace': brace, 'coll': coll, 'err': err, 'info': info}
tot = 0
for prop in (False, True):
    print('==== %s ====' % ('注入建議譯法（模擬翻譯組交貨）' if prop else '現行語言表（新專用 key 未譯 → 退回共用 key；遊戲開局 disp_ok 會避開撞字盤面）'))
    for loc in ['zh_Hans', 'en', 'ja', 'ko']:
        r = run(loc, prop)
        print('%-7s 碑文對 %d、線索句 %d、殘留佔位 %d、錯誤 %d、撞字 %s' % (loc, r['pairs'], r['lines'], r['brace'], len(r['err']), json.dumps(r['coll'], ensure_ascii=False) if r['coll'] else '0'))
        for e in r['err'][:8]: print('   ', e)
        for e in r['info'][:4]: print('    info', e)
        if prop: tot += len(r['err']) + len(r['coll']) + r['brace']
        else: tot += len(r['err']) + r['brace']
print('TOTAL_ERR', tot)
