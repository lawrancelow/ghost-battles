# 英文第三批 part 2（劇情 story）獨立審稿 — 2026-12-02

輸入 `batch3/in_2.json` 1059 條；譯文 `en/batch3/story_p2.json`。逐條對照中文底本、講者、上下文睇晒；另用腳本對 batch1 譯名（names_ghost／names_item）、batch2 quest、part 1／3 嘅「收到」做交叉核對。

**總評**：必改 18 條（已直接改入 story_p2.json，改前備份 `story_p2_before_review.json`）；建議 8 條（未改）；要老闆拍板 0 項。
整體質素高：角色聲線（阿福 deadpan 冇驚嘆號、系統 dear~、輝哥、龐總「大家庭」、考核官公務員腔）穩定，笑點大多放句尾，換梗（ROCKBOTTOM 跌 ROCK、Tycoon→Typhoon、privilege、Copy that）成立。必改主要係術語未跟 batch1／glossary、DECISIONS 22／24 要求，同兩處笑點／指代問題。

## 統籌 DECISIONS 18–25 落實情況
- 22 收到＝Copy that：#118、#135、#136、#983 已係；**#229 學生群組 "Got it." 改 Copy that**（見下表）。#1023「收到的命令」係動詞 received，唔屬口頭禪，照留。
- 22 福報＝privilege：#116、#252 已係 "it's a privilege"／"OVERTIME IS A PRIVILEGE"，全份冇 blessed。
- 24 lore 開發備註：#404、#408、#417 已刪（#417 連「STORY_BIBLE 人物卡」一併刪）。
- 三更嬸＝**Auntie Midnight**、抬棺鬼＝**Coffin-Bearer Ghost**：審稿同意，定案（三更＝半夜，Auntie 合大馬／港式稱呼；抬棺鬼直白準確）。請統籌寫入 glossary C 表（取代「三更嬸 待」）。
- 21、25：本 part 無涉及問題（餓鬼「脖子細」等照底本）。

