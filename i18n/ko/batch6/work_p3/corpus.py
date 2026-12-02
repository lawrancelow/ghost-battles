import json,glob,sys,re
B='/home/claude/ghost-battles/i18n/'
pairs=[]
for f in ['ko/batch1/names_item.json','ko/batch1/names_ghost.json']:
    for k,v in json.load(open(B+f)).items(): pairs.append((k,v,f.split('/')[-1]))
def add(inf,outf,tag):
    ins=[]
    for f in inf: ins+=json.load(open(B+f))
    out={}
    for f in outf: out.update(json.load(open(B+f)))
    for x in ins:
        if x['key'] in out: pairs.append((x['zh'],out[x['key']],tag))
add(['batch2/in_quest.json'],['ko/batch2/quest.json'],'b2')
add(['batch3/in_%d.json'%i for i in (1,2,3,4)]+['batch3/in_b.json'],['ko/batch3/story_p%s.json'%i for i in ('1','2','3','4','b')],'b3')
add(['batch4/in_%d.json'%i for i in range(1,7)],['ko/batch4/chatter_p%d.json'%i for i in range(1,7)],'b4')
add(['batch5/in_%d.json'%i for i in range(1,5)],['ko/batch5/data_p%d.json'%i for i in range(1,5)],'b5')
import os
if os.path.exists('/home/claude/ghost-battles/i18n/ko/batch6'):
  for f in glob.glob(B+'ko/batch6/ui_p*.json'):
    n=re.search(r'ui_p(\d)',f).group(1)
    add(['batch6/in_%s.json'%n],['ko/batch6/ui_p%s.json'%n],'b6p'+n)
if __name__=='__main__':
    pat=sys.argv[1]; lim=int(sys.argv[2]) if len(sys.argv)>2 else 12
    n=0
    for z,k,t in pairs:
        if re.search(pat,z):
            print(f'[{t}] {z[:90]!r} => {k[:140]!r}'); n+=1
            if n>=lim: break
