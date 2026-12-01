import lib,sys,re
pat=re.compile(sys.argv[1])
for n in lib.FILES:
    d=lib.load(n)
    for k,v in d.items():
        if pat.search(v) or (len(sys.argv)>2 and lib.zh(k) and re.search(sys.argv[2],lib.zh(k) or '')):
            print(n,k,'|',lib.zh(k),'|',v)
