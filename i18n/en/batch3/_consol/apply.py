import json,sys
sys.path.insert(0,'.')
from load import rows,B
byk={x['key']:x for x in rows}
E=[]  # (key,new,reason)
def ed(k,new,why): E.append((k,new,why))
def sub(k,old,new,why):
    cur=byk[k]['en']; assert old in cur,(k,old,cur); ed(k,cur.replace(old,new),why)
# --- 統籌清單
sub('story.f86318aa92','Netherworld Feel-Good System','Netherworld Nice System','統籌：陰司好好系統全 part＝Netherworld Nice System（跟 p1 定義句、p4）')
ed('story.924b999658','Good evening, this is Underworld News. With the seventh lunar month approaching, the Ghost Gate is expected to open on schedule.','統籌：鬼門＝the Ghost Gate（Hell 只用喺 Hell Money）；陰間新聞台＝Underworld News')
ed('story.8123bb98b5','Underworld News','統籌：陰間新聞台統一 Underworld News')
ed('story.058f76cca6','Hey, buddy. (Tap) ...Huh, your lamp went out.','統籌：拍膊頭鬼「兄弟」＝buddy（Bro 留畀 Bryan）；同 p4 同句統一')
ed('story.ba870db116','Hey, buddy. (Tap) ...Huh, your lamp went out.','同句跨 part 統一（p3 story.058f76cca6）')
ed('story.b71018c8fb','Good! This time, copy it word for word! And page five, "Lessons Learned"?','「收到」＝Copy that 已係口頭禪；黃總「照抄」唔好寫成 "Copy that"，免誤讀（p4 審稿建議）')
sub('story.d598f748f8','the kamaitachi travel','the Kamaitachi travel','新鬼名跟 part 2 圖鑑名 Kamaitachi（同 p4 Ushi-oni／Nekomata 處理）')
sub('story.80b6dabc1e','White-haired jiangshi -> Hanba','White-Haired Jiangshi -> Hanba','新鬼名跟 part 2 圖鑑名 White-Haired Jiangshi')
# --- 其他跨 part
sub('story.6a1ab81b33','the Yin-Yang Customs Office','Underworld Border Control','陰陽通關署：跟 p1 #882「Underworld Border Control · Rockbottom Branch」統一')
sub('story.6bd3494937','the road to the Yellow Springs','the Road to the Underworld','黃泉路：跟 p1 #86 The Road to the Underworld（地府一律 Underworld）')
sub('story.247c71d36c','On the seventh night,','On the Seventh Day,','頭七：跟 p1 棟篤笑 the Seventh Day 統一')
sub('story.cf3_dummy' if False else 'story.41d385f04c',' This game borrows the "bandaged head to toe, limping along" look from old cinema monster movies.','','DECISIONS 24／30：lore 造型說明（本作取…形象）刪')
# --- 同一中文原文跨 part 異譯 → 統一（揀一個）
pairs=[
 ('story.fdda0f1fb2','story.197c57de5d'),('story.7da4b04b9c','story.7adf7977a5'),('story.92f918bbe9','story.4e60dc272e'),
 ('story.0645ae79b8','story.a69e445a21'),  # 本官：用第三人稱 this official 版
 ('story.ac3b1fa224','story.4a99ae9bbf'),('story.6fb3be8b85','story.e76a7d499c'),('story.912dc0b0cc','story.7e64e5068c'),
 ('story.ec284e3d19','story.540a5657ce'),('story.dd02af839d','story.8b13bc9fc3'),('story.441bcbb88e','story.e524d44c48'),
 ('story.036c94454a','story.88b0a92ecc'),('story.dab2d5716b','story.a94b387163'),('story.0c125114a7','story.9f7f2d58c9'),
 ('story.b952262715','story.13cb91e70c'),('story.d6fc98040f','story.1bdd09dacd'),
 ('story.1b9f8fa5d1','story.e638292e0e'),('story.d4abc943eb','story.ba034b18df'),('story.f6ab0bb9bb','story.bd12189134'),
 ('story.6825b1b9bb','story.ebcf0d4422'),
 ('story.bedbd05a31','story.4d4ee7eb5a'),  # 紙紮車：用 p4 版
 ('story.083976d430','story.b9c2427c2d'),('story.b0036bb53a','story.c6a98561a0'),('story.14146db295','story.076828060b'),
 ('story.cccc7ceced','story.e9ffd28f84'),('story.73aa1a93f4','story.aacdc55de0'),('story.2e0b1dc506','story.d9749538fb'),
 ('story.1ff628634e','story.e29ab81ac1'),('story.bd0eb65637','story.270b101f27'),('story.fc488aa9c1','story.6551ce92b3'),
 ('story.40932528d6','story.98b8dc4174'),
]
for tgt,src in pairs:
    assert byk[tgt]['zh']==byk[src]['zh'],(tgt,src)
    ed(tgt,byk[src]['en'],f'同一中文原文跨 part 統一（跟 p{byk[src]["part"]} {src}）')
sub('story.f0_dummy' if False else [x['key'] for x in rows if x['part']==1 and x['idx']==928][0],"village chief of Bargain Bin Village","Village Chief of Bargain Bin Village",'Village Chief 大寫（glossary A；同女主版 fem.3850f735a2）')
# apply
parts={i:json.load(open(f'{B}/en/batch3/story_p{i}.json')) for i in range(1,5)}
log=[]
seen=set()
for k,new,why in E:
    assert k not in seen,k; seen.add(k)
    p=byk[k]['part']; old=parts[p][k]
    if old==new: print('NOCHANGE',k); continue
    parts[p][k]=new; log.append(dict(part=p,idx=byk[k]['idx'],key=k,zh=byk[k]['zh'],old=old,new=new,why=why))
for i,d in parts.items():
    json.dump(d,open(f'{B}/en/batch3/story_p{i}.json','w'),ensure_ascii=False,indent=1)
json.dump(log,open('changes.json','w'),ensure_ascii=False,indent=1)
print('changed',len(log))
