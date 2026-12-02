import json,os,shutil,glob,collections,sys
from edits import E
R='/home/claude/ghost-battles/i18n/ko/'
WORK={'batch5/data_p1.json':'batch5/work_p1','batch5/data_p2.json':'batch5/work_p2','batch5/data_p3.json':'batch5/work_p3','batch5/data_p4.json':'batch5/work_p4',
 'batch4/chatter_p1.json':'batch4/work_p1','batch4/chatter_p2.json':'batch4/work_p2','batch4/chatter_p3.json':'batch4/work_p3',
 'batch4/chatter_p4.json':'batch4/work_p4','batch4/chatter_p5.json':'batch4/work_p5','batch4/chatter_p6.json':'batch4/work_p6',
 'batch3/story_p1.json':'batch3/work','batch3/story_p2.json':'batch3/work_p2','batch3/story_p3.json':'batch3/work_p3','batch3/story_p4.json':'batch3/work_p4',
 'batch3/story_pb.json':'batch3/work_pb','batch2/quest.json':'batch2/work','batch1/names_item.json':'batch1/work'}
DRY='--dry' in sys.argv
data={}; log=[]
for f,k,o,n,why in E:
    if f not in data: data[f]=json.load(open(R+f))
    old=data[f][k]
    if o is None: new=n
    else:
        assert old.count(o)==1,(f,k,o,old)
        new=old.replace(o,n)
    assert new!=old,(f,k)
    data[f][k]=new; log.append((f,k,old,new,why))
for l in log: print(l[0],l[1],'\n  -',l[2],'\n  +',l[3])
if DRY: sys.exit()
SUF='_before_consolidate_b5'
for f,d in data.items():
    p=R+f; b=p[:-5]+(('_before_consolidate') if f.startswith('batch5') else SUF)+'.json'
    if os.path.exists(b): raise SystemExit('backup exists '+b)
    shutil.copy2(p,b)
    json.dump(d,open(p,'w'),ensure_ascii=False,indent=1)
ws=collections.Counter(); miss=[]
byw=collections.defaultdict(list)
for f,k,old,new,why in log: byw[WORK[f]].append((k,old,new))
for w,L in byw.items():
    files=[x for x in sorted(glob.glob(R+w+'/*')) if os.path.isfile(x) and '_before' not in x and x.endswith(('.tsv','.txt')) and 'compact' not in x and 'dump' not in x and 'review' not in x and 'ctx' not in x and 'lookup' not in x and 'speakers' not in x and 'exact' not in x]
    for k,old,new in L:
        hit=0
        for fp in files:
            txt=open(fp).read().split('\n'); ch=False
            for i,line in enumerate(txt):
                for sep in ('\t','|||',' '):
                    if sep in line:
                        a,b=line.split(sep,1)
                        if b==old and a.strip().isdigit() or (b==old and w=='batch1/work'):
                            txt[i]=a+sep+new; ch=True; hit+=1
                        break
            if ch:
                bk=fp+'_before_consolidate_b5'
                if not os.path.exists(bk): shutil.copy2(fp,bk)
                open(fp,'w').write('\n'.join(txt))
        if hit==0: miss.append((w,k,old[:40]))
        ws[w]+=hit
json.dump(log,open('changes.json','w'),ensure_ascii=False,indent=1)
print('changed',len(log),collections.Counter(l[0] for l in log))
print('worksync',dict(ws)); print('MISS',miss)
