import json,sys
tm=json.load(open('/home/claude/ghost-battles/i18n/ja/batch6/work_p4/tm_all.json'))
for q in sys.argv[1:]:
    n=0
    print('==',q)
    for k,v in tm.items():
        if q in k:
            print('  ',k[:80].replace('\n',' '),'=>',v[:100].replace('\n',' ')); n+=1
            if n>=6: break
