# 《過勞鬼大作戰》英文第一批（名稱類）獨立審稿 review_b1 — 2026-12-01

- 審稿範圍：`en/batch1/names_ghost.json`（307 條）＋`en/batch1/names_item.json`（1642 條），**共 1949 條，逐條睇過**（對照 source 原文、粵語欄、refs；部分條目再查 `/home/claude/wt/int/godot/data/` 原始資料核實語境）。
- 對照：glossary.md v2、style.md v2、batch1/notes.md、review_r1/r2（pilot 已定嘅唔推翻）、REVIEW_BRIEF_b1 老闆已定事項。
- 本檔只提意見，冇改譯者檔案。必改條目另出 `review_b1_fix.json`（31 條，格式 {繁中原文: 建議譯文}）。

---

## 0. 總評

| 項目 | 結果 |
|---|---|
| 審過 | 1949 / 1949 條（條數、key 同 source 完全對得上；冇漏譯、冇空值、冇殘留中文字、冇彎引號） |
| 必改 | **31 條**（見 §1；已寫入 review_b1_fix.json） |
| 建議 | **46 條**（見 §2） |
| 討論 | **10 項**（見 §3，要老闆／統籌／程序組拍板） |
| 整體質素 | **8 / 10**。大部分名稱短、有畫面、有笑位，似母語遊戲文案（例：Burst at the Buffet、Meng Po Soup Lite (Full Version)、Replacement Headhunter、Did It Look Like This?、Am I Pretty?、Many Happy Returns）；老闆已定嘅 Kapre 雪茄、Mae Nak 青檸、sticky rice、考核官名、Netherworld/Underworld 分工全部照用。主要問題係：①英式拼寫殘留（Armour/Storey/Flavour/Centre/Tyre/Parlour/Moulting）違反 style「美式拼寫」；②幾條**意思譯反／譯錯**（七日未解、吊頸都要抖氣、布哥、義莊）；③**一條違反老闆已定**（餓鬼王 "Needle-Throat"）；④**文化敏感**（coolie、No Means No、Rest Room）；⑤英美用詞混用（line/queue、rubbish/trash、sidewalk/car park）未有統一政策。 |

最嚴重三個：
1. **細喉搶食 → "Needle-Throat Food Grab"**：老闆已定「餓鬼王唔用喉細如針」，譯文反而加咗 needle，直接違規（而且原文「細喉」本身都要統籌睇下，見 §3-6）。
2. **碼頭苦力鬼／等船的苦力 → "Coolie"**：英文世界 coolie 係對亞裔／印裔勞工嘅歷史性侮辱詞（加勒比、南非、美國都當 slur），犯老闆「不笑族群」紅線。
3. **意思譯反**：「七日未解」譯成 "Untied After Seven Days"（原文係「七日都未解開」，Pocong 正係因為裹屍布結冇解先出來）；「吊頸都要抖氣」譯成 "Still Sulking"（粵語俗語「吊頸都要抖下氣」＝做到死都要唞啖氣，唔係嬲）。

---

## 1. 必改（31 條，全部已入 review_b1_fix.json）

