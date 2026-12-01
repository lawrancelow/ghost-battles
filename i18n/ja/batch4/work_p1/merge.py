import json,importlib.util,glob
B='/home/claude/ghost-battles/i18n/'
d=json.load(open(B+'batch4/in_1.json'))
T={}
for f in sorted(glob.glob('c0*.py'))+['fixes.py','review_fixes.py']:
    ns={}; exec(open(f).read(),ns); T.update(ns['T'])
out={}
miss=[]
for i,e in enumerate(d):
    if i in T: out[e['key']]=T[i]
    else: miss.append(i)
print('miss',miss[:20],len(miss))
json.dump(out,open(B+'ja/batch4/chatter_p1.json','w'),ensure_ascii=False,indent=1)
print(len(out))
