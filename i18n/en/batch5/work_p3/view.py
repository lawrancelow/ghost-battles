import json,sys
d=json.load(open('batch5/in_3.json'));P=json.load(open('en/batch5/work_p3/prior.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i in range(a,min(b,len(d))):
    x=d[i]; r=x['refs'][0]['at'].replace('data/nat/','')
    pr=P.get(x['zh'])
    s=f"{i}|{r}|{x['zh']}"
    if x['yue'] and x['yue']!=x['zh']: s+=f" ‖yue:{x['yue']}"
    if pr: s+=f"  ⇒PRIOR[{pr[1]}]:{pr[0]}"
    print(s)
