# 《過勞鬼大作戰》名鬼插曲＋加入片段　民俗核查 第一輪（factcheck_r1）

獨立核查員　2026-11-30　｜　核查對象：`plan.md`（一～八節）、`join_chapter.md`、`join_draft.json`，以及 `data/n30_data.json`、`data/core.json`、`data/nat/newghost*.json` 裡的鬼設定（lore／say）。
原檔沒有改動。

## 〇、核查範圍和方法

- 對象一共 122 隻：加入片段 119 隻，另加只在插曲出場的餓鬼王、Toyol、老殭。
  - 民俗鬼 94 隻：逐隻查名稱、特徵、家鄉話台詞、有沒有誤植。
  - 本作原創鬼 28 隻：只查有沒有冒充民俗。包括荒村乜乜鬼 6 隻、橫死路口 16 隻、前女友鬼、二房東，以及地府和夜冷村職員 4 隻。
- `join_draft.json` 和 `join_chapter.md` 已用腳本逐句比對：119 隻、141 個 scene 的台詞完全一致，所以下面只寫一次。
- 來源的優先次序：辭典（馬來西亞 DBP《Kamus Dewan》、愛爾蘭 Teanglann／focloir.ie）→ 原典（Skeat《Malay Magic》1900，archive.org 全文）→ 國家機構（新加坡 roots.gov.sg）→ 維基百科 → 新聞。網誌類來源只作旁證。
- 遊戲裡沒有 Penanggal／Pontianak，所以沒有 Penanggal 和 Penanggalan 的寫法問題。

---

## 一、要改（15 隻）

### 1. Kapre（`nw_kapre`）　要改
- **錯處**：
  - newghost.json 的 lore 寫「愛抽大煙」。中文的「大煙」是指鴉片，意思完全錯了。
  - 加入片段寫「食煙斗」。傳說最通行的是抽大雪茄，煙斗只是次要的說法。
