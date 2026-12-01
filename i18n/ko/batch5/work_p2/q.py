import json,sys
tm=json.load(open('/home/claude/ghost-battles/i18n/ko/batch5/work_p2/tm.json'))
for s in sys.argv[1:]:
    n=0
    for z,k in tm.items():
        if s in z:
            print('##',s,'|',z[:90].replace('\n',' '),'=>',k[:140].replace('\n',' ')); n+=1
            if n>=4: break
