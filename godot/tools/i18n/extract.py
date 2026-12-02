#!/usr/bin/env python3
"""過勞鬼大作戰 i18n 抽字工具（第一階段）
用法：python3 extract.py <godot 專案目錄> <輸出目錄>
把全部玩家看得見的文字抽成 key＋繁中＋粵語表，分類輸出 strings_<類>.json，並附簡中初稿（OpenCC t2s＋人工規則）。
不改遊戲任何檔案。"""
import os, re, sys, json, hashlib, collections
import opencc

ROOT, OUT = sys.argv[1], sys.argv[2]
WITH_JSGEN = '--with-jsgen' in sys.argv
HERE = os.path.dirname(os.path.abspath(__file__))
CJK = re.compile(r'[㐀-鿿豈-﫿]')
TAG = re.compile(r'<[^>]+>')
def has_cjk(s): return isinstance(s, str) and CJK.search(TAG.sub('', s)) is not None
def ncjk(s): return len(CJK.findall(TAG.sub('', s)))
def J(p): return json.load(open(os.path.join(ROOT, p), encoding='utf-8'))
def rel(p): return os.path.relpath(p, ROOT)

# ---------- 對照表（粵→中、中→粵）----------
core = J('data/core.json'); story = J('data/story_v2.json')
Y2Z = {}
for d in (core.get('LANG_ZH', {}), J('data/lang_zh.json'), story.get('zh', {})):
    for k, v in d.items():
        if isinstance(v, str) and v: Y2Z[k] = v
Z2Y = {k: v for k, v in story.get('yue', {}).items() if isinstance(v, str) and v}
FEM = {k: v for k, v in J('data/fem.json').items() if not k.startswith('_') and isinstance(v, str)}
SKIP_TABLE = {('data/core.json', 'LANG_ZH'), ('data/story_v2.json', 'zh'), ('data/story_v2.json', 'yue'),
              ('data/story_v2.json', 'subs')}
SKIP_FILES = {'data/lang_zh.json', 'data/fem.json', 'data/selftest_save.json', 'data/img_alias.json',
              'data/rigs.json', 'data/limbdata.json', 'data/meshanim_rig.json', 'data/n30_rigs_def.json',
              'data/puppet_rigs.json', 'data/cg_review.json', 'data/cg_scene_map.json', 'data/title_layers.json'}

# ---------- 講者集合 ----------
SPK = set(core.get('SPEAKER_ART', {}).keys()) | {'旁白', '系統', '內文', '我'}
def scan_spk(o):
    if isinstance(o, dict):
        for k, v in o.items():
            if k in ('lines', 'm', 'f') and isinstance(v, list):
                for ln in v:
                    if isinstance(ln, list) and len(ln) >= 2 and isinstance(ln[0], str) and len(ln[0]) <= 8 and \
                       (isinstance(ln[1], list) or (isinstance(ln[1], str) and len(ln[1]) > len(ln[0]))):
                        SPK.add(ln[0])
            scan_spk(v)
    elif isinstance(o, list):
        for v in o: scan_spk(v)
scan_spk(story); scan_spk(core.get('SCENES', {}))
for f in ('skits', 'bm_scenes', 'mv_story', 'standup'):
    try: scan_spk(J('data/nat/%s.json' % f))
    except Exception: pass

# ---------- 分類 ----------
STORY_FILES = {'data/story_v2.json', 'data/nat/skits.json', 'data/nat/bm_scenes.json', 'data/nat/mv_story.json',
               'data/nat/standup.json', 'data/nat/phone.json', 'data/nat/newghost.json', 'data/nat/newghost2.json'}
CHAT_FILES = {'data/nat/chatter_data.json', 'data/nat/taunts.json', 'data/nat/presence_data.json',
              'data/market_lines.json', 'data/tavern.json', 'data/market_fun.json', 'data/nat/bonds_data.json'}
