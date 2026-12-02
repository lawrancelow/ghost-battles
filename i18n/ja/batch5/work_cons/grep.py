import sys,re
from lib import *
pat=re.compile(sys.argv[1]); mode=sys.argv[2] if len(sys.argv)>2 else 'ja'
for n in FILES:
    d=load(n)
    for k,v in d.items():
        z=zh(k) or ''
        t=v if mode=='ja' else z
        if pat.search(t):
            print(f'{n}\t{k}\t{z[:80]}\t=>\t{v[:120]}')
