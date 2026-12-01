# 審稿必改（2026-12-02）：同步改 data_p4.json 同 work_p4/tr/*.tsv
import json,glob
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch5/in_4.json'))
FIX={
 94:('休め！今期が終わったら休め！','休みはやる！今期が終わったらな！'),
 421:('……今夜はちょっとだけ出しちゃったけど。','……今夜はちょっとだけ、手を出しちゃったけど。'),
 433:('黒い水のまとわりつき','黒い水がまとわりつく'),
 436:('餓鬼のお椀投げ','餓鬼の茶碗投げ'),
 446:('デリバリーのお兄さん','デリバリー配達員'),
 459:('オカルト研究会の大学生','ゴーストハンター部の大学生'),
 464:('徒歩配達のお姉さん','徒歩デリバリーのお姉さん'),
 478:('買い物帰りのおばさん','買い出しのアンティ'),
 517:('古いショップハウスの茶餐室','古いショップハウスのコピティアム'),
 708:('1階の茶餐室','1階のコピティアム'),
 709:('2階の古い間借り人','2階の古株の間借り人'),
 714:('1階：茶餐室のおじさんいわく、','1階：コピティアムのおじさんいわく、'),
 722:('茶餐室','コピティアム'),
 724:('古い間借り人の部屋','古株の間借り人の部屋'),
 917:('心臓が止まるかと思った','肝が冷えた……'),
}
d=json.load(open(B+'ja/batch5/data_p4.json'))
for i,(old,new) in FIX.items():
    k=inp[i]['key']; cur=d[k]
    if i==714:
        assert cur.startswith(old),(i,cur); d[k]=cur.replace(old,new,1)
    else:
        assert cur==old,(i,cur); d[k]=new
json.dump(d,open(B+'ja/batch5/data_p4.json','w'),ensure_ascii=False,indent=1)
# tsv
for f in glob.glob(B+'ja/batch5/work_p4/tr/t*.tsv'):
    lines=open(f,encoding='utf-8').read().split('\n'); ch=False
    for n,ln in enumerate(lines):
        if not ln: continue
        i,t=ln.split('\t',1); i=int(i)
        if i in FIX:
            nt=d[inp[i]['key']]
            if t!=nt: lines[n]=f'{i}\t{nt}'; ch=True
    if ch: open(f,'w',encoding='utf-8').write('\n'.join(lines))
print('applied',len(FIX))