| # | 原文 | 現譯 | 建議譯文 | 理由 |
|---|---|---|---|---|
| 1 | 細喉搶食（eguiking 地盤技能） | Needle-Throat Food Grab | **Ravenous Food Grab** | 違反老闆已定「餓鬼王唔用喉細如針」；譯者仲加咗 needle |
| 2 | 碼頭苦力鬼 | Dock Coolie Ghost | **Dockhand Ghost** | coolie 係英文種族侮辱詞（見參考來源）；dockhand 意思一樣、中性 |
| 3 | 等船的苦力 | The Coolie Waiting for His Boat | **The Dockhand Waiting for His Boat** | 同上 |
| 4 | 唔批就唔批（nw_shenpi 天賦） | No Means No | **Denied Means Denied** | "No means no" 係反性侵運動口號，用喺官僚批文笑位會被讀成輕佻化性侵議題；改成公文腔，笑點仍在 |
| 5 | 車廠辦公室・休息室 | Depot Office · Rest Room | **Depot Office · Break Room** | 美式英文 rest room＝公廁，地圖名會被誤解 |
| 6 | 休息室前 | In Front of the Rest Room | **In Front of the Break Room** | 同上 |
| 7 | 七日未解（Pocong 天賦） | Untied After Seven Days | **Still Tied After Seven Days** | 譯反咗：原文係「七日都未解」；傳說 Pocong 係因為裹屍布結冇解先出嚟 |
| 8 | 吊頸都要抖氣（吊死鬼天賦） | Even Hanged, Still Sulking | **Even a Hanged Man Needs a Breather** | 錯譯：「抖氣」＝唞氣、休息，唔係嬲／扭計。原俗語「吊頸都要抖下氣」，用喺過勞主題啱晒 |
| 9 | 布哥（市集熟客，from 第 4 章 Pocong 章） | Brother Bou | **Shroud Bro** | 「布」係裹屍布（同章熟客「跳哥」＝殭屍，譯 Hopper Bro）；當咗人名音譯，梗冇咗，兩個熟客格式又唔一致 |
| 10 | 義莊二手板（攤位） | Funeral-Parlour Second-Hand Boards | **Coffin-Home Second-Hand Boards** | ①義莊唔係殯儀館（funeral parlor），係停柩等運返鄉嘅地方，香港英文正式叫 coffin home（如東華義莊 Tung Wah Coffin Home）；②Parlour 英式拼寫 |
| 11 | 野外區　義莊外林 | Wild Zone: Woods Outside the Funeral Parlour | **Wild Zone: Woods Outside the Coffin Home** | 同上；呢張圖係「南下古道」趕屍路線，義莊＝趕屍途中停屍點，用 coffin home 先對 |
| 12 | 口含泥沙（nw_guisihknai 副技能） | Mouthful of Mud | **Mouth Full of Silt** | 同一隻鬼嘅天賦「食到一口泥」都係 "Mouthful of Mud"，同鬼兩個欄位一字不差 |
| 13 | 保全手電筒 | Security Torch | **Security Flashlight** | 遊戲入面「火把」已經用 Torch（Torch and Powder Keg）；同一個字兩樣嘢；美式亦係 flashlight |
| 14 | 地府門神（牛頭天賦） | Gate Guardian of Hell | **Underworld Gatekeeper** | glossary：陰間／地府一律 Underworld（地府集團＝Underworld Group）；Hell 只留畀 Hell Money |
| 15 | 伯（tavern NAME.title） | Grand-Uncle | **Old Uncle** | Grand-uncle＝父母嘅叔伯（叔公），係親屬稱謂錯譯；「伯」喺大馬／港式係對年長男人嘅稱呼。另見 §3-3（此字仲用喺 1 字徽章） |
| 16 | 黃伯 | Grand-Uncle Wong | **Old Uncle Wong** | 同上 |
| 17 | 太（tavern NAME.title） | Madam | **Mrs.** | 「X太」＝X 太太（同檔「陳太」已譯 Mrs. Chan）；Madam 係 glossary 定咗畀小紙叫媽媽用（夫人），撞詞。注意 Mrs. 要放喺姓前面，見 §3-4 拼接問題 |
| 18 | 左車道 | Left Driveway | **Left Lane** | 同一停車場對面「右車道」譯 Right Lane，一對唔一致；driveway＝私家車路，唔係車道 |
| 19 | 財務鬼「挪用公款」 | Finance Ghost 'Reallocates Funds' | **Finance Ghost "Reallocates Funds"** | style §6：「」→ 直雙引號 " "；本批其他條（No Replying "OK"）都用雙引號 |
| 20 | 員工鬼「拿回公司報銷」 | Office Ghost 'Expenses It' | **Office Ghost "Expenses It"** | 同上 |
| 21 | 叫 Bryan 辦「女鬼選美」 | Have Bryan Hold a 'Miss Ghost' Pageant | **Have Bryan Hold a "Miss Ghost" Pageant** | 同上 |
| 22 | 一身紙甲一把紙關刀 | Paper Armour, Paper Guandao | **Paper Armor, Paper Guandao** | style §1 美式拼寫 |
| 23 | 紙紮盔甲 | Paper Armour | **Paper Armor** | 同上 |
| 24 | 加班戰甲（附免責聲明） | Overtime Armour (Disclaimer Attached) | **Overtime Armor (Disclaimer Attached)** | 同上 |
| 25 | 掉毛雞毛撢子 | Moulting Feather Duster | **Molting Feather Duster** | 同上 |
| 26 | 青瓜味 | Cucumber Flavour | **Cucumber Flavor** | 同上 |
| 27 | 中間柱 | Centre Pillar | **Center Pillar** | 同上 |
| 28 | 輪胎堆旁 | By the Tyre Stack | **By the Tire Stack** | 同上 |
| 29 | 紙紮雙層排屋 | Paper Double-Storey Terrace House | **Paper Double-Story Terrace House** | 同上（double-storey 係大馬地產用語，如老闆想保留大馬味，見 §3-2，一齊拍板） |
| 30 | 三層洋樓（一間） | Three-Storey Mansion (One Unit) | **Three-Story Mansion (One Unit)** | 同上 |
| 31 | 加建一層（nw_zzhouse 副技能） | One More Storey | **One More Story** | 同上；改完仲多咗個「再講一個故仔」雙關，紙紮屋鬼更好笑 |

