import json,re,collections,sys
B='/home/claude/ghost-battles/i18n/'
def ph(s): return sorted(re.findall(r'%%|%[-0-9.]*[sdf]|\{[^}]*\}|\[/?[a-z_]+(?:=[^\]]*)?\]|<[^>]+>',s))
tot=0;bad=0
for p in range(1,7):
    inp=json.load(open(B+'batch6/in_%d.json'%p)); out=json.load(open(B+'ja/batch6/ui_p%d.json'%p)); old=json.load(open(B+'ja/batch6/ui_p%d_before_consolidate.json'%p))
    keys=[x['key'] for x in inp]
    assert list(out.keys())==keys==list(old.keys()), p
    empty=[k for k,v in out.items() if not v.strip() and old[k].strip()]
    diffs=[k for k in keys if out[k]!=old[k]]
    phbad=[]; nl=[]
    for x in inp:
        k=x['key']
        if ph(out[k])!=ph(old[k]): phbad.append(k)
        if out[k].count('\n')!=old[k].count('\n') or out[k].count('\\')!=old[k].count('\\'): nl.append(k)
    # 對原文：佔位符（%系、{}）同原文一致（只查今次改過嘅條）
    srcbad=[k for x in inp for k in [x['key']] if k in diffs and sorted(re.findall(r'%[-0-9.]*[sdf]|%%|\{[^}]*\}',x['zh']))!=sorted(re.findall(r'%[-0-9.]*[sdf]|%%|\{[^}]*\}',out[k]))]
    print('p%d 條數 %d＝輸入 %d｜改動 %d｜空 %d｜佔位符/標籤同改前不符 %d｜\\n/反斜線不符 %d｜改動條佔位符同原文不符 %d'%(p,len(out),len(inp),len(diffs),len(empty),len(phbad),len(nl),len(srcbad)))
    bad+=len(empty)+len(phbad)+len(nl)+len(srcbad)+(len(out)!=len(inp)); tot+=len(diffs)
for f in ['batch1/names_item','batch2/quest','batch3/story_p1','batch3/story_p4','batch4/chatter_p6','batch5/data_p1']:
    a=json.load(open(B+'ja/'+f+'.json')); b=json.load(open(B+'ja/'+f+'_before_consolidate_b6.json'))
    d=[k for k in a if a[k]!=b.get(k)]
    e=[k for k in d if ph(a[k])!=ph(b[k]) or not a[k].strip()]
    print(f,'條數',len(a),'＝',len(b),'改動',len(d),'問題',len(e)); bad+=len(e)+(len(a)!=len(b)); tot+=len(d)
print('總改動',tot,'問題',bad)
