import json,re,sys
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch5/in_3.json')); out=json.load(open(B+'en/batch5/data_p3.json'))
err=[];warn=[]
if len(out)!=len(inp): err.append(f'count {len(out)} != {len(inp)}')
keys=[x['key'] for x in inp]
if list(out.keys())!=keys: err.append('key order/set mismatch')
PH=re.compile(r'%[sd]|\{[^{}]*\}|\[/?[a-z_]+[^\]]*\]|\\n')
for x in inp:
    k=x['key']; e=out.get(k)
    if e is None or not e.strip(): err.append(f'empty {k}'); continue
    internal=any(f in('internal_cmp','dict_key') for f in x['flags'])
    if internal:
        if e!=x['zh']: err.append(f'internal not kept {k}')
        continue
    pz=PH.findall(x['zh']); pe=PH.findall(e)
    if sorted(pz)!=sorted(pe): err.append(f'placeholder {k}: {pz} vs {pe}')
    pzs=[p for p in pz if p.startswith('%')]; pes=[p for p in pe if p.startswith('%')]
    if pzs!=pes: err.append(f'%order {k}')
    if re.search(r'[　-鿿＀-￯]',e): err.append(f'CJK {k}: {e}')
    bad=[c for c in e if ord(c)>127 and c not in '—·~【】']
    if bad: err.append(f'non-ASCII {k}: {bad}')
    if '  ' in e or e!=e.strip(): warn.append(f'space {k}')
    if e.count('"')%2: warn.append(f'odd quotes {k}: {e}')
    if x['zh'].count('（')!=e.count('('): warn.append(f'paren diff {k}: {e}')
    if len(e)>4*max(len(x['zh']),4)+40: warn.append(f'long {k}: {e}')
print('entries',len(out),'errors',len(err),'warnings',len(warn))
for m in err+warn: print(' ',m)
# batch5 extra: numbers/percent consistency, duplicate-English within same file context
for x in inp:
    k=x['key']; e=out[k]
    nz=re.findall(r'\d+',x['zh']); ne=re.findall(r'\d+',e)
    if sorted(nz)!=sorted(ne): print('  num-diff',k,x['zh'],'|',e)
    if '%' in x['zh'] and x['zh'].count('%')!=e.count('%'): print('  pct-diff',k)
