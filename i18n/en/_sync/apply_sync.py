# 英文跨批同步 2026-12-02：備份 → 套用 → 輸出改動清單
import json, os, shutil, sys
B='/home/claude/ghost-battles/i18n/en/'
# (檔案, key, 舊譯, 新譯, 類別)
I='batch1/names_item.json'; Q='batch2/quest.json'
CH=[
 # DECISIONS 11–13
 (I,'紙紮外賣','Paper Takeaway','Paper Takeout','D12 紙紮外賣'),
 (Q,'quest.a7a6e2d52d','Paper Takeaway box','Paper Takeout box','D12 紙紮外賣（引用）'),
 (I,'冥街夜市・暗巷','Night Market Back Alley','Ghost Street Night Market: Back Alley','D13 冥街夜市'),
 # DECISIONS 5
 (I,'長臂凍檸茶','Long-Arm Iced Lemon Tea','Long-Arm Iced Lime Tea','D5 長臂青檸'),
 # DECISIONS 6
 (I,'細喉搶食','Ravenous Food Grab','Thin-Throat Food Grab','D6 細喉搶食照譯'),
 # DECISIONS 7 指定詞
 (I,'引擎蓋爆米花','Car-Bonnet Popcorn','Car-Hood Popcorn','D7 bonnet→hood'),
 (I,'廁所最後一程','Last Trip to the Loo','Last Trip to the Bathroom','D7 loo→bathroom'),
 (I,'三角尺','Set Square','Triangle Ruler','D7 set square→triangle ruler'),
 (I,'半盒瓜子糖果盒','Half-Empty Box of Melon Seeds and Sweets','Half-Empty Box of Melon Seeds and Candy','D7 sweets→candy'),
 (I,'名鬼排班','Famous Ghost Rota','Famous Ghost Schedule','D7 rota→schedule'),
 (I,'失物','Lost Property','Lost Item','D7 lost property→lost item'),
 (I,'天台機房','Rooftop Plant Room','Rooftop Machine Room','D7 plant room→machine room'),
 (I,'Polong 鑽進隊伍','Polong Slips into the Queue','Polong Slips into the Line','D7 queue→line'),
 (I,'Tikbalang 長腿跨過隊伍','Tikbalang Steps over the Queue','Tikbalang Steps over the Line','D7 queue→line'),
 (I,'排到最後','Last in the Queue','Last in Line','D7 queue→line'),
 (I,'排隊','Queueing','Waiting in Line','D7 queue→line'),
 (I,'垃圾槽','Rubbish Chute','Trash Chute','D7 rubbish→trash'),
 (I,'垃圾桶','Rubbish Bin','Trash Can','D7 rubbish→trash'),
 (I,'垃圾籠','Rubbish Cage','Trash Cage','D7 rubbish→trash'),
 (I,'垃圾房外柱','Pillar Outside the Bin Room','Pillar Outside the Trash Room','D7 rubbish→trash（bin 同類）'),
 (I,'後樓梯・垃圾房','Back Stairs · Bin Room','Back Stairs · Trash Room','D7 rubbish→trash（bin 同類）'),
 (I,'垃圾箱前','In Front of the Bins','In Front of the Trash Cans','D7 rubbish→trash（bin 同類）'),
 (I,'熟食中心','Hawker Centre','Hawker Center','D7 Hawker Center'),
 (I,'南下古道（冷灰青石、山霧）','Cold Grey Stone','Cold Gray Stone','D7 gray'),
 # D7 精神延伸：英式用詞（D12 已定 takeout）
 (I,'外賣大單','Big Takeaway Order','Big Takeout Order','D7/D12 延伸 takeaway→takeout'),
 (I,'Toyol 的外賣保溫袋',"Toyol's Takeaway Thermal Bag","Toyol's Takeout Thermal Bag",'D7/D12 延伸 takeaway→takeout'),
 (I,'整層加班叫外賣','Whole Floor on Overtime Orders Takeaway','Overtime Floor Orders Takeout','D7/D12 延伸 takeaway→takeout（兼採 b1 建議 #43 去歧義）'),
 (I,'隔夜外賣','Day-Old Takeaway','Day-Old Takeout','D7/D12 延伸 takeaway→takeout'),
 (I,'手推車旁','By the Trolley','By the Cart','D7 延伸：美式 trolley＝電車，會誤解'),
 # review_b2 建議（採用）
 (Q,'quest.c452368ded','Win Over Old Jiangshi','Win over Old Jiangshi','b2 建議：任務名句首大寫'),
 (Q,'quest.1aa0af64bc','Put the Nail Back in Pontianak','Put the nail back in Pontianak','b2 建議：任務名句首大寫'),
 (Q,'quest.eb6996427b',"Untie Pocong's Knots","Untie Pocong's knots",'b2 建議：任務名句首大寫'),
 (Q,'quest.ce49eb3cb9','Walk Penanggal Home','Walk Penanggal home','b2 建議：任務名句首大寫'),
 (Q,'quest.087ef9b4b2',"I'm very busy,\nI had basketball.","I'm very busy.\nGot basketball.",'b2 建議 #261'),
 (Q,'quest.63fc9838ac','the stitching is four stitches per inch','the stitching is only four stitches per inch','b2 建議 #286'),
 (Q,'quest.65eaf01dcb',"...I'm only skin and bones because there was nothing to eat, actually.","...Honestly, I'm all bones because there was never anything to eat.",'b2 建議 #391'),
 (Q,'quest.05d95b3412',"I'll pay you back a bunch.","I'll make it up to you with a whole bunch of bananas.",'b2 建議 #444（改寫：直接講香蕉）'),
 (Q,'quest.50e8ce006a','instantly goes wet','instantly fills with water','b2 建議 #494'),
 (Q,'quest.32183fec09','then how do we celebrate the Winter Solstice?','then what do we eat at Winter Solstice?','b2 建議 #537'),
 (Q,'quest.2e2ab38469',"They'll only issue a ticket for one Hell Money Exchange plus one lifebuoy.","It takes one Hell Money Exchange plus one lifebuoy before they'll issue a ticket.",'b2 建議 #679'),
 (Q,'quest.7a4ba2d032',"it's an occupational habit.","it's an occupational hazard.",'b2 建議 #707'),
 (Q,'quest.856cfd2323','A Burnkin burned down to you,','A Burnkin, burned and sent down to you,','b2 建議 #768'),
 # 統籌 12-02 裁定（追加）
 (I,'凍檸茶','Iced Lemon Tea','Iced Lime Tea','裁定1 凍青檸茶（m_ningmengcha）'),
 (I,'水鬼上岸喝凍檸茶','Iced Lemon Tea','Iced Lime Tea','裁定1 凍青檸茶（地圖事件 goods＝m_ningmengcha）'),
 (Q,'quest.eea3b71517','iced lemon tea','iced lime tea','裁定1 凍青檸茶（救生圈配方 m_ningmengcha×2）'),
 (I,'不准回「哦」','No Replying "OK"','No Replying "k."','裁定2 哦＝"k."'),
 (I,'哦','OK','k.','裁定2 哦＝"k."'),
 ('batch1/names_ghost.json','拍拖七年，佢只係回「哦」','Seven Years Together, and She Only Got "OK"','Seven Years Together, and All He Sent Was "k."','裁定2 哦＝"k."'),
 (I,'請冼小姐開調解會','Ms. Seen','Ms. Sinn','裁定3 冼小姐＝Ms. Sinn'),
 (I,'冼小姐：蛋糕依職級分配','Ms. Seen','Ms. Sinn','裁定3 冼小姐＝Ms. Sinn'),
 (I,'冼小姐：第二課','Ms. Seen','Ms. Sinn','裁定3 冼小姐＝Ms. Sinn'),
 (I,'請冼小姐核對員工檔案','Ms. Seen','Ms. Sinn','裁定3 冼小姐＝Ms. Sinn'),
 (I,'冼小姐：合照要統一表情','Ms. Seen','Ms. Sinn','裁定3 冼小姐＝Ms. Sinn'),
 (I,'請冼小姐做工傷評估','Ms. Seen','Ms. Sinn','裁定3 冼小姐＝Ms. Sinn'),
 (Q,'quest.29bea1f08b','Ms. Seen','Ms. Sinn','裁定3 冼小姐＝Ms. Sinn'),
]
data={}
for f in {c[0] for c in CH}:
    p=B+f; bk=p.replace('.json','_before_sync.json')
    if not os.path.exists(bk): shutil.copy2(p,bk)
    data[f]=json.load(open(bk))  # 永遠由備份重做，可重跑
log=[]
for f,k,old,new,cat in CH:
    v=data[f][k]
    if old not in v: sys.exit(f'搵唔到：{f} {k} {old!r} in {v!r}')
    nv=v.replace(old,new,1); data[f][k]=nv; log.append((cat,f,k,v,nv))
for f,d in data.items():
    json.dump(d,open(B+f,'w'),ensure_ascii=False,indent=1)
json.dump(log,open(B+'_sync/changes.json','w'),ensure_ascii=False,indent=1)
print('改動',len(log))
