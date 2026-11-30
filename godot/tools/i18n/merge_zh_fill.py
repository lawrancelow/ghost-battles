#!/usr/bin/env python3
"""把文案組補嘅中文底本（/home/claude/i18n/source/zh_fill.json：粵語原句 → 書面中文）併入遊戲對照表。
- 劇情句（data/story_v2.json 場景台詞）→ story_v2.json 的 "zh"（粵→中）
- 其他（data/*.json 經 DB.L、程式字面）→ data/lang_zh.json（粵→中，DB.L 用）
已有對照的唔覆蓋（報告列出衝突）；程式字面唔經 DB.L／T() 出口嘅位，列入 manual 清單交程序組逐個處理。
用法：merge_zh_fill.py <godot 目錄> <zh_fill.json> <strings 目錄> [--dry]
zh_fill.json 接受兩種格式：{粵: 中}，或 {"items": [{"yue": 粵, "zh": 中, ...}]}／{粵: {"zh": 中, ...}}
"""
import json, os, re, sys, collections
G, FILL, SRC = sys.argv[1], sys.argv[2], sys.argv[3]
DRY = '--dry' in sys.argv
YUEMARK = re.compile('[嘅咗唔係喺嚟啲咁冇乜嘢佢哋睇噉㗎囉喎嘞]')

raw = json.load(open(FILL, encoding='utf-8'))
fill = {}
if isinstance(raw, dict) and isinstance(raw.get('items'), list):
    for it in raw['items']:
        if it.get('yue') and it.get('zh'): fill[it['yue']] = it['zh']
else:
    for k, v in raw.items():
        if k.startswith('_'): continue
        z = v.get('zh') if isinstance(v, dict) else v
        if isinstance(z, str) and z: fill[k] = z

# 出處：由抽字表搵每句喺邊度用
where = collections.defaultdict(set)
import glob
for f in glob.glob(os.path.join(SRC, 'strings_*.json')):
    d = json.load(open(f, encoding='utf-8'))
    items = [v for v in d.values() if isinstance(v, list)]
    for it in (items[0] if items else []):
        z = it.get('zh_hant', '')
        for r in it.get('refs', []): where[z].add(r['at'])

sp = os.path.join(G, 'data/story_v2.json'); lp = os.path.join(G, 'data/lang_zh.json')
story = json.load(open(sp, encoding='utf-8')); lz = json.load(open(lp, encoding='utf-8'))
SZ = story.setdefault('zh', {})
story_lines = set()
for sc in story.get('scenes', {}).values():
    if isinstance(sc, dict):
        for ln in sc.get('lines', []):
            if isinstance(ln, list) and len(ln) > 1 and isinstance(ln[1], str): story_lines.add(ln[1])

rep = {'n_fill': len(fill), 'to_story': 0, 'to_lang_zh': 0, 'skip_same': 0, 'conflict': [], 'still_yue': [], 'manual_code': []}
for y, z in fill.items():
    if z == y: rep['skip_same'] += 1; continue
    if YUEMARK.search(re.sub('關係|係數|聯係|維係', '', z)): rep['still_yue'].append([y, z])
    if y in story_lines:
        if y in SZ and SZ[y] != z: rep['conflict'].append(['story', y, SZ[y], z]); continue
        SZ[y] = z; rep['to_story'] += 1
    else:
        if y in lz and lz[y] != z: rep['conflict'].append(['lang_zh', y, lz[y], z]); continue
        lz[y] = z; rep['to_lang_zh'] += 1
        code = [a for a in where.get(y, ()) if a.split(':')[0].endswith('.gd')]
        if code: rep['manual_code'].append([y, sorted(code)[:4]])
def write_story_zh(path, zh):
    """只重寫 "zh" 區塊（保留檔案原本一行一條嘅排版，減少 diff）"""
    L = open(path, encoding='utf-8').read().split('\n')
    a = next(i for i, l in enumerate(L) if l.startswith('"zh": {'))
    b = a + 1
    while not L[b].startswith('}'): b += 1
    body = [json.dumps(k, ensure_ascii=False) + ': ' + json.dumps(v, ensure_ascii=False) for k, v in zh.items()]
    body = [x + ',' for x in body[:-1]] + body[-1:]
    L[a + 1:b] = body
    out = '\n'.join(L)
    json.loads(out)   # 保證仲係合法 JSON
    open(path, 'w', encoding='utf-8').write(out)
if not DRY:
    write_story_zh(sp, SZ)
    json.dump(lz, open(lp, 'w', encoding='utf-8'), ensure_ascii=False)
print(json.dumps({k: (v if not isinstance(v, list) else len(v)) for k, v in rep.items()}, ensure_ascii=False))
json.dump(rep, open(os.path.join(G, 'tools/i18n/merge_zh_fill_report.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