QUEST_FILES = {'data/quests.json', 'data/nat/kpi.json', 'data/nat/chain.json', 'data/nat/offer_jobs.json'}
GHOST_TOP = {'GHOSTS', 'ENEMY_T', 'FODDER', 'FODDER_PERS', 'NICKS'}
GHOST_FILES = {'data/nat/patrol_ghosts.json', 'data/nat/legion.json', 'data/nat/codex.json', 'data/nat/wild2.json',
               'data/nat/roles.json', 'data/nat/yinbing.json'}
NAME_KEYS = {'n', 'name', 'nm', 'title', 'label', 'tag', 'lbl', 'short', 'cn'}
def cat_json(path, top, key, s):
    if path in STORY_FILES or (path == 'data/core.json' and top in ('SCENES', 'STANDUP')): c = 'story'
    elif path in CHAT_FILES or (path == 'data/core.json' and (top in ('CHATTER', 'WIN_QUIPS', 'LOSE_QUIPS') or top.startswith('PRAISE'))): c = 'chatter'
    elif path in QUEST_FILES or (path == 'data/core.json' and top in ('QUESTS', 'LEVEL_UNLOCKS', 'CHAPTERS')): c = 'quest'
    else: c = 'data'
    if c != 'story' and key in NAME_KEYS and ncjk(s) <= 10 and len(s) <= 16:
        ghost = path in GHOST_FILES or (path == 'data/core.json' and top in GHOST_TOP) or 'ghost' in path
        return 'names_ghost' if ghost else 'names_item'
    if path == 'data/core.json' and top in GHOST_TOP and key in ('name',): return 'names_ghost'
    return c

# ---------- 收集 ----------
E_ = collections.OrderedDict()
def add(cat, zh, yue, ref, ctx='', spk='', flags=()):
    zh = zh if zh else yue
    if not has_cjk(zh) and not has_cjk(yue or ''): return
    h = hashlib.sha1(zh.encode('utf-8')).hexdigest()[:10]
    k = h
    e = E_.get(k)
    if e is None:
        e = E_[k] = {'key': '', 'cat': cat, 'zh_hant': zh, 'yue': yue if yue and yue != zh else '',
                     'speaker': spk, 'n_refs': 0, 'refs': [], 'flags': set()}
    elif CAT_RANK.get(cat, 9) < CAT_RANK.get(e['cat'], 9): e['cat'] = cat
    if yue and yue != zh and not e['yue']: e['yue'] = yue
    if spk and not e['speaker']: e['speaker'] = spk
    e['n_refs'] += 1
    if len(e['refs']) < 6: e['refs'].append({'at': ref, 'ctx': ctx[:160]})
    e['flags'].update(flags)
CAT_RANK = {'story': 0, 'fem': 1, 'chatter': 2, 'quest': 3, 'names_ghost': 4, 'names_item': 5, 'ui': 6, 'data': 7, 'jsgen': 8, 'image': 9}

def norm_pair(a, b=None):
    """傳入單句或 (粵, 中) → (中, 粵)"""
    if b is not None: return b, a
    if a in Y2Z: return Y2Z[a], a
    return a, Z2Y.get(a, '')

def is_line(v, key=''):
    return isinstance(v, list) and len(v) >= 2 and isinstance(v[0], str) and (v[0] in SPK or (key == 'lines' and 0 < len(v[0]) <= 6)) and \
        (isinstance(v[1], str) or (isinstance(v[1], list) and len(v[1]) == 2 and all(isinstance(x, str) for x in v[1])))
def similar(a, b):
    if a == b or Y2Z.get(a) == b: return True
    ca, cb = set(CJK.findall(a)), set(CJK.findall(b))
    if not ca or not cb: return False
    return len(ca & cb) / min(len(ca), len(cb)) >= 0.3 and 0.4 <= len(b) / max(1, len(a)) <= 2.5
def is_pair(v):
    return isinstance(v, list) and len(v) == 2 and all(isinstance(x, str) for x in v) and has_cjk(v[1]) and v[0] not in SPK and similar(v[0], v[1])

