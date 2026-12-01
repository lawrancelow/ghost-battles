import json,sys
d=json.load(open('batch4/in_6.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i in range(a,min(b,len(d))):
    r=d[i]; at=r['refs'][0]['at'].split(':',1); f=at[0].split('/')[-1].replace('.json',''); p=at[1]
    extra='' if len(r['refs'])==1 else f' +{len(r["refs"])-1}refs'
    y=r['yue'] if r['yue'] and r['yue']!=r['zh'] else ''
    fl=','.join(r['flags'])
    print(f"{i}|{f}{p}{extra}|{r['speaker']}|{fl}|{r['zh']}" + (f"  ‖粵:{y}" if y else ''))