---

## 2. 建議（46 條，可以更好但唔算錯）

| # | 原文 | 現譯 | 建議譯文 | 理由 |
|---|---|---|---|---|
| 1 | 小鬼當家（第 2 章名） | Imp in Charge | **Imp Alone** | 「小鬼當家」係《Home Alone》中文片名，原文係玩片名梗；英文用 Imp Alone 原梗完整保留 |
| 2 | 已讀不回（pg_ex 副技能） | Read, No Reply | **Left on Read** | 英文網民嘅固定講法，一睇就笑 |
| 3 | 夜變（Aswang 副技能） | Night Change | **Night Shift** | Aswang 夜晚先變身，Night Shift 又係打工用語，雙關啱晒主題 |
| 4 | 麒麟臂（等級解鎖） | Arm of a Qilin | **Qilin-Grade Biceps** | 「麒麟臂」係網絡用語＝練到粗壯嘅手臂；直譯英文玩家睇唔明係「手臂好大隻」 |
| 5 | 毛手毛腳（Genderuwo） | Hairy Hands | **Hairy and Handsy** | 成語有「動手動腳」意思，傳說 Genderuwo 正係好色；handsy 一字帶出雙關 |
| 6 | 坐心口（Phi Am 副技能） | Sitting on Your Chest | **Dead Weight** | 同鬼稱號已係 "Sits on Your Chest"，兩欄幾乎一樣 |
| 7 | 蛇仲咬住（蛇咬鬼天賦） | Snake Still Biting | **Won't Let Go** | 同鬼稱號 "Snake Still Biting Him"，太近 |
| 8 | 頭頂大包（椰子鬼天賦） | Bump on the Head | **Goose Egg** | 同鬼稱號 "Big Bump on the Head"；goose egg＝撞到起嘅腫包，口語 |
| 9 | 笑到停唔到（笑死鬼副技能） | Laughing Fit | **Giggle Fit** | 同鬼天賦 "Laughing Fit to Die"，太近 |
| 10 | 頭髮豎晒（嚇死鬼天賦） | Hair on End | **Hair-Raiser** | 同鬼稱號 "Hair Standing on End" |
| 11 | 夜半笑（Pontianak 天賦） | Midnight Laughter | **Giggles in the Dark** | 同鬼 ACE "Midnight Cackle" 太近 |
| 12 | 還魂（聶小倩天賦） | Soul Restored | **Back from Beyond** | 同鬼 ACE "Bones Home, Soul Restored" 重複 |
| 13 | 拖下水（水鬼 FODDER 技能） | Drag Under | **Pull Under** | 同軍團水鬼小兵「扯落水」撞譯 Drag Under；兩隻都係水鬼，最好分開 |
| 14 | 裂開的頭盔（唯一裝備） | Cracked Helmet | **Cracked Crash Helmet** | 同車禍鬼稱號 "Cracked Helmet" 撞；如係刻意連動就保留 |
| 15 | 拍拖七年，佢只係回「哦」 | Seven Years Together, and She Only Got "OK" | **Seven Years, and All He Ever Sent Was "k"** | "she only got" 主語唔清楚；英文最冷淡嘅回覆係 "k"（見 §3-7 一併定） |
| 16 | 人死為鬼（聻天賦） | Men Die and Become Ghosts | **People Die, Become Ghosts** | 中性；照「人死為鬼，鬼死為聻」對句節奏 |
| 17 | 等你嚟換（替死鬼天賦） | Waiting for Your Swap | **Waiting for My Replacement** | 原意係等你嚟做替身；現譯讀落似「等你換貨」 |
| 18 | 落咗車（的士鬼天賦） | Got Off the Cab | **Got Out of the Cab** | 的士用 get out of，巴士先用 get off |
| 19 | 馬不停蹄（馬面 ACE） | Horse Never Stops | **Nonstop Gallop** | 現譯似直譯 |
| 20 | 馬後踢（Tikbalang 副技能） | Horse Back Kick | **Hind-Leg Kick** | "Horse Back Kick" 會讀成 horseback kick（騎馬踢） |
| 21 | 海市（蜃天賦） | Sea Market | **Fata Morgana** | 「海市」係海市蜃樓嘅一半；Sea Market 會被當成真市場。Fata Morgana＝海上蜃景嘅正式英文 |
| 22 | 三點一線（鬼火天賦） | Three Lights in a Row | **Home, Work, Repeat**（或保留） | 「三點一線」亦係打工仔生活嘅成語，現譯只譯咗字面；可考慮雙關 |
| 23 | 湯匙敲頭（孟婆副技能） | Ladle Bonk | **Spoon Bonk** | 湯匙＝spoon；孟婆另有「祖傳湯勺」＝Ladle，分開更準 |
| 24 | 倒掛權（羈絆爭執） | Hanging Rights | **Upside-Down Rights** | hanging 會聯想到吊死鬼／絞刑；原文係倒掛 |
| 25 | 陰陽通商許可證 | Living-Dead Trade Permit | **Two-Worlds Trade Permit** | living-dead＝喪屍，意思歪 |
| 26 | 冥街夜市・暗巷 | Night Market Back Alley | **Ghost Street Night Market: Back Alley** | 漏咗「冥街」 |
| 27 | 分租收租（yue 劏房收租） | Subletting for Rent | **Subdivide and Collect** | 現譯重複（sublet 本身就係收租） |
| 28 | 準時下班限量手袋 | Clock-Off-on-Time Limited Handbag | **Leave-on-Time Limited Edition Handbag** | 連字號太長，讀唔順 |
| 29 | 三十年鍋氣鏟 | Thirty Years of Wok Hei Spatula | **30-Year Wok Hei Spatula** | 現譯讀成「三十年嘅鑊氣」＋鏟，結構怪 |
| 30 | 四爪鐵錨 | Four-Fluke Iron Anchor | **Four-Pronged Anchor** | fluke 太冷門；亦係技能名，要一睇就明 |
| 31 | 虎頭盾（技能） | Tiger Shield | **Tiger-Head Shield** | 同單位稱號 "Tiger-Head Paper Shield" 對齊 |
| 32 | 義莊二手板盾 | Second-Hand Coffin Board Shield | **Coffin-Home Second-Hand Shield** | 跟必改 #10 嘅義莊譯法；另外同 MATS「二手棺材板盾」(Second-Hand Coffin-Board Shield) 只差一個連字號，玩家會當同一件 |
| 33 | 茶餐廳後廚（yue 茶餐室後廚） | Cafe Back Kitchen | **Kopitiam Back Kitchen** | 同一組房「樓下茶餐室」已譯 Kopitiam Downstairs；notes 自己定咗茶室＝Kopitiam |
| 34 | 一樓架空層（yue 地下空地） | Ground-Floor Void Deck | **Open Ground Floor** | void deck 係新加坡 HDB 專用詞（見參考來源），同 notes「唔用新加坡專名」自相矛盾 |
| 35 | 組屋走廊 | Flats Corridor | **Flat Block Corridor** | "Flats Corridor" 讀落文法怪；組屋 short 欄（concat）另議 |
| 36 | 紙紮禾稈倉 | Paper Straw Store | **Paper Dept. Straw Store** | 現譯會讀成「賣紙飲管嘅店」；同上一級地名 Paper Dept. 對齊 |
| 37 | 熄了半條街燈 | Half the Street Lights Out | **Half the Streetlights Out** | 全批其他都寫 Streetlight 一個字 |
| 38 | 報攤旁 | By the News Stand | **By the Newsstand** | 標準寫法一個字 |
| 39 | 左邊巷 | Left Lane | **Left Alley** | 配合必改 #18 後，lane 留畀車道 |
| 40 | 前台秘書 | Front-Desk Secretary | **Receptionist** | 英文一個字就得 |
| 41 | 民宅可住（考核條件） | Cottages Livable | **Livable Cottages** | 現譯語序似機翻 |
| 42 | 驛站尋人啟事 | Missing Person Notice at the Post Station | **Post-Station Missing Poster** | 商品／攤位名太長（44 字元） |
| 43 | 整層加班叫外賣 | Whole Floor on Overtime Orders Takeaway | **Overtime Floor Orders In** | 現譯有歧義（on overtime orders 可讀成「加班訂單」） |
| 44 | 鐵板 Wong（夜市鐵板燒師傅，脾氣火爆） | Iron Plate Wong | **Hotplate Wong** | 資料寫明佢係鐵板燒師傅兼火爆；hotplate 職業＋脾氣一字兩用 |
| 45 | 大肚飯桶鬼 | Rice-Bucket Belly Ghost | **Potbellied Glutton Ghost** | 「飯桶」＝只識食嘅廢柴；rice-bucket 英文冇呢個意思 |
| 46 | 躺平系（陣營） | Lie-Flat Ghosts | **Lying-Flat Ghosts** | 英文媒體對「躺平」嘅通行譯法係 lying flat |