NOTE_KEYS = {'NOTE', 'note', 'doc', 'src', 'comment', 'dev', 'why_dev', 'SCARE_NOTE', 'memo'}
def walk(o, path, jp, top, key, lines_json):
    if isinstance(key, str) and (key in NOTE_KEYS or key.endswith(('_NOTE', '_note', '_doc'))): return
    if isinstance(o, dict):
        for k, v in o.items():
            if isinstance(k, str) and k.startswith('_'): continue
            if jp == '' and (path, k) in SKIP_TABLE: continue
            walk(v, path, jp + '.' + str(k), top or k, k, lines_json)
    elif isinstance(o, list):
        if is_line(o, key) and (key in ('lines', 'm', 'f', 'opening', 'opening_f') or path in STORY_FILES or top in ('SCENES', 'STANDUP')):
            spk = o[0]; t = o[1]
            if isinstance(t, str) and len(o) >= 3 and isinstance(o[2], str) and has_cjk(o[2]): z, y = norm_pair(t, o[2])
            else: z, y = norm_pair(t[0], t[1]) if isinstance(t, list) else norm_pair(t)
            add('story' if cat_json(path, top, 'lines', z) in ('story', 'data', 'quest') else cat_json(path, top, 'lines', z),
                z, y, path + ':' + jp, '講者：' + spk, spk)
            return
        if is_pair(o):
            z, y = norm_pair(o[0], o[1])
            add(cat_json(path, top, key, z), z, y, path + ':' + jp, 'key=' + str(key)); return
        for i, v in enumerate(o): walk(v, path, jp + '[%d]' % i, top, key, lines_json)
    elif isinstance(o, str) and has_cjk(o):
        if o.lstrip().startswith('<svg'): return
        z, y = norm_pair(o)
        add(cat_json(path, top, key, z), z, y, path + ':' + jp, 'key=' + str(key))

_DP = re.compile(r'"((?:[^"\\\n]|\\.)*)"\s*:\s*"((?:[^"\\\n]|\\.)*)"')
for dp, ds, fs in os.walk(ROOT):
    if '.godot' in dp or rel(dp).startswith('tools'): continue
    for f in fs:
        if not f.endswith('.gd'): continue
        for raw in open(os.path.join(dp, f), encoding='utf-8', errors='ignore'):
            if '":' not in raw.replace('" :', '":') and '": "' not in raw: continue
            for m in _DP.finditer(raw):
                y, z = m.group(1), m.group(2)
                if has_cjk(y) and has_cjk(z) and y != z: Y2Z.setdefault(json.loads('"%s"' % y) if '\\' in y else y, z)
for dp, ds, fs in os.walk(os.path.join(ROOT, 'data')):
    for f in sorted(fs):
        if not f.endswith('.json'): continue
        p = os.path.join(dp, f); r = rel(p)
        if r in SKIP_FILES or r.startswith('data/i18n/'): continue   # 語言表本身（build_tables.py 輸出）唔係底本
        try: o = json.load(open(p, encoding='utf-8'))
        except Exception: continue
        walk(o, r, '', '', '', None)
# 素材清單內的文字（spr_manifest、cg_layers 等）
for r in ('assets/spr_manifest.json', 'assets/cg_layers.json'):
    p = os.path.join(ROOT, r)
    if os.path.exists(p): pass   # 只係素材鍵／註解，唔係玩家可見文字

# 女主版整句
for k, v in FEM.items():
    add('fem', v, '', 'data/fem.json', '男主原句：' + k[:80], '', ('female_variant',))

# 圖片內文字
for k, arr in J('data/cg_plaque.json').items():
    if k.startswith('_'): continue
    for it in arr:
        if isinstance(it, dict) and has_cjk(it.get('text', '')):
            add('image', it['text'], '', 'data/cg_plaque.json:' + k, '程序疊字牌匾（可換字）', '', ('overlay_text',))
