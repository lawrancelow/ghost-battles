import json,sys
d=json.load(open('draft.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
last=None
for n in range(a,min(b,len(d))):
    i=d[n]
    f=i['at'].split(':')[0].split('/')[-1]+':'+i['at'].split(':.')[1][:40]
    print(f"{n}|{i['sp']}|{i['d']}   ‹{f}›")
