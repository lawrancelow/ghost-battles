import json,re,sys,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from load import PARTS
PH=re.compile(r'%[-+ #0]*\d*(?:\.\d+)?[sdif]|\{[^{}]*\}|\[/?[a-z_]+[^\]]*\]|\n')
tot=0
for name,src,out in PARTS:
    bp=out.replace('.json','_before_consolidate.json') if name.startswith('b4') else out.replace('.json','_before_b4consolidate.json')
    a=json.load(open(bp)); b=json.load(open(out)); s=json.load(open(src))
    assert list(a)==list(b)==[e['key'] for e in s], name
    diff=[k for k in a if a[k]!=b[k]]; tot+=len(diff)
    empty=[k for k in b if not b[k].strip()]
    ph=[k for k in a if sorted(PH.findall(a[k]))!=sorted(PH.findall(b[k]))]
    na=[k for k in diff if any(ord(c)>127 and c not in '—·~【】' for c in b[k])]
    print(name,len(s),len(b),'changed',len(diff),'empty',len(empty),'ph_mismatch',len(ph),'nonascii_new',len(na))
print('total',tot)
