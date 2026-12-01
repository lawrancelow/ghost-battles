# (file_rel, key, old_sub, new_sub)  — substring replace; old_sub must occur exactly once
B4='batch4/chatter_p{}.json'; B3='batch3/story_p{}.json'
E=[
 (B4.format(1),'chatter.167c51a032',None,'구풍유는 향수가 아니야. 내 월급이지.','風油統一 구풍유（同 p6 同句逐字一致）'),
 (B4.format(1),'chatter.744ad21d2b','찹쌀 경단','새알심','湯圓統一 새알심'),
 (B4.format(1),'chatter.c2921bac8d','보면 바로 모셔 간다','보면 바로 거둬 간다','白無常帽「一見就收」同 p3 named.baiwu[0] 統一（거두다＝勾魂）'),
 (B4.format(3),'chatter.c7823ef7fd','십장 노릇','반장 노릇','工頭同一句兩變體統一 반장（review_p3 建議 3）'),
 (B4.format(3),'chatter.bc9dd55dc7','‘전투 외적 요인’ 증명서','‘불가항력’ 확인서','非戰之罪同一句兩變體統一（review_p3 建議 4）'),
 (B4.format(3),'chatter.113196034a','날로 땀을','나로 땀을','「날로」易讀成生吃，跟變體 [1]（review_p3 建議 1）'),
 (B4.format(3),'chatter.bb5ab83be4','그녀의 불','상대의 불','style.md 避그녀（review_p3 建議 2）'),
 (B4.format(4),'chatter.9014d5a529','얼굴 없는 귀신을','놋페라보를','無臉鬼＝놋페라보（全批 12 處）'),
 (B4.format(4),'chatter.db50d7daf4','얼굴 없는 귀신을','놋페라보를','同上'),
 (B4.format(6),'chatter.645bde1225',None,'‘보면 돈 들어온다’고요? 당신을 보니, 돈은 안 들어오네요. (백무상)','一見生財＝‘보면 돈 들어온다’（batch3／p2／p3 全部）'),
 (B4.format(6),'chatter.d501ebde0b','흰 것 하나, 검은 것 하나가','흰 옷 하나, 검은 옷 하나가','似講物件（review_p6 建議 2）'),
 (B4.format(6),'chatter.dcf04ce0b6','누군가 그를 기억해 줄 때까지','누군가 기억해 줄 때까지','style.md 避그／그녀；同第三批女主版對齊'),
 (B4.format(6),'chatter.8cd25ce936','그의 등 뒤에','아복 등 뒤에','style.md 避그'),
 (B4.format(6),'chatter.184639596b','그의 등 뒤에','아복 등 뒤에','style.md 避그'),
 (B3.format('4'),'fem.73ca3c65cd','누군가 그녀를 기억해 줄 때까지','누군가 기억해 줄 때까지','style.md 避그녀；同第四批男主版對齊'),
 (B3.format('4'),'fem.4fad7183f8','그녀 등 뒤에','아복 등 뒤에','style.md 避그녀；同第四批男主版對齊'),
 (B3.format('b'),'story.716a8ca77b','탕위안','새알심','湯圓統一 새알심（統籌清單）'),
 (B3.format('b'),'story.d47dcc8082','탕위안','새알심','同上'),
 (B3.format('1'),'story.1bca42da13','천오백 냥','천오백 전','一千五百錢統一 천오백 전（統籌清單）'),
 (B3.format('1'),'story.87813bfd2f','강시몰이……','강시 몰이……','趕屍＝강시 몰이（分寫，glossary §I-1）'),
 (B3.format('3'),'story.23dcda6e06','금고를','돈통을','收銀箱＝돈통（glossary）'),
 (B3.format('3'),'story.86da8374e7','네 금고','네 돈통','同上'),
 (B3.format('4'),'story.3888ca9041','멘톨 오일','구풍유','風油統一 구풍유（統籌清單）'),
 (B3.format('4'),'story.223efda1f7','체크기는','출퇴근 기록기는','打卡機＝출퇴근 기록기（glossary §I-3）'),
 (B3.format('4'),'story.bd3bd55863','출근 체크기가','출퇴근 기록기가','同上'),
 (B3.format('4'),'story.575f7845e9','아래에 있는 점한테','아래에 있는 점(聻)한테','聻名詞一律帶漢字（DECISIONS 17）'),
 ('batch2/quest.json','quest.550b08bfe9',None,'찌르르르르르!','Pelesit 唧＝찌르，每多一唧加一르（跟 batch3／第四批）'),
]
import re
TAG=[]
