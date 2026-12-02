import json,glob,os
os.chdir('/home/claude/ghost-battles/i18n')
# zh(by key) from both source sets
key2zh={}
ref2old={}
for src in ['source_v1_20261130','source']:
    for f in glob.glob(src+'/strings_*.json'):
        d=json.load(open(f))
        items=d['items'] if isinstance(d,dict) and 'items' in d else d
        if not isinstance(items,list): continue
        for it in items:
            key2zh.setdefault(it['key'],it.get('zh_hant') or it.get('zh',''))
            if src.startswith('source_v1'):
                for r in it.get('refs',[]): ref2old.setdefault(r['at'],[]).append(it.get('zh_hant') or it.get('zh',''))
# ko translations by zh
zh2ko={}
for f in glob.glob('ko/batch*/*.json'):
    if 'before' in f: continue
    d=json.load(open(f))
    for k,v in d.items():
        zh = k if not ('.' in k and len(k.split('.')[-1])==10) else key2zh.get(k)
        if zh: zh2ko.setdefault(zh,[]).append((v,f.split('/')[1]))
new=json.load(open('batch7/in_delta.json'))
for it in new:
    olds=set()
    for r in it['refs']:
        for o in ref2old.get(r['at'],[]): olds.add(o)
    print(it['key'],it.get('zh_hant') or it.get('zh',''))
    for o in olds: print('   OLD:',o,'=>',zh2ko.get(o))
    # also substring hits
print('======')
import re
for it in new:
    z=it['zh_hant']
    if not z.endswith('攤') and it['key'] not in ('names_item.c075777cc4','names_item.cca7501117','names_item.42adaa62fa'): continue
    base=z[:-1] if z.endswith('攤') else z
    print(it['key'],z)
    for zz,vs in zh2ko.items():
        if base in zz and len(zz)<40: print('   ',zz,'=>',vs[0])