---

## 3. 討論（要老闆／統籌／程序組拍板）

### 3-1. dict_key／internal_cmp／concat_fragment 條目（程序組）
以下條目 source 有旗標，代表中文字串喺程式入面做字典 key 或者用嚟比較；**唔可以單純喺 JSON 換字**，否則會壞邏輯：
- dict_key＋internal_cmp：白無常、黑無常、黑白無常、保安
- dict_key：餓鬼、普通、電話、阿Ken、美美、陳總、夜班護士
- internal_cmp：天師
- concat_fragment：通宵（`1359` 行拼接）、組屋（SITES[4].n）、老店屋
  
譯文本身冇問題，但程序組要改成「key 唔變、顯示層查表」，拼接位要改整句模板（英文語序同中文唔同）。

### 3-2. 英美用詞政策（老闆拍板）
style §1 寫「美式拼寫、口語中性」，但本批大量用英式／大馬英文詞，而且**同一類嘢前後唔一致**：
- 混用：Cuts the **Line**／Slips into the **Queue**／Last in the **Queue**；**Rubbish** Bin／Taking Out the **Trash**；Right **Sidewalk**（美）但 **Car Park**、**Lift**、**Letterbox**（英）。
- 美國玩家睇唔明或會誤解：Car-**Bonnet** Popcorn（美＝hood；bonnet 似帽）、Last Trip to the **Loo**、**Set Square**（女主嘅三角尺）、Half-Empty Box of Melon Seeds and **Sweets**、Famous Ghost **Rota**、**Lost Property**、Rooftop **Plant Room**、**Takeaway**（×5）、**Trousers**（×4）、**Singlet**（×2）。
- 方案 A（照 style）：全部改美式（line, trash, sidewalk, parking lot, elevator, takeout, pants, tank top…）。
- 方案 B（我傾向）：**拼寫照美式（必改已處理），用詞保留大馬味但要美國人睇得明**——保留 kopitiam、five-foot way、aircon、lift、car park、flats 呢類「大馬特色」；改走會誤解嘅（bonnet→hood、loo→bathroom、set square→triangle ruler、sweets→candy、rota→schedule、lost property→lost item、plant room→machine room）；並**統一** line（唔用 queue）、trash（唔用 rubbish）。
- 另：Hawker **Centre**（大馬／新加坡專名寫法）同 Cold **Grey** Stone（pilot r2 已批 "blue-grey"）係拼寫例外候選，請一併定：建議 Hawker Center、gray 跟美式；如老闆要保留 Hawker Centre 做專名亦可。

