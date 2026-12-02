import json,sys
p=json.load(open('/home/claude/ghost-battles/i18n/ja/batch6/work_p3/prior.json'))
n=int(sys.argv[2]) if len(sys.argv)>2 else 8
k=0
for zh,(ja,src) in p.items():
    if sys.argv[1] in zh and len(zh)<60:
        print(f"{zh} => {ja}   [{src}]"); k+=1
        if k>=n: break