## 必改（已改入 story_p2.json）
| key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|
| #27 `story.60dab169b8` | 冼小姐，單據是真的。那位陽間人特地請紙紮店老闆開的。 | Ms. Seen, the receipt is real. The living person had the paper-offerings shop owner write it up specially. | Ms. Sinn, the receipt is real. The living person had the paper-offerings shop owner write it up specially. | glossary C／G2：冼小姐＝Ms. Sinn（統籌 12-02 定，明文禁用 Ms. Seen） |
| #125 `story.0dc9c08c9e` | 謝謝冼小姐！ | Thank you, Ms. Seen! | Thank you, Ms. Sinn! | 同上 |
| #215 `story.39a6d4d128` | 我的筆記！誰這麼好心幫我收……我還沒溫完啊！ | My notes. Who was kind enough to pack them... I haven't finished revising. | My notes. Who was kind enough to pack them... I haven't finished studying. | DECISIONS 7 美式：revise 喺美式英文係「修改文稿」，溫書應講 study |
| #229 `story.669dfc6608` | 02:46\|收到。 | 02:46\|Got it. | 02:46\|Copy that. | DECISIONS 22「收到」全批統一 Copy that；男主版同一格群組（part 1）已係 "Okay, Boss Wong. Copy that."，女主版要對稱，亦呼應第 6 章「不收到」梗 |
| #404 `story.6b4481389c` | 馬來民間的地靈 Jembalang（土地鬼），動土、開墾冒犯它就會作祟；Skeat《Malay Magic》（1900）有記。原擬 Orang Minyak，因其傳說核心涉性侵犯，已換掉。 | Jembalang, the earth spirit of Malay folk belief: break ground or clear land without its leave, and it will haunt you. Recorded in Skeat's Malay Magic (1900). Orang Minyak was originally planned for this slot, but was replaced because the core of its legend involves sexual assault. | Jembalang, the earth spirit of Malay folk belief: break ground or clear land without its leave, and it will haunt you. Recorded in Skeat's Malay Magic (1900). | DECISIONS 24：刪走開發備註句（原擬 Orang Minyak…已換掉） |
| #408 `story.e03fdd8957` | 民間殭屍傳說：殭屍再變為旱魃，旱魃再變為「犼」，是屍怪的最高一級；明代陳繼儒《偃曝談餘》亦記東海有獸名犼，能與龍鬥。（出處待美術出圖前再核對原文） | From jiangshi folklore: a jiangshi can become a Hanba, and a Hanba can become a Hou, the highest rank of corpse monster. The Ming-dynasty writer Chen Jiru's Yanpu Tanyu also records a beast called Hou in the East Sea that could fight dragons. (Sources to be rechecked against the original text before the art is finalized.) | From jiangshi folklore: a jiangshi can become a Hanba, and a Hanba can become a Hou, the highest rank of corpse monster. The Ming-dynasty writer Chen Jiru's Yanpu Tanyu also records a beast called Hou in the East Sea that could fight dragons. | DECISIONS 24：刪走開發備註（出處待美術出圖前再核對原文） |
| #417 `story.1d1b4b5596` | 本作原創（STORY_BIBLE 人物卡）：地府集團區域經理、阿福的直屬上司；口頭禪「我們是一個大家庭」，絕對不會認錯，所以永遠不會投降。立繪用老闆原有的圖（定案之前先用暫代圖）。 | Original to this game (STORY_BIBLE character card): Regional Manager of the Underworld Group and Ah Fook's direct superior. Catchphrase: "We are one big family." He never admits he's wrong, so he never surrenders. Portrait uses the boss's original art (placeholder until finalized). | Original to this game: Regional Manager of the Underworld Group and Ah Fook's direct superior. Catchphrase: "We are one big family." He never admits he's wrong, so he never surrenders. | DECISIONS 24：刪走開發備註「立繪用老闆原有的圖（定案之前先用暫代圖）」；另「（STORY_BIBLE 人物卡）」係內部文件名，同屬開發備註，一併刪（請中文組同步） |
| #670 `story.b5188f0b71` | 達標！開放枯井巷！ | Target met! Dry Well Lane is open! | Target met! Dry-Well Lane is open! | batch1 定譯 Dry-Well Lane（資源區 B　枯井巷），同 part 內 #861/#880 已用連字號，統一 |
| #672 `story.a7cd2bfa9f` | 恭喜親！新區開放了～把枯井巷發展好，考核官「錢不漏」就會來～他說路費要你出哦～ | Congratulations, dear! A new zone is open~ Develop Dry Well Lane, and Inspector Watertight Chin will come~ He says you're paying his travel expenses, dear~ | Congratulations, dear! A new zone is open~ Develop Dry-Well Lane, and Inspector Watertight Chin will come~ He says you're paying his travel expenses, dear~ | 同上 |
| #707 `story.64b71c62bd` | 恭喜親！枯井巷開放～另外，Dato' 冥局長說，酒館的牌照可以談了哦～ | Congratulations, dear! Dry Well Lane is open~ Also, Director-General Dato' Ming says the tavern license is now up for discussion, dear~ | Congratulations, dear! Dry-Well Lane is open~ Also, Director-General Dato' Ming says the tavern license is now up for discussion, dear~ | 同上 |
| #780 `story.825986b6df` | （走了一圈，停在村口那片空地前）……阿福。這條村，你建得不錯。 | (walks a full lap and stops in front of the empty lot by the village gate) ...Ah Fook. You've built this village well. | (walks a full lap and stops in front of the empty lot by the village gate) ...Ah Fook. This village you've built—not bad. | 原譯 "built this village well" 同下句 "rarely says 'well'" 笑點唔成立（well 唔似一句稱讚）；改用 not bad 對應「不錯」 |
| #781 `story.9e7709c504` | 龐總很少說「不錯」。牛頭手上的印章掉在地上。 | Boss Pong rarely says "well." The stamp falls out of Ox-Head's hand. | Boss Pong rarely says "not bad." The stamp falls out of Ox-Head's hand. | 同上 |
| #812 `story.ca81a56d34` | 紙紮大屋在槐林荒村落地。整條村一個人都沒有，但每間屋的灶頭都還是暖的，好像剛有人煮完飯，走開了。 | The Paper Mansion touches down in the ruined village of the pagoda tree grove. There's not a soul in the whole village, but every stove is still warm, as if someone had just finished cooking and stepped out. | The Paper Mansion touches down in the Pagoda Tree Ruins. There's not a soul in the whole village, but every stove is still warm, as if someone had just finished cooking and stepped out. | glossary G1：槐林荒村＝Pagoda Tree Ruins（batch1 地圖名），唔好另譯描述 |
| #836 `story.983a308250` | 少爺，白無常大人說過，村長上個月也是過勞……散掉了。 | Young Master, Lord White Impermanence said the Village Chief burned out from overwork last month too... and scattered. | Young Master, Lord White Impermanence said the last Village Chief also died of overwork last month... and scattered. | 原譯 "the Village Chief…too" 會讀成講緊阿福；原意係上一任村長 |
| #840 `story.32418a297f` | （用鉛筆劃了一筆）……追了這麼多年債，第一次有人不是替人還，是替人銷。 | (strikes a line through it with a pencil) ...All these years collecting debts, and this is the first time someone didn't pay one off for somebody. They wrote it off. | (strikes a line through it with a pencil) ...All these years collecting debts, and this is the first time anyone's written one off for somebody instead of paying it. | 原譯兩句拆開，讀落似翻譯腔，"pay one off for somebody" 指代唔清 |
| #860 `story.bd35649608` | 落魄村四周是槐林荒村，多年失收。據統計，本區每隻鬼平均每天吃到零點三個包子。 | Rockbottom Village is surrounded by the ruined villages of the pagoda tree grove, with failed harvests for years. Statistics show each ghost in the area eats an average of zero point three buns a day. | Rockbottom Village is surrounded by the Pagoda Tree Ruins, with failed harvests for years. Statistics show each ghost in the area eats an average of zero point three buns a day. | 同 #812 |
| #951 `story.ad5a4d7a26` | 陰間新聞台插播：落魄村一帶四個王已全部被擊倒，槐林荒村宣告解放。 | Breaking news from Underworld News: all four bosses around Rockbottom Village have been defeated, and the ruined villages of the pagoda tree grove are declared liberated. | Breaking news from Underworld News: all four bosses around Rockbottom Village have been defeated, and the Pagoda Tree Ruins are declared liberated. | 同 #812 |
| #996 `story.cf7ebb58e3` | 會動的竹蒸籠開工第一晚，就少了一個。 | On the first night the moving bamboo steamers are put to work, one goes missing. | On the first night the Wriggling Bamboo Steamers are put to work, one goes missing. | batch1 物品名：會動的竹蒸籠＝Wriggling Bamboo Steamer |
## 建議（未改，譯者／統籌酌情）
| key | 原文 | 現譯 | 建議 | 理由 |
|---|---|---|---|---|
| #319 `opf2_soup` | 那一組培養皿最後被老師封存了。 | …sealed off by the teacher. | …sealed off by the professor. | 大學生化實驗，teacher 似中學 |
| #487 `bm_pang.f` | 你是哪裡來的實習生？ | Which intern are you? | Where'd this intern come from? | 更貼「哪裡來的」嘅輕蔑語氣 |
| #933 `坑底打雷` | 不是。是肚子餓。 | No. That's a stomach. | No. That's somebody's stomach. | 讀得順啲，笑點唔變 |
| #1047 `刨椰寮` | 要不要記曠工？ | Shall I log it as absence? | Shall I log it as absenteeism? | absence 單用唔似 HR 用語 |
| #804 `村口` | 嚴格來說，是燒下來的。 | Technically, it was burned down. | Technically, it was burned down here. | burned down 有「燒燬」歧義；加 here 收窄。現譯亦可當雙關，唔算錯 |
| #285/#332 `落魄村牌坊` | 「落魄村」三個字掉了一個「魄」 | …the "ROCK" has fallen off. | 可補 "…leaving "BOTTOM VILLAGE."" | 讓唔熟招牌嘅玩家即刻見到殘字；如有 CG 牌坊圖則唔使 |
| #414 `bm_krasue.lore` | （本作不畫內臟，頸下畫成發光燈籠尾） | (In this game, no organs are drawn; …) | 視乎中文組：如當開發備註刪，英文跟刪 | 似美術指引多過玩家內容，但統籌未列入 DECISIONS 24，故未動 |
| #641/#672 等系統句 | — | 一句字串兩個 dear | 可刪其中一個 | style「每句最多一個」按句計已合格，只係密度偏高 |

## 要老闆拍板
無。譯者提嘅兩項已按 DECISIONS 處理：三更嬸／抬棺鬼由審稿定（見上）；靈／煞／凡顯示名屬程序組顯示層，唔使交老闆。

## 俾統籌／中文組（非英文問題）
- #417 中文底本「（STORY_BIBLE 人物卡）」都係內部備註，建議中文組同 DECISIONS 24 一齊刪。
- #414 Krasue「本作不畫內臟…」請中文組判斷是否屬開發備註。

## 核對（改後重跑 `python3 en/batch3/check_story_p2.py`）
```
來源條數： 1059
譯文條數： 1059
錯誤： 0
提示： 4
  [提] 括號數不同（已人手核對：圖鑑 lore 書名／年份括號） 4 ['story.1f203a9451', 'story.6b4481389c', 'story.e03fdd8957', 'story.1d1b4b5596']
```
0 漏 0 空、冇多出 key、佔位符（%s/%d、{rebuilt}、{少爺}、\n、[標籤]）逐條一致、CJK 殘留 0、DECISIONS 7 禁用詞 0。腳本 PAREN_OK 加咗 #408、#417 兩個 key（刪備註後括號數同中文唔同，屬預期）。key 次序同備份一致，diff 只改 18 行。