### 3-3. 「伯」同時用喺 1 字徽章（程序組）
`伯` 除咗 tavern 稱謂，仲出現喺 `game/scare/sc_run.gd:14`、`native/rooms.gd:11` 嘅 `DOTCH`（guard → 伯），係地圖圓點上嘅**單字徽章**（同組有 K、晴、美、陳、娣、道、網）。英文唔可能用 "Old Uncle" 擺入圓點，要程序組另開一組英文徽章字（例如 G／Sec）。

### 3-4. tavern 稱謂拼接語序（程序組＋譯者）
NAME.title（叔、伯、姐、嬸、哥、仔、妹、太）係同 sur／one 拼名用。中文係「名＋稱謂」（輝叔、陳太），英文要「稱謂＋名」（Uncle Fai、Mrs. Chan）。請程序組確認英文版拼接順序；「仔 → Lad」「妹 → Little Sis」放喺名前讀落都怪（Lad Keung?），建議英文版改用 Ah＋名（Ah Keung）或者「名＋Boy／Girl」，請譯者配合拼接規則重出。

### 3-5. 原文同傳說衝突（統籌／文案組，非翻譯問題）
老闆定咗「一切按傳說」，以下係**中文原文本身**同通行傳說相反，英文照原文譯咗：
- 山魈天賦「唔怕爆竹」：傳說爆竹正係用嚟嚇山魈（《荊楚歲時記》：元日爆竹以辟山臊惡鬼）。
- 年獸天賦「唔怕紅」：傳說年獸怕紅色。
- 如係刻意（名鬼「克服弱點」嘅升級梗）可以保留，但最好喺圖鑑交代；否則改原文。
- 餓鬼王地盤技能「細喉搶食」：老闆已定唔用「喉細如針」，原文「細喉」都可能要改（英文必改 #1 已避開）。

