import json,sys
p=json.load(open('/home/claude/ghost-battles/i18n/ja/batch6/work_p5/tm.json'))
n=int(sys.argv[2]) if len(sys.argv)>2 else 8
c=0
for z,j,f in p:
    if sys.argv[1] in z:
        print(f'[{f}] {z[:90]}\n    => {j[:120]}'); c+=1
        if c>=n: break
