import json,shutil,os,collections
R='/home/claude/ghost-battles/i18n/en/'
F={'p1':R+'batch5/data_p1.json','p2':R+'batch5/data_p2.json','p3':R+'batch5/data_p3.json','p4':R+'batch5/data_p4.json',
   'b3p1':R+'batch3/story_p1.json','b3p3':R+'batch3/story_p3.json','b3p4':R+'batch3/story_p4.json','b3pb':R+'batch3/story_pb.json',
   'b1item':R+'batch1/names_item.json'}
E=[
# --- 統籌清單 ---
('p2','data.3c14f4fea1','Big Brother:','Brother:','「哥」信件稱呼避 Orwell Big Brother（同「老大」the boss 同一原則）'),
('p3','data.245176acde',"I'll be a Wandering Soul soldier.","I'll be one of the Wandering Soul troops.",'遊魂兵＝Wandering Soul troops（統籌）'),
('p4','data.3f0e804d40','Drifting Souls','Wandering Souls Adrift','遊魂＝Wandering Soul 專名一致（裝置名）'),
('b3p1','story.a320ae7197','wandering souls fear the light','Wandering Souls fear the light','I1 大寫'),
('b3p3','story.25b6805ddb','occupied by wandering souls','occupied by Wandering Souls','I1 大寫'),
('b3p3','story.0cc9d2b689','a wandering soul hanging','a Wandering Soul hanging','I1 大寫'),
('b3p4','story.d0d4e67a6b','a wandering soul in the audience','a Wandering Soul in the audience','I1 大寫'),
('b3p4','fem.3850f735a2','gang of wandering souls','gang of Wandering Souls','I1 大寫'),
('b3p4','fem.c8f19cc3d9','gang of wandering souls','gang of Wandering Souls','I1 大寫'),
('b3p3','story.81d36c4efc','My staff badge only','My staff ID only','員工證／工牌＝staff ID'),
('b3p4','story.277dc33899','my company staff pass','my company staff ID','員工證＝staff ID'),
('b3p4','fem.7f903a2f7c',"Brother Fook's work pass","Brother Fook's staff ID",'工作證＝staff ID（同組 fem.d49c289709 一致）'),
('b3pb','story.34c7ef45ee',"That's how my company ID photo came out too.","That's how my staff ID photo came out too.",'員工證＝staff ID'),
('b3p1','story.373f9f351a',"I'm the accountant for the Hungry Ghost King's manor. Five hundred years of the manor's books","I'm the accountant for the Hungry Ghost King's Manor. Five hundred years of the Manor's books",'餓鬼王大宅＝Hungry Ghost King\'s Manor（專名大寫，跟 b5p3 地頭名）'),
('b3p1','story.deb53a12a8','Every year the manor bought','Every year the Manor bought','同上'),
('b3p1','story.8d4b644aff',"The Hungry Ghost King's manor bought","The Hungry Ghost King's Manor bought",'同上'),
('b1item','三層洋樓（一間）','Three-Story Mansion (One Unit)','Paper Three-Story Villa (One Unit)','三層洋樓＝Paper Three-Story Villa 統一（避同 Paper Mansion 撞）'),
('p2','data.0c6947ffad','+30 Energy at start','+30 starting energy','能量＝energy（細楷，同 p1／p4「starting energy」一致；同 Fear 分開）'),
('p1','data.edbc2982af','A phone is what killed him','A phone is what killed them','橫死類共用字串，用 them（p1 審稿建議 7）'),
('b3p1','story.4d5f7cb5c4','a phone is what killed him','a phone is what killed them','共用於 shuigui／n30_wutou／n30_zipai 三隻，用 them'),
# --- 審稿建議採納 ---
('p1','data.537e14607a',"A yokai, the Gashadokuro, that only spread in Japan's Showa era (the 1960s):","The Gashadokuro, a yokai that only spread in Japan's Showa era (the 1960s):",'p1 建議 2'),
('p1','data.8210bf2a9d',"Even a minute late won't rub off.","Clock in a minute late and it never rubs off.",'p1 建議 5'),
('p1','data.2937a8a053','30% less conscientious','30% less conscience','p1 建議 6'),
('p1','data.feaf9afa06','in the 36-degree heat','in the 36-degree Celsius heat','p1 建議 8（美國讀者會當華氏）'),
('p2','data.d754408459','Forty years of morning exercise in the park with Auntie.','A morning-exercise auntie swung it in the park for forty years.','p2 建議 1'),
('p2','data.0fb2b872c8','two takeouts','two takeout orders','p2 建議 3'),
('p2','data.4a06718c94','and fast burst ghosts.','and ghosts with fast burst damage.','p2 建議 4'),
('p2','data.7962202574','You lot up there','You folks up there','p2 建議 5（英式）'),
('p2','data.b9cab77408','You lot up there','You folks up there','p2 建議 5（英式）'),
('p3','data.c3bda2217a',"I'm cold enough already.","I'm already ice.",'p3 建議'),
('p3','data.afa158aa9f','he never makes it out of town either','he never finds his way out either','p3 建議'),
('p3','data.3f0ebd13cb',"I'll go away... a little bit away.","I'll move along... a little.",'p3 建議'),
('p3','data.40d3be28d6','"There\'s only one set of prints. One foot."','"There\'s only one footprint."','p3 建議（山魈單腳）'),
('p3','data.a804c26702','Give me the neighbor price','Give me the neighborhood discount','p3 建議'),
('p3','data.4fe0db80bc',"I'll go get money from the water...","I'll dive down for the money...",'p3 建議'),
('p3','data.0c1b1e4245','the moment it touches a wick','the moment they touch a wick','p3 建議'),
('p3','data.5655f6a4b9','a dark figure in your room','a dark figure in your office','p3 建議（同 #872 office 一致）'),
('p3','data.d885326754','Portraits of Past Directors','Portraits of Past Board Members','p3 建議（Director 已係職級）'),
('p4','data.e3eac11456',"Can't get in here yet","Can't get in here until it is",'p4 建議'),
('p4','data.9cf53a479b',"What haven't I seen","What haven't I seen?",'p4 建議'),
('p4','data.aad6f2d988','ties up the whole floor!','ties up everyone on the floor!','p4 建議（成層人）'),
('p4','data.d3fb6f13e7','move 20%-plus slower','move just over 20% slower','p4 建議'),
('p4','data.14284d6966','In the storeroom there','In the stockroom there','p4 建議（倉庫 Stockroom／雜物房 Storeroom 分開）'),
('p4','data.8b379408a5',"I'm used to solid wood.","I'm used to sleeping on solid wood.",'p4 建議'),
('p4','data.ccaaab10ac',"I'm used to solid wood.","I'm used to sleeping on solid wood.",'p4 建議（普通話版同步）'),
('p4','data.a7504a7f26','this flat was her whole life','this place was her whole life','p4 建議（店屋唔係組屋）'),
('p4','data.dd3e768463','Cut it into small pieces.','Cut it into smaller pieces.','p4 建議'),
]
data={k:json.load(open(f)) for k,f in F.items()}
touched=set(); log=[]
for p,key,old,new,why in E:
    v=data[p][key]
    assert v.count(old)==1,(p,key,old,v)
    data[p][key]=v.replace(old,new); touched.add(p); log.append((p,key,old,new,why))
for p in touched:
    f=F[p]
    bk=f.replace('.json','_before_consolidate.json') if p.startswith('p') else f.replace('.json','_before_b5consolidate.json')
    if not os.path.exists(bk): shutil.copy(f,bk)
    json.dump(data[p],open(f,'w'),ensure_ascii=False,indent=1)
json.dump(log,open('changes.json','w'),ensure_ascii=False,indent=1)
print(len(log),'edits',collections.Counter(x[0] for x in log))