for k, t, note in [('cg_dato_plaque', '拿督', '字直接雕喺圖上（Gemini v3），換語言要重畫或改疊字')]:
    add('image', t, '', 'assets（' + k + '）', note, '', ('baked_in_image',))

# ---------- GDScript ----------
LIT = re.compile(r'"((?:[^"\\\n]|\\.)*)"')
PAIRCALL = re.compile(r'\b(T|L|_t|tt|TT|Lz|L2)\s*\(\s*"((?:[^"\\\n]|\\.)*)"\s*,\s*"((?:[^"\\\n]|\\.)*)"\s*[,)]')
DICTPAIR = re.compile(r'"((?:[^"\\\n]|\\.)*)"\s*:\s*"((?:[^"\\\n]|\\.)*)"')
DEBUG = re.compile(r'\b(print|prints|printerr|push_error|push_warning|assert|print_debug)\s*\(')
def unesc(s):
    try: return json.loads('"' + s + '"')
    except Exception: return s
def strip_comment(line):
    out, q = [], False
    i = 0
    while i < len(line):
        c = line[i]
        if c == '\\' and q: out.append(line[i:i+2]); i += 2; continue
        if c == '"': q = not q
        if c == '#' and not q: break
        out.append(c); i += 1
    return ''.join(out)
for dp, ds, fs in os.walk(ROOT):
    rd = rel(dp)
    if rd.startswith(('.godot', 'tools', 'addons')) or '/.godot' in dp: continue
    for f in sorted(fs):
        if not f.endswith('.gd') or f.endswith('_test.gd') or f.startswith('test_'): continue
        p = os.path.join(dp, f); r = rel(p)
        if r.startswith(('ui/selftest', 'core/tester')): continue   # 自檢／測試畫面，玩家睇唔到
        top = r.split('/')[0]
        if top == 'jsgen' and not WITH_JSGEN: continue   # jsgen 全部模塊已由 native/ 取代（native/ACTIVE.txt 65 個），屬後備死碼
        cat = 'jsgen' if top == 'jsgen' else 'ui'
        for no, raw in enumerate(open(p, encoding='utf-8', errors='ignore'), 1):
            line = strip_comment(raw.rstrip('\n'))
            if '"' not in line or not CJK.search(line): continue
            if DEBUG.search(line): continue
            used = []
            for m in DICTPAIR.finditer(line):
                y, z = unesc(m.group(1)), unesc(m.group(2))
                if has_cjk(y) and has_cjk(z):
                    Y2Z.setdefault(y, z)
                    used.append((m.start(), m.end()))
            for m in PAIRCALL.finditer(line):
                y, z = unesc(m.group(2)), unesc(m.group(3))
                if has_cjk(z) or has_cjk(y):
                    add(cat, z, y, '%s:%d' % (r, no), line.strip())
                used.append((m.start(2) - 1, m.end(3) + 1))
            for m in LIT.finditer(line):
                if any(a <= m.start() < b for a, b in used): continue
                s = unesc(m.group(1))
                if not has_cjk(s): continue
                before, after = line[:m.start()].rstrip(), line[m.end():].lstrip()
                fl = []
                if before.endswith(('==', '!=', ' in', 'match')) or after.startswith(('==', '!=')): fl.append('internal_cmp')
                elif after.startswith(':') and not before.endswith(('(', ',')) is False: fl.append('dict_key')
                elif after.startswith(':'): fl.append('dict_key')
                if before.endswith('+') or after.startswith(('+', '%')): fl.append('concat_fragment')
                if '%s' in s or '%d' in s or '{' in s: fl.append('placeholder')
                z, y = norm_pair(s)
                add(cat, z, y, '%s:%d' % (r, no), line.strip(), '', fl)

