import json,sys
m=json.load(open('/home/claude/ghost-battles/i18n/en/batch5/work_p1/prior.json'))
n=int(sys.argv[2]) if len(sys.argv)>2 else 8
q=sys.argv[1]; c=0
for k,v in m.items():
    if q in k or q in v:
        print(k,'=>',v); c+=1
        if c>=n: break
