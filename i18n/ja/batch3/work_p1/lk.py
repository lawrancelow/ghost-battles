import json,sys
B='/home/claude/ghost-battles/i18n/'
g=json.load(open(B+'ja/batch1/names_ghost.json'));it=json.load(open(B+'ja/batch1/names_item.json'))
q=json.load(open(B+'ja/batch2/quest.json'));qi=json.load(open(B+'batch2/in_quest.json'))
qz={x['key']:x['zh'] for x in qi}
for t in sys.argv[1:]:
    print('==',t)
    for name,dd in (('G',g),('I',it)):
        for k,v in dd.items():
            if t in k: print(name,k,'=>',v)
    n=0
    for k,v in q.items():
        if t in qz.get(k,''):
            print('Q',qz[k][:60].replace('\n','/'),'=>',v[:80].replace('\n','/')); n+=1
            if n>6: break
