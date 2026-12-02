from lib import *
import re,sys
names={}
for f in ['b1i','b1g']:
    for k,v in load(f).items():
        if len(k)>=3 and k!=v: names[k]=v
# also short exact-string keys in b3/b4/b5 (names, <=8 chars)
s=src()
for f in ['b2q','b3p1','b3p2','b3p3','b3p4','b3pb','b4p1','b4p2','b4p3','b4p4','b4p5','b4p6']:
    for k,v in load(f).items():
        z=zh(k)
        if z and 3<=len(z)<=8 and re.fullmatch(r'[一-鿿]+',z) and z not in names: names[z]=v
out=[]
for f in ['b5p1','b5p2','b5p3','b5p4']:
    for k,v in load(f).items():
        z=zh(k)
        for nz,nj in names.items():
            if nz in z and nj not in v and z!=nz:
                # skip if longer name containing nz also matches
                out.append((f,k,nz,nj,z[:60],v[:90]))
            elif z==nz and v!=nj:
                out.append((f,k,'=EXACT='+nz,nj,z,v))
for o in out: print('\t'.join(o))
print(len(out),file=sys.stderr)
