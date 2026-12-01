#!/usr/bin/env python3
# Build zh->ko lookup from existing ko translations and dump per-scene context for in_b.
import json, glob, os, re, sys
I = '/home/claude/ghost-battles/i18n'
D = '/home/claude/wt/int/godot/data'
zh2ko = {}
def add(z, k):
    if z and k and z not in zh2ko:
        zh2ko[z] = k
for f in ['ko/batch1/names_ghost.json', 'ko/batch1/names_item.json']:
    for z, k in json.load(open(f'{I}/{f}')).items():
        add(z, k)
q = json.load(open(f'{I}/source/strings_quest.json'))
qk = json.load(open(f'{I}/ko/batch2/quest.json'))
for e in q.get('strings', q.get('items', [])) if isinstance(q, dict) else q:
    pass
# strings_quest: find list
def entries(obj):
    if isinstance(obj, list):
        return obj
    for v in obj.values():
        if isinstance(v, list) and v and isinstance(v[0], dict) and 'key' in v[0]:
            return v
    return []
for e in entries(q):
    if e['key'] in qk:
        add(e.get('zh_hant') or e.get('zh'), qk[e['key']])
for n in range(1, 5):
    inp = json.load(open(f'{I}/batch3/in_{n}.json'))
    out = json.load(open(f'{I}/ko/batch3/story_p{n}.json'))
    for e in inp:
        if e['key'] in out:
            add(e['zh'], out[e['key']])
json.dump(zh2ko, open(f'{I}/ko/batch3/work_pb/zh2ko.json', 'w'), ensure_ascii=False)
inb = json.load(open(f'{I}/batch3/in_b.json'))
newzh = {e['zh']: e['key'] for e in inb}
s = json.load(open(f'{D}/story_v2.json'))
zmap = s['zh']
scenes = set()
for e in inb:
    for r in e['refs']:
        m = re.search(r'story_v2\.json:\.scenes\.(\w+)', r['at'])
        if m:
            scenes.add(m.group(1))
order = [k for k in s['scenes'] if k in scenes]
# also include paired male/female scene
out = []
done = set()
for k in order:
    base = k[:-2] if k.endswith('_f') else k
    for kk in (base, base + '_f'):
        if kk in done or kk not in s['scenes']:
            continue
        done.add(kk)
        sc = s['scenes'][kk]
        out.append(f'### {kk}  title={sc.get("title")}')
        for i, ln in enumerate(sc['lines']):
            sp, y = ln[0], ln[1]
            z = zmap.get(y, y)
            if z in newzh:
                tag = 'NEW ' + newzh[z]
            elif z in zh2ko:
                tag = 'KO  ' + zh2ko[z]
            else:
                tag = '??'
            out.append(f'{i}|{sp}|{z}\n    {tag}')
open(f'{I}/ko/batch3/work_pb/ctx_scenes.txt', 'w').write('\n'.join(out))
print(len(zh2ko), len(order), len(done))

# ---- compact dump ----
import collections
gref = collections.defaultdict(dict)
for n in range(1, 5):
    inp = json.load(open(f'{I}/batch3/in_{n}.json')); o = json.load(open(f'{I}/ko/batch3/story_p{n}.json'))
    for e in inp:
        for r in e['refs']:
            m = re.search(r'\.(GHOSTS|new2?|ABIL)\.(\w+)\.(name|title|say)$', r['at'])
            if m:
                gref[m.group(2)][m.group(3)] = o.get(e['key'], '')
seen = set(); shown = set()
out = []
for k in order:
    base = k[:-2] if k.endswith('_f') else k
    if base in seen: continue
    seen.add(base)
    gid = re.sub(r'^(gi|join)_', '', base)
    cands = [g for g in gref if g == gid or g.endswith('_' + gid) or g == 'n30_' + gid or g == 'nw_' + gid]
    out.append(f'\n### {base}  title={s["scenes"].get(base,{}).get("title","-")}')
    for g in cands:
        out.append(f'  REF {g}: ' + ' / '.join(f'{a}={b}' for a, b in gref[g].items()))
    ml = []
    if base in s['scenes']:
        for i, ln in enumerate(s['scenes'][base]['lines']):
            z = zmap.get(ln[1], ln[1]); ml.append(z)
            key = newzh.get(z)
            tag = ('NEW ' + key) if key and key not in shown else ('DUP ' + key) if key else ('KO ' + zh2ko.get(z, '??'))
            if key: shown.add(key)
            out.append(f'{i}|{ln[0]}|{z}|{tag}')
    fk = base + '_f'
    if fk in s['scenes']:
        out.append(f'  -- {fk} (only differing lines)')
        for i, ln in enumerate(s['scenes'][fk]['lines']):
            z = zmap.get(ln[1], ln[1])
            if i < len(ml) and ml[i] == z: continue
            key = newzh.get(z)
            tag = ('NEW ' + key) if key and key not in shown else ('DUP ' + key) if key else ('KO ' + zh2ko.get(z, '??'))
            if key: shown.add(key)
            out.append(f'  f{i}|{ln[0]}|{z}|{tag}')
# non-scene entries
out.append('\n### OTHER (non-scene)')
for e in inb:
    if e['key'] not in shown:
        out.append(f"{e['key']}|{e['speaker']}|{e['zh']}|flags={e['flags']}|{e['refs'][0]['at']}")
open(f'{I}/ko/batch3/work_pb/compact.txt', 'w').write('\n'.join(out))
print('shown', len(shown), 'lines', len(out))
