import json,sys
p=json.load(open('prior.json'))
q=sys.argv[1]; n=int(sys.argv[2]) if len(sys.argv)>2 else 12
c=0
for z,v in p.items():
    if q in z:
        print(z[:80],'=>',v[0][0][:100],'|',v[0][1].split('/')[-1]); c+=1
        if c>=n: break
