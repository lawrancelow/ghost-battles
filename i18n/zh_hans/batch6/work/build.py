import json, re
W='/home/claude/ghost-battles/i18n/'
d = json.load(open(W+'batch6/in_zh_hans_delta.json'))
base = json.load(open(W+'zh_hans/batch6/work/base_mech.json'))
keys={x['key'][3:]:x['key'] for x in d}
ov={}
for ln in open(W+'zh_hans/batch6/work/ov1.tsv',encoding='utf-8'):
    ln=ln.rstrip('\n')
    if not ln: continue
    k,v=ln.split('\t',1)
    assert k in keys, k
    assert keys[k] not in ov, ('dup',k)
    ov[keys[k]]=v.replace('\\n','\n')
out={}
for x in d:
    k=x['key']; v=ov.get(k, base[k])
    # preserve leading/trailing whitespace/newlines of source
    z=x['zh']
    lead=re.match(r'^[\s\u3000]*',z).group(0); trail=re.search(r'[\s\u3000]*$',z).group(0)
    v=lead+v.strip(' \n\u3000')+trail if k in ov else v
    out[k]=v
json.dump(out, open(W+'zh_hans/batch6/ui_delta.json','w'), ensure_ascii=False, indent=1)
print(len(out), 'overrides', len(ov))
