import sys,re
from corpus import *
zh,tr,files=load()
mode=sys.argv[1]; pat=sys.argv[2]
for n,d in tr.items():
    for k,v in d.items():
        z=zh.get(k,k)
        if (mode=='zh' and re.search(pat,z)) or (mode=='en' and re.search(pat,v)):
            print(n,k,'|',z[:120].replace('\n','/'),'=>',v[:200].replace('\n','/'))
