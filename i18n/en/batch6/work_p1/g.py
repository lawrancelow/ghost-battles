import json,sys
P=json.load(open('/home/claude/ghost-battles/i18n/en/batch6/work_p1/prior.json'))
for q in sys.argv[1:]:
    n=0
    for k,v in P.items():
        if q in k and len(k)<60:
            print(q,'|',k,'=>',v[0]); n+=1
            if n>=8: break