- **正確說法**：Kapre 抽的是大雪茄（large cigars）；民間又說螢火蟲是牠雪茄的火星。
- **來源**：[Kapre（Wikipedia）](https://en.wikipedia.org/wiki/Kapre)
- **建議句**：
  - lore：「菲律賓民間 Kapre：住在大樹上、渾身黑毛的高大巨怪，手上長年一支大雪茄（本作不畫任何品牌）。」
  - 演出梗：「佢坐喺村口樹頂食緊支大雪茄，叫佢落嚟要等佢食完……」
  - 第 3 句　粵：（落嚟）……其實支雪茄我早就食完，我只係鍾意坐喺上面。　中：（下來）……其實那根雪茄我早就抽完了，我只是喜歡坐在上面。
  - 第 1 句他加祿語 Teka lang, uubusin ko lang 'to. 沒有問題，可以照用。

### 2. Dullahan（`nw_dullahan`）　要改（宗教用語）
- **錯處**：第 1 句「Dia duit!」照字面是「神與你同在」。這是帶宗教字眼的問候語，違反「不碰宗教用語」。
- **正確說法**：愛爾蘭語有不帶宗教意味的日常招呼「Haigh!」（hi，口語）。
- **來源**：
  - [focloir.ie：hi＝haigh（informal）／Dia duit](https://www.focloir.ie/en/dictionary/ei/hi)
  - [RTÉ Brainstorm：Dia dhuit 的宗教來源](https://www.rte.ie/brainstorm/2024/0822/1406358-irish-language-gaeilge-religious-roots-dia-dhuit-diabhail)
- **建議句**：
  - 第 1 句　粵：Haigh!〔愛爾蘭話：你好！〕　中：Haigh!〔愛爾蘭語：嗨！〕
  - 其餘照舊。lore（脊骨作鞭、Croker 1828）沒有問題。

### 3. Aswang（`n30_aswang`）　要改
- **錯處**：第 2 句寫「佢對手指變長咗」。手指變長不是 Aswang 的特徵，連遊戲自己 n30 的 lore 都寫「用細長的舌頭吸食」，前後矛盾。
- **正確說法**：Aswang 用吸管一樣的長舌（proboscis-like tongue）吸食；百科沒有提到手指變長。
- **來源**：[Aswang（Wikipedia）](https://en.wikipedia.org/wiki/Aswang)
- **建議句**：第 2 句　粵：太陽落山。佢條脷變長咗，長到好似支飲管。　中：太陽下山了。她的舌頭變長了，長得像一根吸管。

### 4. Mae Nak（`n30_maenak`）　要改
- **錯處**：加入片段和 n30 lore 都寫「檸檬」。
- **正確說法**：傳說原文是 มะนาว（lime，青檸）。Nak 搗辣椒醬時青檸跌落屋下，佢把手伸長去撿。
- **來源**：[Mae Nak Phra Khanong（Wikipedia）](https://en.wikipedia.org/wiki/Mae_Nak_Phra_Khanong)
- **建議句**：
  - 第 2 句　粵：佢隻手伸長咗十丈，由隔籬村拎咗粒青檸返嚟。　中：她的手伸長了十丈，從隔壁村拿了一顆青檸回來。
  - 第 3 句　粵：見面禮。屋企只係得青檸。　中：見面禮。家裡只有青檸。
  - n30 lore「檸檬」改為「青檸」。
  - 泰文 พี่มากขา 正確，是這個故事最有名的一句。

### 5. 垢嘗（`nw_akaname`）　要改
- **錯處**：第 1 句「トイレ、どこ？」（廁所在哪）。垢嘗舐的是浴室和浴桶的污垢，跟廁所無關，等於把特徵安錯了地方。
- **正確說法**：垢嘗夜裡潛入舊浴場、荒屋的浴室，舐食浴桶的垢；石燕《畫圖百鬼夜行》（1776）有繪。
- **來源**：[垢嘗（日本語版 Wikipedia）](https://ja.wikipedia.org/wiki/垢嘗)
- **建議句**：
  - 第 1 句　粵：お風呂、どこ？〔日文：沖涼房喺邊？〕　中：お風呂、どこ？〔日文：浴室在哪？〕
  - 第 3 句　粵：……我唔係嚟做清潔，我係肚餓。　中：……我不是來做清潔的，我是肚子餓。
  - 第 2 句「熱烈歡迎清潔專家」照用。

### 6. 無臉鬼（`n30_nopperabo`）　要改（翻譯）
- **錯處**：粵語 gloss 寫「こんばんは〔日文：晚安。〕」。こんばんは 是「晚上好」；「晚安」是道別用的 おやすみ。枕返那句已經用了おやすみ＝早唞，兩句會撞。中文對照表的「晚上好」是對的，只是粵語欄錯了。
- **建議句**：粵：こんばんは。〔日文：晚上好。〕（中文照舊）

### 7. 河童（`n30_kappa`）　要改（日語自然度）
- **錯處**：「こぼさないで……」是叫別人「請不要灑」。河童是對自己講，日本人不會這樣講。
- **建議句**：粵：こぼれる……こぼれる……〔日文：就瀉喇……就瀉喇……〕　中：こぼれる……こぼれる……〔日文：要灑了……要灑了……〕
- 頭頂碟子的水不能灑、愛吃青瓜，都正確。

### 8. 窮奇（`nw_qiongqi`）　要改（古語）
- **錯處**：第 2 句「誰是對的？」是現代普通話。窮奇出自《山海經》《神異經》，照方案的規矩應該講古語；而且普通話也不是牠的「家鄉話」。
- **正確說法**：《神異經·西北荒經》：窮奇「聞人鬭，輒食直者」。用「直」字正好呼應原典。
- **建議句**：第 2 句　粵：孰為直者？〔邊個講得啱？〕　中：孰為直者？〔誰說得對？〕

### 9. 塗壁（`nw_nurikabe`）　要改
- **錯處**：
  - 小紙說「古書話要敲佢牆腳」，lore 也寫「用棍子敲牆腳」。原始記載是用棍子「掃」牆腳（棒で下を払う），而且敲上面沒有用。
  - 這個記載出自柳田國男 1938 年的〈妖怪名彙〉，後來收入《妖怪談義》，是近代民俗書，不是「古書」。
- **來源**：[Nurikabe（Wikipedia）](https://en.wikipedia.org/wiki/Nurikabe)。原文：「If one takes a stick and sweeps at the bottom, it goes away, but striking its top does nothing.」地點是筑前遠賀郡海邊。
- **建議句**：
  - 第 2 句　粵：少爺，民俗書話要用棍掃佢牆腳。（攞枝棍掃兩下）　中：少爺，民俗書上說要用棍子掃它的牆腳。（拿棍子掃兩下）
  - 女主版把「少爺」換成「大小姐」。
  - lore：「用棍子掃一掃牆腳，牆就會消失（打上面就冇用）」。

### 10. 鎌鼬（`nw_kamaitachi`）　要改（地區誤植）
- **錯處**：lore 寫「日本甲信越等地傳說：三隻一組」。「三個一組：推倒、割、敷藥」的記載是岐阜縣飛驒（丹生川流域）的；甲信越是另一個俗信。
- **來源**：[鎌鼬（日本語版 Wikipedia）](https://ja.wikipedia.org/wiki/鎌鼬)。原文：「その悪神は3人連れで、最初の神が人を倒し、次の神が刃物で切り、三番目の神が薬をつけていく」（飛驒）。
- **建議句**：lore 改為「日本岐阜縣飛驒一帶傳說：旋風中的鎌鼬三個一組，一個推倒人、一個割開皮肉、一個敷藥，所以傷口很深卻不痛也不流血。」
  - 原文是「悪神」，lore 裡不要寫「神」，以符合不碰宗教用語。
  - 加入片段的台詞せーの！沒有問題。

### 11. 餓者髑髏（`n30_gashadokuro`）　要改（時代）
- **錯處**：lore 寫「日本妖怪，由許多無人安葬的骸骨聚成」，讀者會以為是古傳說。這隻其實是 1966 年才首次見於刊物的現代妖怪；歌川國芳那張大骷髏浮世繪和牠沒有直接關係。
- **來源**：[Gashadokuro（Wikipedia）](https://en.wikipedia.org/wiki/Gashadokuro)。1966 年齋藤守弘在《別冊少女Friend》首見；「originated in the later half of the 20th century」。
- **建議句**：lore 改為「日本昭和年代（1960 年代）才流傳開的妖怪「がしゃどくろ」：由許多無人安葬的骸骨聚成的巨大骷髏。並非古籍記載。」
  - 加入片段的台詞「腹が減った……」可以照用。

### 12. Hantu Bonceng（`nw_bonceng`）　要改（冒充傳統民俗）
- **錯處**：lore 寫「馬來西亞民間傳說」。這個名字其實是 2011 年馬來西亞喜劇鬼片《Hantu Bonceng》令它流行起來的；百科和學術資料都沒有收錄為傳統民俗鬼。
- **正確說法**：
  - bonceng／membonceng 是「坐電單車、腳踏車後座搭順風車」（《Kamus Dewan》）。
  - 電影 2011 年 8 月 31 日上映，導演 Ahmad Idham，是喜劇恐怖片。
- **來源**：
  - [PRPM《Kamus Dewan》：bonceng](https://prpm.dbp.gov.my/Cari1?keyword=bonceng)
  - [Sinema.sg 2011：Hantu Bonceng](https://www.sinema.sg/2011/09/26/hantu-bonceng-to-ride-on/)
- **建議句**：
  - lore：「馬來語 bonceng 即坐電單車後座搭順風車。2011 年馬來西亞喜劇鬼片《Hantu Bonceng》令「夜晚電單車後座多咗一位」呢個講法街知巷聞；本作據此演繹。」
  - 台詞 Tumpang, bang.／Tumpang, dik. 正確自然，照用。

### 13. Hantu Galah 竹篙鬼（`n30_hantugalah`／plan 第二節）　要改（一處定義）＋部分存疑
- **錯處（要改）**：plan 第二節的民俗出處和笑點自查都寫「galah 就是晾衫竹」。《Kamus Dewan》的定義是「摘果、撐船用的長竿」，沒有晾衫這個意思。
  - 甘榜晾紗籠的畫面可以保留，那是本作的演繹；但不可以把它當作字義寫出來。
- **核心特徵正確**：又高又瘦、出沒在樹林和竹林、扳斷樹枝就會消失、一般是男性（Wikipedia：Ghosts in Malay culture）。系統第 18 句的「溫馨小知識」正確。
- **存疑**：以下幾點只見於 theghostinmymachine.com，而該文本身引用的是 Reddit、YouTube 和馬來語網誌：
  - 腿毛多；
  - 抬頭頸會卡住；
  - 越走近越高；
  - 從兩腿中間走過會出事；
  - 傳說是用來教小朋友不要爬樹。

  「頸卡住」作為笑位可以保留，但 plan 第 108 行「已核對」應改為「網上流傳說法」。系統台詞不要把它當作民俗知識講出來（現稿沒有這樣講，OK）。另外，Wikipedia 的 Hantu Tinggi 條目也有「斷頸」的說法，可以作旁證，但那是另一隻鬼，不能混用。
- **來源**：
  - [Ghosts in Malay culture（Wikipedia）](https://en.wikipedia.org/wiki/Malay_ghost_myths)
  - [PRPM：galah](https://prpm.dbp.gov.my/Cari1?keyword=galah)
  - [Hantu Tinggi（Wikipedia）](https://en.wikipedia.org/wiki/Hantu_Tinggi)
- **建議句**：
  - 笑點自查改為「galah 就是摘果、撐船用的長竿」。
  - 如果想補一句系統小知識　粵：叮！溫馨小知識：馬來話 galah，即係摘果、撐艇用嘅長竹竿呢～　中：叮！溫馨小知識：馬來語 galah，就是摘果子、撐船用的長竹竿呢～
- **馬來語台詞**：全部準確自然，照用。包括 Aduh! Siapa tetak kaki aku ni?!、Ini bukan buluh! Ini kaki aku!、Sorry, saya faham sikit-sikit je、Maaf, encik. Saya ingatkan ini buluh.、Tumpang lalu, ya.
- 中文名「竹篙鬼」：粵、客民間另有一隻同名的本土「竹篙鬼」。作 Hantu Galah 的意譯可以接受，但兩者不是同一隻鬼，lore 不要混寫。

### 14. Toyol（plan 第四節 12）　要改（出處誤引）
- **錯處**：出處寫「主人雖然發財，家人卻要付出代價（Wikipedia：Malay ghost myths）」。該條目和 Toyol 條目都沒有「家人付出代價」這一點，屬誤引。
- **正確說法**：Toyol 是用黑巫術從死去嬰孩召來的小鬼，替主人偷錢財，據說只偷一半。
- **來源**：
  - [Toyol（Wikipedia）](https://en.wikipedia.org/wiki/Toyol)
  - [Ghosts in Malay culture](https://en.wikipedia.org/wiki/Malay_ghost_myths)
- **建議句**：出處改為「馬來傳說中由死去嬰孩召來的小鬼，主人養來偷人錢財。」
  - 台詞「Eh, duit apa ni? Tak laku langsung!」正確自然（tak laku＝錢用唔到）。

### 15. Jenglot（`n30_jenglot`）　要改（小）
- **錯處**：
  - n30 lore 寫「印尼和馬來世界傳說」。來源寫的是印尼傳說，多見於爪哇和蘇門答臘；馬來西亞只是展覽地。
  - 加入片段寫「我得十二公分」。來源寫的是「最長約 12 公分」。
- **來源**：[Jenglot（Wikipedia）](https://en.wikipedia.org/wiki/Jenglot)。原文「up to 12 centimetres」「Java and Sumatra」。
- **建議句**：
  - lore：「印尼傳說（多見於爪哇、蘇門答臘）中長髮長指甲、最長約十二公分的小人形乾屍，據說要用血供養。」
  - 第 3 句　粵：特效做咁大做咩？我最多得十二公分！　中：特效做那麼大幹嘛？我最多只有十二公分！
  - 印尼語 Aku di sini!、Jangan pegang rambutku! 正確。

---

## 二、存疑（9 隻）

| 鬼 | 疑點 | 建議 |
|---|---|---|
| **Hantu Jerangkung**（`n30_jerangkung`） | 英文百科沒有專條。plan 引用的 The Sun 2026 文章是生活版趣味文，本身沒有任何出處，編者按也註明「不作事實」，不能當來源。 | 見第四節的保守寫法。台詞 Aku dah sampai!、Eh, tangan aku jatuh lagi…… 正確自然。拼法用 **Jerangkung**（DBP 標準寫法，1957 年電影在新加坡國家檔案也是這個寫法）；jerangkong 是常見異寫。 |
| **推磨鬼**（`pg_tuimo`） | 《幽明錄·新死鬼》原文是主人說「**佛**憐我家貧，令鬼推磨」。core.json 的 lore 寫成「老天爺幫手」，看起來像引原文，其實是改寫。 | 去宗教化可以保留，但 lore 末尾加「（本作改寫）」，以免變成誤引。文言第一句可以照用。 |
| **餓鬼王**（plan 11） | 出處寫「民間中元節『餓鬼』傳說：喉細如針」。「喉細如針」來自佛經的餓鬼說法，中元也是宗教節日。 | 出處改為「民間『餓鬼』說法：肚大喉細，食極都吞唔落。」不提中元，不提佛經。 |
| **夜叉**（`n30_yecha`） | 名稱本身源自佛教梵語 yakṣa。 | 這是最通行的叫法，plan 已註明只取民間青面獠牙的形象，可以接受。請老闆知悉並決定。 |
| **般若**（`n30_hannya`） | 能劇鬼女面具的名稱，字面就是佛教詞「般若」。 | 同上，是通行名稱。如果要避開，可改稱「般若面鬼女」，但仍帶這兩個字。請老闆決定。 |
| **狐妖**（`nw_huli`） | 第 1 句「汝這笑臉，是假的。」文言和白話夾雜，不自然。 | 粵：汝之笑，偽也。〔你個笑容，係假嘅。〕　中：汝之笑，偽也。〔你的笑容是假的。〕 |
| **聶小倩**（`nw_niexiaoqian`） | 原文是請寧采臣「囊妾朽骨，歸葬安宅」，即收骨遷葬，不是「送我歸鄉」。她也沒有火化，用「骨灰盅」不對。 | 第 1 句　粵：妾身朽骨，可有人肯歸葬安宅？〔我啲骨頭……有冇人肯幫我搵個安樂地方葬？〕　中：〔我的骨頭……有沒有人願意替我找個安穩的地方安葬？〕。第 2 句「紙紮骨灰盅」改「紙紮金塔」（粵俗執骨後裝骨的瓦罌）　中：紙紮骨罈。 |
| **Vetala**（`n30_vetala`） | n30 的 trait 寫「答錯就唔放你走」，和原典相反：國王一答，屍鬼就飛回樹上。加入片段「答啱就跌落嚟加入」是反轉笑位，可以接受。印度通行叫法是 Betaal（《Vikram aur Betaal》）。 | trait 建議改為「你一答啱，佢就飛返上樹，搬佢返村要搬好多轉。」名稱沿用 Wikipedia 的 Vetala 可以，審查表上可註明 Betaal。印地語 एक पहेली सुनो। 正確。 |
| **牛鬼**（`nw_ushioni`） | 演出梗寫「六隻腳」。來源只說牛頭蜘蛛身，沒有提腳的數目；蜘蛛是八隻腳。 | 改成「佢成堆蜘蛛腳行入村」，避免寫數字。 |

---

## 三、正確（民俗 70 隻＋原創 28 隻）

### 馬來／印尼
- **Pelesit**：蟋蟀（偶爾是蚱蜢）模樣，養在瓶裡，是 Polong 的寵物，叫聲會召來 Polong，全部對得上（[Pelesit](https://en.wikipedia.org/wiki/Pelesit)）。Krik! 是馬來語蟋蟀擬聲，可以用。
- **Polong**：用血養在長頸瓶裡，用手指的血餵（Skeat《Malay Magic》p.329：「fed with blood pricked from the finger」，[archive.org](https://archive.org/stream/malaymagicbeingi00skeauoft/malaymagicbeingi00skeauoft_djvu.txt)）。注意 Wikipedia 的 Malay ghost myths 寫「頸血」，和 Skeat 不同，維持寫手指。Jangan goncang!／Jangan pecahkan botol aku! 正確。
- **Orang Bunian**：一般人看不見、通常友善、住森林深處（[Orang bunian](https://en.wikipedia.org/wiki/Orang_bunian)）。台詞正確。
- **Hantu Raya**：名字意思是「大鬼」、力大、化成主人模樣替主人做工、不能離家太遠，全部有據（[Hantu Raya](https://en.wikipedia.org/wiki/Hantu_Raya)、Malay ghost myths）。「傳給下一代」可以引 Skeat「familiars…handed down in certain families as heirlooms」。Saya dah sedia.／Tuan, nak suruh buat apa? 正確。
- **Genderuwo**：爪哇的多毛巨大鬼，愛捉弄人、亂擲東西、帶人行錯路（[Mythlok](https://mythlok.com/genderuwo/)、[Jakarta Post 2018](https://www.thejakartapost.com/life/2018/11/01/four-less-popular-yet-still-scary-indonesian-ghosts.html)）。爪哇語 Sapa sing ndhelikake gedhangku?、Iki sandalku! 是正確的低階口語（ngoko）。
- **Bajang**：多作 musang（果子狸）形，養在竹筒（tabong）裡，完全吻合 Skeat p.321–322。Luasnya! 正確。
- **Harimau Jadian**：人虎，Skeat 也有記（rimau jadi-jadian）。Dah pukul lima. Aku balik dulu. 地道。
- **Banaspati**：爪哇的火鬼，用雙手倒立行，腳朝天（[detik.com](https://www.detik.com/jabar/berita/d-6269262/apa-itu-banaspati-ini-kisah-asal-usulnya)）。Awas, panas! 在爪哇語和印尼語都通用，gloss 可以寫「爪哇／印尼話」。

### 泰國
- **Phi Am**：泰國民間說法是「鬼坐在胸口」，令人不能動也不能講話（[PPTV](https://www.pptvhd36.com/health/how-to/4888)、[Live Science](https://www.livescience.com/56422-sleep-paralysis-different-cultures.html)）。ขอนั่งแป๊บนึงนะ 地道。
- **Phi Krahang**：男鬼，腋下夾兩個簸箕（กระด้ง）當翼，胯下騎舂米杵當舵尾（[Krahang](https://en.wikipedia.org/wiki/Krahang)、[แนวหน้า](https://www.naewna.com/n/?p=89542)）。บินได้นะ 正確。
- **Nang Tani**：住在野生香蕉樹（กล้วยตานี）、穿綠色泰服、月夜現身、樹下有人供奉（[Nang Tani](https://en.wikipedia.org/wiki/Nang_Tani)）。原典說她施食給僧人，本作改成招呼鬼吃飯，避開了宗教，處理得好。หิวไหม 正確。

### 菲律賓
- **Tikbalang**：馬頭、四肢長、令旅人兜圈返回原處（[Tikbalang](https://en.wikipedia.org/wiki/Tikbalang)），和演出梗完全吻合。Sundan mo ako! 正確。
- **Manananggal**：上半身分離、生蝙蝠翼、在下半身撒鹽或蒜（[Manananggal](https://en.wikipedia.org/wiki/Manananggal)）。Teka, naiwan ko ang kalahati ko! 正確。
- **Nuno sa Punso**：住蟻丘，經過要講 Tabi tabi po（[Nuno sa punso](https://en.wikipedia.org/wiki/Nuno_sa_punso)）。正確。

### 南亞、歐洲、韓國
- **Churel**：難產死的女人化成、雙腳反轉（[Churel](https://en.wikipedia.org/wiki/Churel)）。印度也常寫 Chudail，Churel 是百科條目名，可以用。मैं आ गई! 正確（陰性）。
- **Banshee**：愛爾蘭語叫 bean sí，哭嚎預告家人死亡（[Banshee](https://en.wikipedia.org/wiki/Banshee)）。「Och」是正規愛爾蘭語感嘆詞，解作「唉」（[Teanglann](https://www.teanglann.ie/en/fgb/och)），gloss「愛爾蘭話：唉」正確。
- **Poltergeist**：Ich war's nicht! 正確。字源 poltern＋Geist 正確。
- **木乃伊**：已註明取自舊怪獸片的形象，不冒充民俗。正確。
- **Dokkaebi**：「금 나와라, 뚝딱!」是韓國民間故事的經典句（[韓國學中央研究院 金방망이 은방망이 도깨비](https://dh.aks.ac.kr/Edu/wiki/index.php/금방망이_은방망이_도깨비)）。正確。

### 日本
- 唐傘妖：一眼、一腳、長舌（[Kasa-obake](https://en.wikipedia.org/wiki/Kasa-obake)）。
- 提燈妖、轆轤首、雪女、雨女、骨女、Teke Teke、枕返（おやすみ＝早唞，正確）、雲外鏡、貓又：台詞自然，設定有據。
- 百々目鬼：石燕《今昔畫圖續百鬼》說牠是手長、常偷錢的女子，「鳥目」是銅錢的別稱（[ja.wikipedia](https://ja.wikipedia.org/wiki/百々目鬼)），吻合。
- 裂口女：1979 年流行，わたし、きれい？正確。
- 人面犬：1989–90 年流行，ほっといてくれ 正確。
- 貓又：《徒然草》第 89 段引文正確。

### 中國古籍和民間
- 窮鬼：韓愈〈送窮文〉、正月送窮。
- 吊死鬼、無頭鬼、鬼新娘。
- 倀鬼：為虎作倀、《太平廣記》虎部。
- 白骨精：《西遊記》三變三打。
- 山魈：《荊楚歲時記》「爆竹以辟山臊惡鬼」。
- 旱魃：《詩經·大雅·雲漢》「赫赫炎炎，云我無所」確是原句。
- 老殭：趕屍、陰鑼開路。
- 鬼火：《博物志》燐。
- 白毛殭屍、不化骨、鬼打牆。
- 趕屍匠：「陰人上路，陽人迴避」。
- 畫皮：《聊齋》執彩筆畫人皮。
- 蛇精：馮夢龍《警世通言》。
- 天狗：《山海經·西山經》「其音如榴榴」。
- 替死鬼：《閱微草堂筆記》溺鬼求代。
- 被賣鬼：宋定伯賣羊「得錢千五百」。
- 聻：《聊齋·章阿端》原句正確。
- 畢方：「其鳴自叫」正確。
- 年獸：已註明是近代版本。
- 蜃：《史記·天官書》。
- 魍魎：《國語》、《周禮》鄭注。
- 紙紮馬、紙紮手機、紙紮跑車、紙紮大屋（喪葬紙紮習俗）。
- 落頭民：《搜神記》卷十二，朱桓婢。
- 鬼揞眼、鬼食泥、拍膊頭鬼（三盞燈）、搭的士鬼（香港都市傳說）。
- 魔神仔：台語「來，食雞腿！」Lâi, tsia̍h ke-thuí 是正確的台羅拼音。注意 gloss 欄放的是拼音，給英、日、韓介面用時要另寫意思。
- 牛頭、馬面。
- 陰司審批官：已寫明只當公務員，不當神。
- 討債鬼：已寫明是本作改編。

### 本作原創 28 隻：全部正確，沒有冒充民俗
- 膽小、冒失、煙、酒、賭、孤寒六隻：lore 都寫明「俗語→本作把它變成真的鬼」。
- 橫死路口 16 隻：都標了「本作原創」。
- 前女友鬼、二房東：標明出自 KS 脫口秀。
- 陰司快遞員、投胎辦事處職員、夜冷村保安、夜冷村推銷員：標明出自 STORY_BIBLE。
- 也沒有取笑族群或口音。「大象踩扁鬼」的笑點在遊客自拍，不在泰國人身上。

---

## 四、Hantu Jerangkung 保守寫法（建議取代 n30 lore 和 plan 第 17 隻的出處）

**可查證的事實**：
1. 馬來語 jerangkung 源自爪哇語，意思是人的骨架。《Kamus Dewan》第四版直接收了詞組「hantu jerangkung＝hantu orang mati」（死人的鬼）（[PRPM](https://prpm.dbp.gov.my/Cari1?keyword=jerangkung)）。
2. 1957 年 Malay Film Productions 出品電影《Hantu Jerangkung》（Skeletal ghost），是最早期的馬來恐怖片之一（[roots.gov.sg，新加坡國家文物局](https://roots.gov.sg/Collection-Landing/listing/1047397)）。
3. 「骨頭咯咯作響、浮在屋外、撒鹽驅趕」這些細節只見於 The Sun 2026 年那篇沒有出處的趣味文，不要寫成民俗事實。

**建議 lore（中）**：
「馬來語 jerangkung 指人的骨架；馬來語辭典《Kamus Dewan》收有『hantu jerangkung』一詞，解作『死人的鬼』。民間把它想像成一副會走動的骷髏；1957 年的馬來電影《Hantu Jerangkung》令這個名字廣為人知。散骨、裝骨等情節是本作演繹。」

**建議系統小知識（粵／中）**：
- 粵：叮！溫馨小知識：馬來話 jerangkung 即係骨架，hantu jerangkung 就係「死人嘅鬼」呢～
- 中：叮！溫馨小知識：馬來語 jerangkung 就是骨架，hantu jerangkung 就是「死人的鬼」呢～

plan 第七節要刪掉 The Sun 那條來源，改用上面兩個來源。

---

## 五、宗教相關用語總表（給老闆決定，不計入錯誤）

以下都是最通行的名稱，但字源帶宗教色彩：

- 夜叉、般若、餓鬼：佛教。
- 牛頭馬面：源自佛教地獄。
- 付喪神：唐傘妖、提燈妖、雲外鏡 lore 用了這個詞，有「神」字。
- 魔神仔：名稱有「神」字。

只有 Dullahan 的「Dia duit」是在對白裡直接出現神名，所以列為「要改」。如果要徹底避開，付喪神可以改寫成「舊器物用久化成的妖怪」。

---

## 六、彙總數字

| 分類 | 隻數 |
|---|---|
| 核查總數 | **122**（加入片段 119＋只在插曲出場的 3 隻） |
| 民俗鬼 | 94 |
| 　正確 | 70 |
| 　要改 | **15**（Kapre、Dullahan、Aswang、Mae Nak、垢嘗、無臉鬼、河童、窮奇、塗壁、鎌鼬、餓者髑髏、Hantu Bonceng、Hantu Galah、Toyol、Jenglot） |
| 　存疑 | **9**（Hantu Jerangkung、推磨鬼、餓鬼王、夜叉、般若、狐妖、聶小倩、Vetala、牛鬼） |
| 本作原創鬼（只查有沒有冒充民俗） | 28，全部正確 |
| 家鄉話台詞抽查 | 加入片段 49 句外語台詞＋插曲方案的外語句：要改 4 句（Dia duit、こぼさないで、トイレ、どこ、こんばんは 的粵語 gloss），古漢語要改或存疑 2 句（窮奇、狐妖），其餘準確自然 |
| 其中嚴重錯誤 | 3 處：Kapre「大煙」＝鴉片；Dullahan「Dia duit」帶宗教字眼；Hantu Bonceng 把電影當成傳統民俗 |
| json 和 md 一致性 | 119 隻、141 個 scene，0 差異 |