### 3-6. 長臂凍檸茶／凍檸茶（Mae Nak 相關攤位）
「長臂凍檸茶」明顯扣 Mae Nak 伸長手執檸檬嘅傳說，而老闆已定 Mae Nak 係**青檸（lime）**。但凍檸茶本身係港式飲品（檸檬）。兩個選擇：①保留 Iced Lemon Tea（飲品名真實）；②改 Long-Arm Iced Lime Tea（扣傳說，大馬 teh o ais limau 亦係青檸）。我傾向②，因為呢個攤位明顯係 Mae Nak 梗。請老闆定，簡中／日文組要同步。

### 3-7. 「哦」嘅英文（譯者＋統籌）
pg_ex（前女友鬼）一套梗：稱號「佢只係回『哦』」、天賦「哦」、支線「不准回『哦』」，加入劇情仲有「你回咗佢『哦』」。現譯用 "OK"。英文網絡最冷淡、最傷人嘅回覆係 **"k"**（或 "Oh."），"OK" 偏中性。建議全套統一用 "k"：天賦 `k`、支線 `No Replying "k"`、稱號見建議 #15；之後對白批次要跟。

### 3-8. 冼小姐＝Ms. Seen（notes 待定）
Ms. Seen 避開 sin（罪）係啱嘅。不過 "Seen" 正係 Messenger／IG 嘅已讀標示，同 pg_ex「已讀不回」梗會撞埋一齊；如果冼小姐冇呢個設定，建議考慮 **Ms. Sinn**（照粵拼、無宗教義，雙 n 避開 sin）或俾佢英文名。請老闆定。

### 3-9. 保安阿伯
本批「保安阿伯」譯 **Security Uncle**，glossary C 表提案「保安伯」＝**Uncle Security**（提，未定）。兩者要統一；我傾向 Security Uncle（大馬英文就係咁叫）。請老闆定，定咗之後 glossary 跟改。

