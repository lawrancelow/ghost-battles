#!/usr/bin/env python3
"""合併 tr/c*.py → en/batch3/story_p4.json（按 in_4.json 次序）"""
import json, glob, runpy, sys
B = '/home/claude/ghost-battles/i18n/'
src = json.load(open(B + 'batch3/in_4.json', encoding='utf-8'))
T = {}
for f in sorted(glob.glob(B + 'en/batch3/_work_p4/tr/c*.py')):
    d = runpy.run_path(f)['T']
    dup = set(d) & set(T)
    if dup: sys.exit(f'重複 index {sorted(dup)[:10]} in {f}')
    T.update(d)
out = {}
for i, x in enumerate(src):
    if 'internal_cmp' in x['flags'] or 'dict_key' in x['flags']:
        out[x['key']] = x['zh']          # 內部鍵：照原文留低
    elif i in T:
        out[x['key']] = T[i]
missing = [i for i in range(len(src)) if src[i]['key'] not in out]
print('已譯', len(out), '／', len(src), '未譯 index：', missing[:20], len(missing))
json.dump(out, open(B + 'en/batch3/story_p4.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
