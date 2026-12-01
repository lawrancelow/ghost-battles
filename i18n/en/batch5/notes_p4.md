# 英文第五批 part 4 譯者筆記（data_p4.json，1010 條）

範圍：scare_ops（嚇陳總公司員工：阿Ken、小晴、美美、保安阿伯、陳總）128、scare_squad（嚇人小隊招式＋直播／八卦台詞）153、skills2（ACE／PERK／SUB 技能說明）71、soul（綁魂願望）43、station（都市傳說 skit、地圖說明）29、street（街道塔防：裝置、路人、探險隊／KOL、地盤 lore）158、supply 13、tower_data（嚇樓：樓層、住戶、尖叫、道具、鎮宅）339、wild2 13、yinbing（陰兵兵種）57、zones 6。
工作檔：`work_p4/tr/c01–c06.tsv`（行號＝in_4.json 序號）、`work_p4/build.py` 合併、`check_p4.py` 核對、`work_p4/g.py` 查已有譯名。

## 核對結果
- 條數 1010＝輸入 1010，0 漏、0 空，key 集合一致。
- 佔位符 {n}／{who}／{room}／{trick}／{s} 逐條一致；【】數一致；括號平衡；CJK 殘留 0；非 ASCII 只有 — · ~ 【】同原文本身嘅 emoji（😂😨😭🙄，逐條同原文一致）。
- DECISIONS 7 禁用詞／英式拼寫 0。
- 同一英文對應唔同中文：只剩粵／國語版同一句（soul WISH [1]/[2]、路人 re/big 雙版本），屬同一句兩個語言版本，意思一樣所以英文相同；其餘撞句已改開（布包跳 Bundle Hop／裹屍跳 Shroud Hop；貨倉 Stockroom／雜物房 Storeroom；攝影機 Camera／攝影 Videographer）。
- 核對腳本做過反向測試（刪佔位符、加中文、加 é、刪 emoji），全部捉到。

## 新定譯名（建議補 glossary）
| 中文 | 英文 | 備註 |
|---|---|---|
| 阿Ken／小晴／美美／阿福哥 | Ah Ken／Siu Ching／Mei Mei／Brother Fook | 跟 batch1／2 |
| 保安阿伯（被叫「阿伯」） | Security Uncle（直呼 Uncle） | |
| 定身／封口／驚逃／嘲諷 | root(ed)／silence(d)／flee in fear／taunt | 戰鬥狀態，程序組如介面已有狀態名請對齊 |
| 能量／大招／護盾／斬殺 | energy／ultimate／shield／execute | |
| 受傷 +X%（易傷） | take +X% damage | |
| 免疫控制 | immune to crowd control | |
| X 倍傷害／每 N 秒 | X.Xx damage／Every Ns | UI 短寫 |
| 怕意（嚇樓資源） | **Dread** | 刻意同嚇氣 Fear 分開 |
| 讀條 | channel(ing) | |
| 鎮宅 | house guardian（未破＝still up） | 拿督公 Datuk Kong shrine、門神 Door gods、紅紙符 red paper talisman |
| 陰門 | the Yin Gate | |
| 丑時／寅時 | 1-3 AM／3-5 AM | glossary：時辰換算成小時 |
| 智力／力量／武力（攤位看屬性） | Intelligence／Strength／Might | 介面如已有屬性名請跟介面 |
| 熟手／老手／師傅／老字號（里程碑） | Skilled／Veteran／Master／Time-Honored | 「傳說老字號」已係 Legendary Institution，呢度單字用 Time-Honored |
| 集團分村 | Group Branch Village | 跟 X Branch Village 格式 |
| 陳伯（組屋樓層故事） | Old Uncle Chan | 跟「伯＝Old Uncle」 |
| 芳姐（店屋裁縫） | Sister Fong | 粵拼 |
| 劏房 | subdivided flat | 跟已有譯法 |
| 遊魂兵 | wandering soul troops | |
| 陰兵兵種 | Sword-and-Shield／Polearm／（弓）／（醫） | 跟已有 雜兵・刀盾手＝Grunt · Sword-and-Shield |
| 孤魂（偷糧） | lost souls | 跟已有 Lost Souls |
| 小鬼／鬼仔 | Imp | 鬼仔捉迷藏＝Imp Hide-and-Seek |
| 都市傳說 hashtag | #UrbanLegendBusted、#Haunted{s}、#Haunted{s}IsFake、#{s}Paranormal、#SomethingIn{s} | 佔位符照留 |
| 探險／KOL 帳號 | @RuinsNightWalker、@AhBenAdventureDiary、@HKMYExplorers、@NightProbeTrio、@KittyNightOutLive、@AhFungGhostHuntLive、@ParanormalGirlMandy、@MidnightMicRicky | 帳號要 ASCII、無空格 |

