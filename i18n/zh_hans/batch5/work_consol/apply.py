# 第五批简中跨 part 统一：逐条校验旧译才改；可重跑（已改过的自动跳过）
import json,shutil,os
Z='/home/claude/ghost-battles/i18n/zh_hans/'
C=[
# (file, key, old, new, reason)
('batch3/story_p3.json','story.9ff2e69b65','吹哨拦截：身边敌人全都要跟他登记，冲过来的马上脚软。','吹哨拦截：身边敌人全都要跟他登记，冲过来的马上腿软。','全库腿软（统筹清单）'),
('batch3/story_p3.json','story.6386927713','老僵与 Pocong 同时在场：一起跳，全场脚软。','老僵与 Pocong 同时在场：一起跳，全场腿软。','全库腿软；与第五批 p1 同句一致'),
('batch3/story_p3.json','story.6066611cf8','牛头顶、马面踩：前排一行敌人吓得弹起再脚软。','牛头顶、马面踩：前排一行敌人吓得弹起再腿软。','全库腿软'),
('batch3/story_p3.json','story.718c9b4ee2','任 2 只僵尸同场：霸体加身（脚软、吓退无效），受伤 −10%。','任 2 只僵尸同场：霸体加身（腿软、吓退无效），受伤 −10%。','全库腿软'),
('batch3/story_p3.json','story.0f837a3bda','两只同场：全队闪避 +12%；我方迷路、脚软效果 +1 秒。','两只同场：全队闪避 +12%；我方迷路、腿软效果 +1 秒。','全库腿软'),
('batch5/data_p4.json','data.8b379408a5','棺材板要厚，我睡惯实木。','棺材板要厚，本官睡惯实木。','老僵自称本官（style §5，统筹清单）'),
('batch5/data_p4.json','data.ccaaab10ac','棺材板要厚，我睡惯实木。','棺材板要厚，本官睡惯实木。','同上（粤／普双槽同译）'),
('batch5/data_p4.json','data.40f04502e7','我不是跳，我是走。走了两百年都是这样走。','本官不是跳，本官是走。走了两百年都是这样走。','老僵自称本官'),
('batch5/data_p4.json','data.97161daf3a','叫我都市传说？总比叫我老人家好。','叫本官都市传说？总比叫老人家好。','老僵自称本官'),
('batch5/data_p3.json','data.48670c2398','砸中会回血。','砸中会吸血。','drain＝吸血（“吸返血”）；同文件 FAC.chan“吸血”（统筹清单）'),
('batch5/data_p3.json','data.906420aafe','没有公交的站牌','没有巴士的站牌','地标名跟第一批地名“巴士站”（同图 env）；对白才用公交（统筹清单）'),
('batch5/data_p4.json','data.4a6d13f966','开放区　过劳鬼市集（公交总站夜市）','开放区　过劳鬼市集（巴士总站夜市）','区域名＝地名，跟第一批巴士站／废巴士厂（统筹清单）'),
('batch5/data_p4.json','data.c6794f1f06','每 16 秒一顶：身边敌人 0.8 倍伤害＋吓得弹起，再嘲讽 3 秒。','每 16 秒一顶：身边敌人 0.8 倍伤害＋吓弹起，再嘲讽 3 秒。','状态名“吓弹起”（第一批 ui、p1 技能说明）；叙述句才用“吓得弹起”'),
('batch5/data_p4.json','data.0907254ae8','每 10 秒优先打飞行敌人（没有就打最近的）：1.2 倍伤害＋拉到地面。','每 10 秒优先打飞行敌人（没有就打最近的）：1.2 倍伤害＋拉下地。','“拉落地”机制词跟 p1 TAGS 拉“腿软拉下地”、第一批 ui（p4 审稿建议 5）'),
('batch5/data_p4.json','data.fdebd2c64c','production 挂了？！不要啊！','线上挂了？！不要啊！','D23 一般夹英换中文（p4 审稿建议 2）'),
('batch5/data_p2.json','data.deb82d3c85','本将战死沙场，还未收兵。','本将战死沙场，还没收兵。','同鬼 ABIL 版 #224“还没收兵”一致（p2 审稿建议 1）'),
('batch5/data_p1.json','data.6e518b33fd','喝口凉茶，降火回气，苦到恶鬼都皱眉。','喝口凉茶，降火回气，苦得恶鬼都皱眉。','glossary：书面 X到→X得（p1 审稿建议 2）'),
('batch5/data_p1.json','data.93dcc39e01','一颗一颗算，算到壳都爆了。','一颗一颗算，算得壳都爆了。','同上（p1 审稿建议 3）'),
('batch5/data_p4.json','data.b2c73e905d','加班族下班、IT 值夜班、阿姨倒垃圾，全都经过茶水间、工位走道去电梯。','加班仔下班、IT 值夜班、阿姨倒垃圾，全都经过茶水间、工位走道去电梯。','同图 people 名第一批定“加班仔”'),
('batch5/data_p2.json','data.5cf05c1c4a','岭南民间相传溺死的人化为水鬼，要拉人落水做“替身”才能离开（“水鬼找替身”）。本作设定为河口淹死的亡魂结成的军团。','岭南民间相传溺死的人化为水鬼，要拉人下水做“替身”才能离开（“水鬼找替身”）。本作设定为河口淹死的亡魂结成的军团。','跟第一批技能名“拉人下水”'),
]
bk=bk={'batch3/story_p3.json':'batch3/story_p3_before_consolidate5.json'}
for i in range(1,5): bk[f'batch5/data_p{i}.json']=f'batch5/data_p{i}_before_consolidate.json'
files=sorted({c[0] for c in C}|{f'batch5/data_p{i}.json' for i in range(1,5)})
D={}
for f in files:
    if f in bk and not os.path.exists(Z+bk[f]): shutil.copy(Z+f,Z+bk[f]); print('backup',bk[f])
    D[f]=json.load(open(Z+f))
n=skip=0; log=[]
for f,k,old,new,why in C:
    cur=D[f][k]
    log.append(dict(file=f,key=k,old=old,new=new,why=why))
    if cur==new: skip+=1; continue
    assert cur==old,(f,k,cur)
    D[f][k]=new; n+=1
for f in files:
    json.dump(D[f],open(Z+f,'w'),ensure_ascii=False,indent=1)
json.dump(log,open(Z+'batch5/work_consol/changes.json','w'),ensure_ascii=False,indent=1)
print('changed',n,'skipped',skip)
