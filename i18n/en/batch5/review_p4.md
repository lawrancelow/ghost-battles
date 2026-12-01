# 英文第五批 part 4 獨立審稿（data_p4.json，1010 條）— 2026-12-02

## 總評
- 逐條審 1010 條（scare_ops 128、scare_squad 153、skills2 71、soul 43、station 29、street 158、supply 13、tower_data 339、wild2 13、yinbing 57、zones 6）。
- **必改 14 條**（已直接改入 data_p4.json，同步寫返 work_p4/tr/*.tsv，再跑 build.py）；**建議 9 條**（未改）；**要老闆拍板 0 項**。
- 整體質素高：數值／秒數／百分比逐個對過冇錯（兩成＝20%、六成＝60%、一成半＝15% 等全部正確），佔位符、【】、emoji 一致；手機訊息、陳伯／芳姐樓層故事寫得克制，有母語感。問題集中喺幾句意思偏差、一個美國俚語地雷（knocked up）同少量 D7 美式用詞。
- 備份：`data_p4_before_review.json`；工作檔舊版 `work_p4/tr_before_review/`。

## 必改（已改）
| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 292 | skills2.ACE.niutou.d | 每 16 秒一頂：身邊敵人 0.8 倍傷害＋嚇彈起，再嘲諷 3 秒。 | …+ get knocked up in fright, then taunted for 3s. | …take 0.8x damage and leap in fright, then are taunted for 3s. | **knocked up 美式俚語＝搞大肚**；而且「嚇彈起」全庫已定 leap in fright（batch3 CONSOLIDATE、batch5 p1 十幾處） |
| 479 | street.PEOPLE[2].big[0] | 跑快點好了！ | Good thing I run fast! | Better run faster! | 錯譯：原意「（我）快啲跑啦」，唔係「好彩我跑得快」；接住 big[1]「破了個人紀錄」先通 |
| 504 | street.PEOPLE[8].big[1] | 報告……報告管理處！ | Re... report to the management office! | Re... reporting this to the management office! | 舊譯讀成命令人「去管理處報到」；原意係保安自己要報告管理處 |
| 154 | scare_squad.SIG.n30_danxiao[4] | （那隻鬼自己先尖叫：「啊——！有人啊！」） | …"Aaah—! There's a person!" | …"Aaah—! A human!" | 笑點：反轉人見鬼嘅「有鬼啊！」；同本 part 嘅 "A ghost!" 句式對稱，There's a person 冇咗反轉感 |
| 475 | street.PEOPLE[1].big[1] | 死鬼，嚇死人啊！ | You little devil, you scared me half to death! | Damn ghost, you scared me half to death! | 笑點：阿姨罵「死鬼」係口頭禪，但對方真係鬼；little devil 冇咗雙關 |
| 75 | scare_ops.OPS.ken.msgs[5].say | （偷偷笑了出來）真的……真的可以？ | (Lets out a secret laugh) | (Snickers under his breath) | 舊譯唔自然（secret laugh 似機翻） |
| 659 | tower_data.HH.gamer.idle[1] | 隊友又送頭…… | My teammate keeps feeding again... | My teammate's feeding again... | keeps…again 重複，唔自然 |
| 668 | tower_data.HH.helper.idle[2] | 洗埋呢籃先瞓 | Wash this basket, then bed | Just this last load, then bed | 「洗籃」英文唔通（洗嘅係衫唔係籃）；load＝一轉衫 |
| 854 | tower_data.SCREAM[48] | 沒得商量，我先走了！ | No discussion, I'm leaving first! | No debate—I'm out of here! | 翻譯腔（No discussion／leaving first） |
| 899 | tower_data.SCREAM[92] | 我不敢再多看一眼了！ | I can't look even one more time! | I can't bear to look again! | 唔自然 |
| 986 | yinbing.CELLS.yb_zhong_shi.w | 白蠟木槍 | White Wax Wood Spear | Waxwood Spear | 白蠟杆英文通行叫 waxwood（武術器械 waxwood spear／staff）；White Wax Wood 係逐字直譯 |
| 998 | yinbing.CLASSES[3].d | …一隊陰兵或遊魂兵回 5% 血… | …or wandering soul troops… | …or Wandering Soul troops… | glossary I1：Wandering Soul 作兵種／鬼種一律大寫（batch2 Wandering Souls、batch5 p3「遊魂兵」＝Wandering Soul soldier） |
| 693 | tower_data.LEVELS.flat.story[4] | …大家都以為是垃圾槽。 | garbage chute | trash chute | D7／glossary B7 統一 trash；同本 part「垃圾房」Trash Room 一致 |
| 716 | tower_data.LEVELS.shop.story[3] | 收樓那年芳姐生病住院… | went into hospital | went into the hospital | D7 美式：英式先省 the |

## 建議（未改，可選）
| # | key | 原文 | 現譯 | 建議 | 理由 |
|---|---|---|---|---|---|
| 630 | tower_data.BLOCKMSG.chain | 隔籬戶未亂，呢度仲未入得 | The unit next door isn't in chaos yet. Can't get in here yet | …Can't get in here until it is | 兩個 yet 重複 |
| 669 | tower_data.HH.insomnia.idle[0] | 我在這裡住了四十年，什麼沒見過 | Lived here forty years. What haven't I seen | 句尾加 "?" | 反問句英文冇問號會讀成病句 |
| 927 | tower_data.ULT.tianhua.d | 頭髮沿走廊爬去隔籬屋，纏實成層人！ | …and ties up the whole floor! | …and ties up everyone on the floor! | 「成層人」係人，唔係層樓 |
| 432 | street.DEV.slow.desc | 走慢兩成多 | move 20%-plus slower | move just over 20% slower | 20%-plus 略生硬；數值無誤 |
| 713 | tower_data.LEVELS.shop.story[0] | 地下室：倉庫裡有一台舊縫紉機 | In the storeroom… | In the stockroom… | 譯者已把貨倉 Stockroom／雜物房 Storeroom 分開，故事句「倉庫」用 storeroom 會同四樓雜物房混淆 |
| 353 | soul.WISH.laojiang[1]/[2] | 我瞓開實木 | I'm used to solid wood. | I'm used to sleeping on solid wood. | 補「瞓」更清楚 |
| 715 | tower_data.LEVELS.shop.story[2] | 這間屋子就是她的一輩子 | this flat | this place | 店屋唔係組屋單位，flat 稍偏 |
| 836 | tower_data.SCREAM[30] | 我要返鄉下！ | I'm going back to my hometown! | I'm going back to my kampung! | 可加大馬味（kampung 已係 glossary 用詞），現譯冇錯 |
| 383 | soul.WISH.n30_yesi[1] | 切小塊一點，我怕。 | Cut it into small pieces. | Cut it into smaller pieces. | 「小塊一點」係比較級 |

## 已核對、無問題（重點）
- DECISIONS：陳總＝Boss Chan（D10）；收到＝Copy that（「好的老闆，收到」兩處一致，D22/D30）；年輕人／後生仔＝Young one（I2）；冷氣＝aircon、lift、car park、Hawker／kopitiam 等（D7）；Bro 冇出現（D32）；D33 陰兵 look／gear_slot、zones look.name 已照譯（交程序組確認唔顯示）；樓層名照字面（BLD 一樓＝1st Floor、LEVELS 地下＝Ground Floor），交程序組按語言生成。
- 名詞跟已定譯：壽包 Longevity Buns、茶水間 Pantry、老店屋茶餐室＝Old Shophouse Kopitiam、天花姐 Sister Ceiling、鬼打牆 Ghost Wall、腳軟 weak in the knees、斬殺 execute、刀盾手 Sword-and-Shield、紅紙符／門神／拿督公、智力／力量／武力＝Intelligence／Strength／Might（同 batch3 介面一致）、阿Ken／小晴／美美、ApaKhabar、X Branch Village、時辰換算小時（丑時 1-3 AM）。
- yue_only 三條按書面意思譯，正確。
- 譯者筆記第 1–4 項（陰兵規格、zones look、戰鬥狀態名、怕意 Dread）：已由 D33 處理或屬程序組對齊，唔使交老闆。戰鬥狀態 root／silence／flee in fear／taunt／shield 本 part 內部一致；「嚇彈起」已按全庫改 leap in fright。

## 核對（改後重跑 check_p4.py）
- 條數 1010＝輸入 1010，key 集合一致，0 漏 0 空。
- 佔位符 {n}／{who}／{room}／{trick}／{s} 逐條一致；【】、emoji、括號平衡；CJK 殘留 0；非 ASCII 只有 — · ~ 【】同原文 emoji；D7 禁用詞 0。
- 數字逐條比對（阿拉伯數字＋中文數字換算）：全部一致。
- 改動條數：14（同必改表相同）。