## 換梗／處理
- 推磨鬼願望「有米先有磨推，有錢都要有米」（米＝錢＋米雙關，「有錢能使鬼推磨」）：No rice, no grinding. Money's nice, but I still need rice.（rice／nice 押韻代替雙關）。
- 「三十六計走為上策」：Of all thirty-six strategies, running is the best!（直譯帶出典故）。
- 「我不要命了……不對，我要命啊！」：I don't care if I die... No wait, I DO care!
- 雪女「凍咖啡」：Iced Coffee（凍＝結冰／冰咖啡雙關，英文 iced 兩邊都通）。
- 閃電「熄燈慳電」（孤寒鬼）：Lights Out, Save Power。
- 老殭 skit：全條用 this official（「我不是跳，我是走」都改第三人稱），跟 style §9。
- 樓層：美式（地下＝Ground Floor／1st，二樓＝2nd Floor）。zh「一樓：管理處說」對應粵語「地下」，譯 Ground floor。
- °C 字型冇：寫 4 degrees／16 degrees；× 寫 x（x47、x6、Busted x{n}）。
- 「（笑）」譯 (lol)。

## yue_only（zh 欄係粵語，按書面意思譯）
- 孟婆地盤字幕「飲啖湯，乜都唔記得」→ One sip of soup, and you forget everything
- 水煲「我冇煲水㗎喎」→ I never put the kettle on
- 麻雀「邊個郁咗我啲牌？！」→ Who touched my tiles?!

## 內部鍵／碎片
- 本 part 冇 internal_cmp／dict_key／concat_fragment flag。
- wild2 `named.leave.凡/煞/王/靈` 嘅 key 係中文階級名，只譯值（Pantry break／On annual leave／Overseas study trip／Half a day in lieu）。

## 要統籌／老闆睇
1. **yinbing `look`／`gear_slot`（約 30 條）似美術規格，唔似玩家內容**：例「現版：鉚釘鐵盔紅纓…」「（現版陰兵本身就是拿矛的）」「背著木藥箱（沒有紅十字、沒有任何符號）」「綁腿布（煙尾上方）」。程序碼 rts_view.gd 只用 look 做立繪 key，未見顯示文字。已照譯（Current version: …），如確認唔顯示建議唔抽；如會顯示，屬 D24／D30 團隊備註，應刪「現版」「沒有紅十字」等句。
2. zones `look.name`（橫死路口（組屋區、鈉燈、舊報紙）等）亦似美術氣氛描述，已照譯，同上請確認係咪玩家可見。
3. 戰鬥狀態名（root／silence／flee in fear／ultimate）同其他 part 要統一；如程序組介面已有狀態字串，以介面為準。
4. 怕意＝Dread、攤位屬性 Intelligence／Strength／Might：其他 part 如有同一系統詞，請統籌對齊。

## 最難三句
1. 推磨鬼「有米先有磨推，有錢都要有米」（雙關）。
2. scare_ops 小晴手機（P1 告警、八卦群、珍奶店、媽媽訊息）要做到好似真手機訊息、又要保留驚嚇節奏：「您的第 4 杯已送達。送貨員說：放在您後面了。」→ Your cup #4 has been delivered. The rider says: left it behind you.
3. 組屋陳伯／店屋芳姐兩段樓層故事（逐層揭示孤獨死），英文要克制：This building was never really haunted—an old uncle had been waiting a long time for someone to remember him.