### 3-10. 長字串（程序組上機）
本批 135 條超過 30 字元，最長：Rockbottom Village Customer Feedback Box (This Week)（52）、Old Southern Road (Cold Grey Stone, Mountain Mist)（50）、Underworld Liquor & Entertainment Licensing Board（49）、Office of Underworld Demolition & Redevelopment（47）。地圖 look.name 括號內嘅描述（Humid Red Earth, Tropics 等）如果唔係玩家可見，可以唔理；如可見，請程序組量位，有需要再出短版。

---

## 4. 機械檢查結果（腳本，全部 1949 條）

| 檢查 | 結果 |
|---|---|
| 條數 | names_ghost 307／307、names_item 1642／1642；冇漏 key、冇多 key |
| 空值／照抄原文 | 0 |
| 殘留中日文字（含全形符號） | 0 |
| 非 ASCII 字元 | 只有 — ×2、· ×35（style 允許，fontTools 已確認字型有） |
| 彎引號、… | 0 |
| 單引號代替雙引號 | 3（必改 #19–21） |
| 前後空格／雙空格 | 0 |
| em dash 兩邊有空格 | 0 |
| 英式拼寫 | 14（Armour×3、Storey×3、Parlour×2、Flavour、Centre×2、Tyre、Moulting、Grey）→ 必改 11 條，Hawker Centre／Grey 入討論 3-2 |
| 英式／大馬用詞 | 53 處（rubbish、lift、car park、takeaway、trousers、queue、torch…）→ 討論 3-2；Torch 撞詞、Rest Room 已入必改 |
| 不同原文同一譯文 | 28 組；22 組係粵／中成對或不同房間嘅站位（正常）；有問題嘅：Mouthful of Mud（同鬼，必改 #12）、Drag Under、Cracked Helmet（建議 #13–14） |
| 同一隻鬼各欄位近似 | 按鬼 id 分組逐組睇：Phi Am、蛇咬鬼、椰子鬼、笑死鬼、嚇死鬼、Pontianak、聶小倩 有近似（建議 #6–12） |
| Title Case | 全部大寫開頭；細楷字只有 7th、23rd、iFon（正確） |
| 長度 > 30 字元 | 135 條（討論 3-10） |
| 旗標條目 | dict_key／internal_cmp／concat_fragment 共 15 條（討論 3-1） |
| glossary 核對 | Hell Money、Underworld、Jiangshi、Sticky Rice、Rockbottom、Ox-Head／Horse-Face、Meng Po、Pending Chan 等系列、Boss Pong／Boss Wong、dai pai dong、Kopitiam、Five-Foot Way 全部一致；唯一違規「Gate Guardian of Hell」（必改 #14） |
| 老闆已定 | Kapre 雪茄 ✔、Mae Nak 青檸 ✔（Reaching for a Lime）、sticky rice ✔、考核官名 ✔、餓鬼王喉細如針 ✘（必改 #1） |

---

## 5. 參考來源
- coolie 係侮辱詞：[A History Of Indentured Labor Gives 'Coolie' Its Sting — NPR Code Switch](https://www.npr.org/sections/codeswitch/2013/11/25/247166284/a-history-of-indentured-labor-gives-coolie-its-sting)；[Coolie — Wikipedia](https://en.wikipedia.org/wiki/Coolie)
- void deck 係新加坡 HDB 專用詞：[Void deck — Wikipedia](https://en.wikipedia.org/wiki/Void_deck)；[Void deck — Singapore Infopedia (NLB)](https://eresources.nlb.gov.sg/infopedia/articles/SIP_2015-01-27_191959.html)
- 山魈／山臊與爆竹：[Xiao (mythology) — Wikipedia](https://en.wikipedia.org/wiki/Xiao_(mythology))；《荊楚歲時記》正月一日條
- 義莊英文 coffin home：香港東華義莊官方英文名 Tung Wah Coffin Home
- 語境核實：`/home/claude/wt/int/godot/data/market_fun.json`（布哥 from:4、跳哥 from:2）、`data/tavern.json`（NAME.title、鐵板 Wong＝夜市鐵板燒師傅）、`meeting/ghost_intro/join_draft.json`（pg_ex 加入劇情）
