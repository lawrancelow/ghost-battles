import json,sys
d=json.load(open('draft.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for x in d[a:b]:
    at=x['at'].replace('data/','')
    print(f"{x['n']}|{at}|{','.join(x['fl'])}|{x['g']}" + (f" ‖yue:{x['yue']}" if x['yue'] else ''))
