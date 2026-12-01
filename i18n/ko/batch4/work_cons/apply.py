import json,re,os,shutil,glob,collections
from edits import E
R='/home/claude/ghost-battles/i18n/ko/'
WORK={'batch4/chatter_p1.json':'batch4/work_p1','batch4/chatter_p2.json':'batch4/work_p2','batch4/chatter_p3.json':'batch4/work_p3',
 'batch4/chatter_p4.json':'batch4/work_p4','batch4/chatter_p5.json':'batch4/work_p5','batch4/chatter_p6.json':'batch4/work_p6',
 'batch3/story_p1.json':'batch3/work','batch3/story_p2.json':'batch3/work_p2','batch3/story_p3.json':'batch3/work_p3','batch3/story_p4.json':'batch3/work_p4',
 'batch3/story_pb.json':'batch3/work_pb','batch2/quest.json':'batch2/work'}
PAT={'batch4/work_p1':'tr_*.tsv','batch4/work_p2':'t_*.txt','batch4/work_p3':'t_*.txt','batch4/work_p4':'tr_*.tsv','batch4/work_p5':'t_*.tsv','batch4/work_p6':'tr_*.tsv',
 'batch3/work':'p1_*.tsv','batch3/work_p2':'tr_*.txt','batch3/work_p3':'t_*.txt','batch3/work_p4':'tr_*.tsv','batch3/work_pb':'tr_*.txt','batch2/work':'tr_*.tsv'}
# add wuchang tag edits
d6=json.load(open(R+'batch4/chatter_p6.json'))
EE=list(E)
done6={e[1] for e in E if e[0]=='batch4/chatter_p6.json'}
for k,v in d6.items():
    m=re.search(r' \((백|흑)\)$',v)
    if m and k not in done6:
        EE.append(('batch4/chatter_p6.json',k,f' ({m.group(1)})',f' ({m.group(1)}무상)','taunt 尾註 (백)/(흑) → (백무상)/(흑무상)：單字「흑」會讀成哭聲「흑」（嗚），白黑對稱一齊改'))
data={}; log=[]
for f,k,o,n,why in EE:
    if f not in data: data[f]=json.load(open(R+f))
    old=data[f][k]
    new=n if o is None else old.replace(o,n)
    assert new!=old
    data[f][k]=new; log.append((f,k,old,new,why))
# backups + write
def bak(p,suffix):
    b=p+suffix if not p.endswith('.json') else p[:-5]+suffix+'.json'
    if os.path.exists(b): raise SystemExit('backup exists '+b)
    shutil.copy2(p,b); return b
for f,d in data.items():
    p=R+f
    b=bak(p,'_before_consolidate' if f.startswith('batch4') else '_before_consolidate_b4')
    # preserve key order
    json.dump(d,open(p,'w'),ensure_ascii=False,indent=1)
# work sync
ws=collections.Counter(); miss=[]
byw=collections.defaultdict(list)
for f,k,old,new,why in log: byw[WORK[f]].append((k,old,new))
for w,L in byw.items():
    files=sorted(glob.glob(R+w+'/'+PAT[w]))
    for k,old,new in L:
        hit=0
        for fp in files:
            txt=open(fp).read().split('\n'); ch=False
            for i,line in enumerate(txt):
                for sep in ('\t','|||'):
                    if sep in line:
                        a,b=line.split(sep,1)
                        if b==old: txt[i]=a+sep+new; ch=True; hit+=1
                        break
            if ch:
                if not os.path.exists(fp+'_before_consolidate_b4'): shutil.copy2(fp,fp+'_before_consolidate_b4')
                open(fp,'w').write('\n'.join(txt))
        if hit==0: miss.append((w,k,old))
        ws[w]+=hit
json.dump(log,open('changes.json','w'),ensure_ascii=False,indent=1)
print('changed',len(log),collections.Counter(l[0] for l in log))
print('worksync',dict(ws)); print('MISS',miss)