# ---------- 簡中初稿 ----------
cc = opencc.OpenCC('t2s')
RULES = []
rp = os.path.join(HERE, 'zhs_rules.tsv')
for ln in open(rp, encoding='utf-8'):
    if ln.startswith('#') or '\t' not in ln: continue
    a, b = ln.rstrip('\n').split('\t')[:2]
    RULES.append((a, b))
RULES.sort(key=lambda x: -len(x[0]))
def to_zhs(s):
    hit = []
    t = cc.convert(s)
    for a, b in RULES:
        if a in t: t = t.replace(a, b); hit.append(a + '→' + b)
    return t, hit

YUEMARK = re.compile('[嘅咗唔係喺嚟啲咁冇乜嘢佢哋睇噉㗎囉喎嘞]')
YUEOK = re.compile('關係|係數|聯係|維係|唔')  # 唔 單獨仍算
YUEOK = re.compile('關係|係數|聯係|維係|唔+[……！!（]')
# ---------- 輸出 ----------
os.makedirs(OUT, exist_ok=True)
by = collections.defaultdict(list)
for h, e in E_.items():
    e['key'] = '%s.%s' % (e['cat'], h)
    zs, hit = to_zhs(e['zh_hant'])
    e['zh_hans_draft'] = zs
    if hit: e['zhs_rules'] = hit
    if YUEMARK.search(YUEOK.sub('', e['zh_hant'])): e['flags'].add('yue_only')
    e['flags'] = sorted(e['flags'])
    e['chars'] = ncjk(e['zh_hant'])
    by[e['cat']].append(e)
stats = {}
for c, arr in sorted(by.items()):
    with open(os.path.join(OUT, 'strings_%s.json' % c), 'w', encoding='utf-8') as fo:
        json.dump({'_note': '鍵＝類別.繁中原文 sha1 前 10 位；zh_hant＝繁中（遊戲現行中文模式）；yue＝粵語原文（同繁中一樣就留空）；refs＝出處（最多 6 處，n_refs＝總次數）；flags：internal_cmp＝程式內部比較用（可能唔使譯）、dict_key＝字典鍵、concat_fragment＝拼接碎片（要改成整句模板先好譯）、placeholder＝有佔位符、female_variant＝女主版整句。',
                   'items': arr}, fo, ensure_ascii=False, indent=1)
    st = {'句數': len(arr), '繁中字數': sum(e['chars'] for e in arr),
          '有粵語版': sum(1 for e in arr if e['yue']),
          '拼接碎片': sum(1 for e in arr if 'concat_fragment' in e['flags']),
          '疑似內部鍵': sum(1 for e in arr if set(e['flags']) & {'internal_cmp', 'dict_key'}),
          '繁中欄仲係粵語（缺中文版）': sum(1 for e in arr if 'yue_only' in e['flags']),
          '粵語句字數': sum(e['chars'] for e in arr if 'yue_only' in e['flags']),
          '簡中套用地區規則': sum(1 for e in arr if e.get('zhs_rules'))}
    stats[c] = st
tot = {k: sum(s[k] for s in stats.values()) for k in next(iter(stats.values()))}
stats['_合計'] = tot
# 簡中字型缺字
need = set()
for e in E_.values(): need.update(CJK.findall(e['zh_hans_draft'])); need.update(CJK.findall(e['zh_hant']))
try:
    from fontTools.ttLib import TTFont
    fc = {}
    for fn in ('sans_r', 'sans_b', 'sans_k', 'serif_b', 'serif_k'):
        cm = TTFont(os.path.join(ROOT, 'fonts/%s.otf' % fn), lazy=True).getBestCmap()
        hans = set(); 
        for e in E_.values(): hans.update(CJK.findall(e['zh_hans_draft']))
        fc[fn] = {'簡中缺字': len([c for c in hans if ord(c) not in cm]), '全部需要字': len(need)}
    stats['_字型缺字'] = fc
except Exception as ex:
    stats['_字型缺字'] = str(ex)
json.dump(stats, open(os.path.join(OUT, 'stats.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print(json.dumps(stats, ensure_ascii=False, indent=1))
