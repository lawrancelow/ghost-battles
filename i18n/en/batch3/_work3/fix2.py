import json
F={}
import glob,sys,json
F.update(json.load(open(sys.argv[1]))) if len(sys.argv)>1 else None
F={int(k):v for k,v in F.items()}
for p in sorted(glob.glob('c0*.tsv')):
    L=open(p).read().rstrip('\n').split('\n'); out=[]
    for l in L:
        i,t=l.split('\t',1)
        if int(i) in F: t=F[int(i)]
        out.append(i+'\t'+t)
    open(p,'w').write('\n'.join(out)+'\n')
