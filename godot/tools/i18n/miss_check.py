#!/usr/bin/env python3
"""每個補丁嘅缺譯自檢：重新抽字（extract.py＋templates.py），對比語言表 data/i18n/<語言>.json，
列出「呢個補丁新增、未翻譯」嘅句（同上一個基線比），寫報告。
用法：miss_check.py <godot 目錄> <報告輸出目錄> [--tag 77] [--update-baseline]
基線：tools/i18n/miss_baseline.json（上一次自檢時全部原句）。--update-baseline 會用今次結果覆蓋。
"""
import json, os, sys, subprocess, tempfile, glob, collections, datetime
G, OUT = sys.argv[1], sys.argv[2]
TAG = sys.argv[sys.argv.index('--tag') + 1] if '--tag' in sys.argv else datetime.date.today().isoformat()
HERE = os.path.dirname(os.path.abspath(__file__))
tmp = tempfile.mkdtemp(prefix='i18nchk_')
subprocess.run([sys.executable, os.path.join(HERE, 'extract.py'), G, tmp], check=True, stdout=subprocess.DEVNULL)
subprocess.run([sys.executable, os.path.join(HERE, 'templates.py'), G, os.path.join(tmp, 'strings_tpl.json')], check=True, stdout=subprocess.DEVNULL)

src = {}   # 原句 → (類別, 第一出處)
SKIP_FLAGS = {'internal_cmp', 'dict_key'}
for f in sorted(glob.glob(os.path.join(tmp, 'strings_*.json'))):
    d = json.load(open(f, encoding='utf-8'))
    for it in d.get('items', []) if 'items' in d else [v for v in d.values() if isinstance(v, list)][0]:
        if set(it.get('flags', [])) & SKIP_FLAGS: continue
        k = it.get('tpl') or it.get('zh_hant')
        if not k: continue
        if 'concat_fragment' in it.get('flags', []): continue   # 碎片由模板代替
        ref = (it.get('refs') or [{}])[0].get('at', '')
        src[k] = (it.get('cat') or ('tpl' if it.get('tpl') else ''), ref)

bp = os.path.join(HERE, 'miss_baseline.json')
base = set(json.load(open(bp, encoding='utf-8'))) if os.path.exists(bp) else set()
new = [k for k in src if k not in base] if base else []

langs = {}
for p in sorted(glob.glob(os.path.join(G, 'data/i18n/*.json'))):
    lg = os.path.basename(p)[:-5]
    o = json.load(open(p, encoding='utf-8'))
    have = set(o.get('t', {})) | set(o.get('p', {}))
    miss = [k for k in src if k not in have]
    langs[lg] = {'total': len(src), 'done': len(src) - len(miss), 'miss': len(miss),
                 'new_miss': [k for k in new if k not in have]}

os.makedirs(OUT, exist_ok=True)
md = ['# 缺譯自檢 %s' % TAG, '', '原句總數 %d（含句型模板）；基線 %d 句；今次新增 %d 句。' % (len(src), len(base), len(new)), '',
      '| 語言 | 已譯 | 未譯 | 今次新增而未譯 |', '|---|---:|---:|---:|']
for lg, r in langs.items(): md.append('| %s | %d | %d | %d |' % (lg, r['done'], r['miss'], len(r['new_miss'])))
if new:
    md += ['', '## 今次新增句（要交翻譯組）', '']
    by = collections.defaultdict(list)
    for k in new: by[src[k][0]].append(k)
    for c, arr in sorted(by.items()):
        md.append('### %s（%d）' % (c, len(arr)))
        for k in arr[:400]: md.append('- %s　〔%s〕' % (k.replace('\n', '⏎'), src[k][1]))
open(os.path.join(OUT, 'miss_%s.md' % TAG), 'w', encoding='utf-8').write('\n'.join(md) + '\n')
json.dump({'tag': TAG, 'new': new, 'langs': {k: {kk: vv for kk, vv in v.items() if kk != 'new_miss'} | {'new_miss': len(v['new_miss'])} for k, v in langs.items()}},
          open(os.path.join(OUT, 'miss_%s.json' % TAG), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
if '--update-baseline' in sys.argv or not base:
    json.dump(sorted(src), open(bp, 'w', encoding='utf-8'), ensure_ascii=False)
print(json.dumps({'tag': TAG, 'src': len(src), 'base': len(base), 'new': len(new), 'langs': {k: (v['done'], v['miss'], len(v['new_miss'])) for k, v in langs.items()}}, ensure_ascii=False))
subprocess.run(['rm', '-rf', tmp])
