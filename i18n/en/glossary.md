# 《過勞鬼大作戰》英文術語表 (EN Glossary) v7 — 2026-12-02（第六批介面跨 part 統一後；v6 第五批統一；v5 第四批統一；v4 第三批統一；v3 跨批同步；v2 2026-11-30）

> 狀態：**定** = 英文組定譯；**提** = 提案，人名／遊戲名等要老闆拍板；**待** = 未見上下文，等程序組抽字後補。
> 改動任何「定」條目都要同步通知審稿和其他語種組。

## A. 遊戲名、世界觀

| 中文 | 英文 | 狀態 | 理由 |
|---|---|---|---|
| 過勞鬼大作戰 | **Ghost Battles**（工作名，跟 repo／網址一致）；副題提案 *Overworked & Undead* | 提 | 商店名要老闆定；副題點出「過勞」核心 |
| 陰間 | **the Underworld** | 定 | 最通行；Diyu 留給圖鑑介紹 |
| 陽間 | **the living world**；形容詞 "up there" | 定 | 口語自然，跟 "down here" 成對 |
| 地府集團 | **Underworld Group** | 定 | 「集團」＝企業 Group，保留企業諷刺 |
| 人力資源部 | **HR Department** | 定 | |
| 陰司 KPI 系統 | **Netherworld KPI System**（台詞用【】括住） | 定 | Netherworld 避免和 Underworld Group 重複；KPI 照用（英文職場常用） |
| 系統（說話者） | **SYSTEM** | 定 | 全大寫，像機器 |
| 親（系統稱呼） | **dear** + "~" | 定 | 淘寶客服腔的英文對應：過度親切的客服語氣，見 style §2 |
| 地府郵政 | **Underworld Post** | 定 | 類比 Royal Mail / US Postal Service |
| 逾期待領 | **OVERDUE — UNCLAIMED** | 定 | 郵局真實印章字眼 |
| 戶籍 | **the Registry** | 定 | |
| 落魄村 | **Rockbottom Village** | 定 | 「落魄」＝跌到谷底；一字帶出 "hit rock bottom" |
| 荒村 | **the ruined village** | 定 | 一般描述，不當專名 |
| 鬼宅 | **the haunted house** | 定 | 「辦公室兼宿舍」的笑話靠這個平凡詞 |
| 村長 | **Village Chief** | 定 | 頂欄用 "Chief" |
| 少爺 / 大小姐（小紙稱呼） | **Young Master / Miss** | 定 | 古典女傭稱呼；"Young Miss" 太翻譯腔 |
| 夫人（小紙稱呼媽媽） | **Madam** | 定 | |
| 大排檔 | **dai pai dong** | 定 | 香港英文正式用詞（政府牌照名也用），藉此介紹文化 |

## B. 資源、系統、UI

| 中文 | 英文 | 短版 (UI) | 狀態 | 理由 |
|---|---|---|---|---|
| 冥幣 | **Hell Money**（不加 s） | Hell $ | 定 | 英文世界真實叫法，紙錢上印 "Hell Bank Note"，本身就好笑 |
| 好評 | **good reviews** | Reviews（介面共用 key＝**Reviews**，唔加 ★） | 定（v7） | 打工＋評分文化，跟「五星好評」一致。**亂葬崗依賴鎖（D36）**：介面「好評」＝Reviews 唔准改，改咗要重跑 batch6/work_p4/gycheck.py |
| 五星好評 | **five-star rating** | — | 定 | |
| 陰兵 | **ghost troops** | Troops | 定 | |
| 戰力 | **Power** | Power | 定 | 手遊通用 |
| 經驗 / 升級 | **EXP / level up** | Lv | 定 | |
| 化寶爐 | **Joss Furnace**（村內建築）／joss furnace（泛指） | Furnace | 定（v5 改） | 英文稱燒紙錢為 joss paper；code 也叫 joss。作村內建築專名大寫（同 batch2 解鎖句、第四批統一）；泛指概念（向外國鬼解釋、銀行手續費）先細楷 |
| 陽間包裹 | **parcels from the living** | Parcels | 定 | |
| 紙紮 | **paper effigy**（物件）／**paper offerings**（店／行業） | — | 定 | 學術及新聞通行講法 |
| 衣箱 | **Wardrobe** | Wardrobe | 定 | |
| 全部資源 | **All Items**（頂欄按鈕 main.gd:500 兩行「All⏎Items」） | All⏎Items | 定（v7） | 頁標題、教學句（「點頂欄 "All Items"」）、第三批名片句全部跟按鈕。勿用：單字 "All"（filter chip「全部」＝All 係另一個掣） |
| 收貨部 | **buying counter** | — | 定 | |
| 派遣 | **Dispatch** | Dispatch | 定 | |
| 任務 / 主線 | **Quest / Main quest** | Quest | 定 | |
| 考核 | **inspection**（考核官＝**Inspector**） | — | 定 | 比 assessment 短，有「上級巡查」壓迫感 |
| 雜物 | **junk** | — | 定 | |
| 木頭 / 米糧 / 棺材板 | **wood / rice / coffin boards** | Wood / Rice / Boards | 定 | |
| 糯米 | **sticky rice** | Rice（放不下時） | 定（老闆 11-30） | 讓 Granny Sticky 的名字有根據 |
| 市集 | **the market** | Market | 定 | |

## C. 主要角色

| 中文 | 英文 | 狀態 | 理由 |
|---|---|---|---|
| 阿福 | **Ah Fook** | 定 | 粵拼（福＝Fook，香港常見），保留香港／大馬華人背景 |
| 小紙 | **Paige** | 提 | 紙紮女傭；Paige 讀音同 page（紙頁），又是真實英文女名，可愛又有梗。備選：Pip |
| 輝哥 | **Brother Fai**（說話者標籤）；被叫時可用 "Fai" | 定 | 輝＝Fai（粵拼）；「哥」譯 Brother 保留江湖味 |
| 紙紮輝 | **Paper Fai** | 定 | 跟「人稱紙紮輝」完全對應 |
| 輝記紙紮 | **Fai Kee Paper Offerings** | 定 | 香港「X 記」英文慣寫 Kee（如 Yung Kee 鏞記） |
| 阿詩 | **Ah Sze** | 定 | 粵拼 |
| 媽 | **Mom** | 定 | 美式 |
| 牛頭 | **Ox-Head** | 定 | 牛頭馬面的通行英文 Ox-Head and Horse-Face |
| 馬面 | **Horse-Face** | 定 | 同上 |
| 黑白無常 / 黑無常 / 白無常 | **the Black and White Impermanence / Black Impermanence / White Impermanence** | 定 | 學界及遊戲通行譯法（Heibai Wuchang） |
| 孟婆 | **Meng Po** | 定 | 通行音譯；台詞可加 "Lady Meng" |
| 餓鬼 / 餓鬼王 | **Hungry Ghost / Hungry Ghost King** | 定 | 佛教「餓鬼」標準英文，盂蘭節＝Hungry Ghost Festival |
| 老殭 | **Old Jiangshi** | 定 | jiangshi 已是英文借詞 |
| Bryan | Bryan | 定 | 原文已是英文 |
| 龐總 / 黃總 / 陳總 | **Boss Pong / Boss Wong / Boss Chan** | 定（老闆 12-01 #10：黃總≠陳總） | 「總」＝老總。注意英式／大馬英文 pong＝臭味，低風險，知會老闆 |
| 保安伯 | **Security Uncle** | 定 | 統籌 12-02 |
| 冼小姐 | **Ms. Sinn** | 定 | 統籌 12-02：照粵拼、雙 n 避開 Miss Sin（罪）同 Seen（已讀）歧義 |
| 遊魂阿強 | **Ah Keung the Wanderer** | 提 | |
| 三更嬸 | **Auntie Midnight** | 定 | D27；陰間酒館老闆娘（三更＝半夜）。天花姐＝Sister Ceiling（見 G2） |

## D. 考核官（老闆 11-30 已定）
格式：**綽號在前、姓在後**（跟 Paper Fai 同一格式）。r1 指出「中文姓＋英文雙關名」（如 Chan Pending）會被讀成英文世界的辱華假名玩笑（"Sum Ting Wong" 類），所以改格式：雙關放在綽號，笑的是他的官僚作風，不是他的姓。另外 Ho 後面不可接搞笑詞（ho 是英文俚語髒字），一律加職銜。

| 中文 | 說話者標籤 | 對白中被叫 | 部門 | 原梗 → 新梗 |
|---|---|---|---|---|
| 陳不辦 | **Pending Chan** | Pending Chan／正式場合 Director Chan | Office of Underworld Demolition & Redevelopment | 「不辦」→ 文件永遠 pending |
| 何大睡 | **Director Ho** | "the Big Sleep" | Bamboo Grove Management Office | 「大睡」直譯 the Big Sleep，英文又是「死亡」委婉語（Chandler 小說名），陰間雙重笑點 |
| 錢不漏 | **Watertight Chin** | Watertight Chin | Controller of Water & Finance | 「錢不漏」＝滴水不漏，扣職銜「水務」；誇手段，避開「華人孤寒」刻板印象 |
| 甄好賣 | **Bestseller Yan** | Bestseller Yan | Market Management Office | 「真好賣」→ bestseller |
| 糯婆 | **Granny Sticky** | Granny Sticky | Underworld Agriculture Bureau | 糯米＝sticky rice（見 B 表） |
| Dato' 冥 | **Dato' Ming** | Dato' Ming | Underworld Liquor & Entertainment Licensing Board | Dato' 大馬勳銜，諷刺官銜不涉族群 |
| 龐總 | **Boss Pong** | Boss Pong | Underworld Group Chief Inspection | 見 C 表附註 |

## E. 名鬼名稱
原則：**外國民俗鬼用原名（該國通行拼法），中國鬼有通行英文就用英文，沒有就用「描述性英文名」**；死法鬼（自拍跌死鬼等）是遊戲原創，用好笑的描述名。

### E1. 東南亞（保留原名）
| 中文 / 遊戲原名 | 英文 | 來源 / 備註 |
|---|---|---|
| Pontianak | **Pontianak** | 馬來／印尼最通行 |
| Penanggal | **Penanggal** | 英文 Wikipedia 主條目寫 Penanggalan，Penanggal 是大馬通行簡寫，兩者都有人用；遊戲已用 Penanggal，保留 |
| Pocong | **Pocong** | 印尼／馬來通行 |
| Toyol | **Toyol** | 大馬拼法（印尼叫 Tuyul），遊戲背景偏大馬，保留 |
| Hantu Galah | **Hantu Galah** | 英文 Wikipedia 收在 "Hantu Tinggi" 條目下，Hantu Galah（竹竿鬼）是同類通稱，跟竹篙鬼劇情吻合，保留 |
| Hantu Jerangkung | **Hantu Jerangkung** | 骷髏鬼 |
| Hantu Raya | **Hantu Raya** | |
| Pelesit / Polong / Jenglot | 同原名 | |
| Orang Bunian | **Orang Bunian** | |
| Genderuwo | **Genderuwo** | 爪哇 |
| Phi Am | **Phi Am** | 泰國壓床鬼（ผีอำ），英文通行寫 Phi Am |
| Mae Nak | **Mae Nak** | 泰國最有名女鬼（Mae Nak Phra Khanong） |
| Tikbalang / Aswang | 同原名 | 菲律賓 |
| Churel / Vetala | 同原名 | 南亞 |
| Banshee | **Banshee** | 愛爾蘭 |

### E2. 日本（Hepburn 羅馬字，英文圈已熟悉）
> **字型規定**：遊戲字型沒有 ō é á í 和彎引號（r1 用 fontTools 查過）。英文字串一律用 **ASCII**：長音不寫符號（Chochin-obake、Nopperabo），引號用直引號 " '。如日後程序組加 Latin fallback 字體再議。
| 中文 | 英文 |
|---|---|
| 唐傘妖 | **Kasa-obake** |
| 提燈妖 | **Chochin-obake** |
| 河童 | **Kappa** |
| 無臉鬼 | **Nopperabo** |
| 轆轤首 | **Rokurokubi** |
| 裂口女 | **Kuchisake-onna** |
| 雪女 | **Yuki-onna** |
| 般若 | **Hannya** |
| 餓者髑髏 | **Gashadokuro** |

### E3. 中國傳統
| 中文 | 英文 | 備註 |
|---|---|---|
| 窮鬼 | **Broke Ghost** | |
| 膽小鬼 | **Scaredy Ghost** | 英文 scaredy-cat |
| 冒失鬼 | **Klutz Ghost** | |
| 煙鬼 | **Chain-Smoker Ghost** | |
| 酒鬼 | **Drunk Ghost** | |
| 賭鬼 | **Gambler Ghost** | |
| 孤寒鬼 | **Cheapskate Ghost** | 孤寒＝粵語吝嗇 |
| 討債鬼 | **Debt-Collector Ghost** | |
| 吊死鬼 | **Hanged Ghost** | 傳統鬼種，照實譯，不加玩笑 |
| 無頭鬼 | **Headless Ghost** | |
| 倀鬼 | **Tiger's Thrall** | 成語「為虎作倀」：被老虎吃掉後替虎引路的鬼 |
| 鬼新娘 | **Ghost Bride** | 通行 |
| 白骨精 | **White Bone Demon** | 《西遊記》通行英文 |
| 山魈 | **Shanxiao** | 通行音譯 |
| 夜叉 | **Yaksha** | 梵文通行 |
| 旱魃 | **Hanba, the Drought Demon** | 短版 Hanba |

### E4. 原創死法鬼
| 中文 | 英文 |
|---|---|
| 自拍跌死鬼 | **Selfie-Fall Ghost** |
| 笑死鬼 | **Died-Laughing Ghost** |
| 噎死鬼 | **Choked-on-Dinner Ghost** |
| 食物中毒鬼 | **Food-Poisoning Ghost** |
| 打機猝死鬼 | **Rage-Quit Ghost**（打機打到猝死；rage-quit 是遊戲圈用語） |
| 嚇死鬼 | **Scared-to-Death Ghost** |
| 車禍鬼 | **Car-Crash Ghost** |
| 椰子砸死鬼 | **Coconut-Bonk Ghost** |
| 榴槤砸死鬼 | **Durian-Bonk Ghost** |
| 中暑鬼 | **Heatstroke Ghost** |
| 撐死鬼 | **All-You-Can-Eat Ghost** |
| 蛇咬鬼 | **Snakebite Ghost** |
| 電死鬼 | **Short-Circuit Ghost** |
| 凍死鬼 | **Frostbite Ghost** |
| 雷劈鬼 | **Lightning-Rod Ghost** |
| 大象踩扁鬼 | **Elephant-Flattened Ghost** |

## 參考來源
- [Penanggalan — Wikipedia](https://en.wikipedia.org/wiki/Penanggalan)
- [Ghosts in Malay culture — Wikipedia](https://en.wikipedia.org/wiki/Ghosts_in_Malay_culture)
- [Hantu Tinggi — Wikipedia](https://en.wikipedia.org/wiki/Hantu_Tinggi)
- [Hantu Galah: The Pole Ghost — The Ghost in My Machine](https://theghostinmymachine.com/2025/07/14/encyclopaedia-of-the-impossible-hantu-galah-the-pole-ghost/)
- [Ghosts in Thai culture — Wikipedia](https://en.wikipedia.org/wiki/Thai_ghost)
- [What is a Phi Am? — Pahuyuth glossary](https://pahuyuth.com/en/glossary/phi-am/)

## 老闆定案 11-30
見 /home/claude/LINES.md「命名定案」：简中「吓人训练班」；英文考核官綽號在前；英文名 Ghost Battles: Overworked & Undead；sticky rice；日文考核官名照提案、陳＝チン、桃まん。原「待老闆拍板」各項以此為準。

## F. 老闆定案 12-01／12-02（DECISIONS_20261201.md，所有批次照守）

| # | 中文 | 英文 | 備註 |
|---|---|---|---|
| 1 | 棟篤笑 | **stand-up**（stand-up show / stand-up comedy） | |
| 5 | 長臂凍檸茶／凍青檸茶（m_ningmengcha） | **Long-Arm Iced Lime Tea**／**Iced Lime Tea** | Mae Nak 傳說＝青檸；凡係 Mae Nak 長臂梗同商品 m_ningmengcha（包括救生圈配方、水鬼地圖事件）一律 **lime**（統籌 12-02）。普通凍檸茶（非長臂梗）＝**Iced Lemon Tea / iced lemon tea** |
| 6 | 細喉搶食（餓鬼王地盤技能） | **Thin-Throat Food Grab** | 保留原名照譯；**唔准**用 needle（老闆：唔用「喉細如針」） |
| 7 | 英文用詞政策（方案 B） | 拼寫一律美式（armor、flavor、center、tire、story、molting、gray…） | 保留大馬特色詞：**kopitiam、five-foot way、aircon、lift、car park、flats**；改走美國人會誤解嘅：bonnet→**hood**、loo→**bathroom**、set square→**triangle ruler**、sweets→**candy**、rota→**schedule**、lost property→**lost item**、plant room→**machine room**；統一 **line**（唔用 queue）、**trash**（唔用 rubbish／bin）；**Hawker Center**；外賣一律 **takeout**（唔用 takeaway）；手推車＝**cart**（唔用 trolley） |
| 10 | 黃總 / 陳總 | **Boss Wong / Boss Chan** | 兩個人：黃總＝大老闆（第 6 章打高爾夫一桿入洞心臟病發死，落陰間做頭目）；陳總＝陽間被嚇嘅老闆、黃總下屬 |
| 11 | 紙紮大屋 | **Paper Mansion** | 移動村主建築；介面、教學跟用（main.gd、mv_bridge.gd）。鬼節紙紮大屋＝Ghost Festival Paper Mansion。紙紮屋鬼天賦「大屋」＝Big House（技能名，唔使跟） |
| 12 | 紙紮外賣 | **Paper Takeout** | 物品名；引用寫 "a Paper Takeout box" |
| 13 | 冥街夜市 | **Ghost Street Night Market** | 「冥街夜市・暗巷」＝Ghost Street Night Market: Back Alley；單講「夜市」＝Night Market |
| — | 商店名 | **Ghost Battles: Overworked & Undead** | 老闆 11-30 |

（12-02 #14–17 係日文／韓文定案，英文唔涉及；英文對應梗見下表「企業家→企業象」。）

## G. 第一、二批新定譯名（定）

### G1. 地點、建築、系統
| 中文 | 英文 | 來源 |
|---|---|---|
| 槐（槐林、槐木、槐花） | **Pagoda Tree**（槐林荒村＝Pagoda Tree Ruins） | b1 |
| 組屋 | **Flats**（唔用 HDB） | b1 |
| 茶室／樓下茶餐室 | **Kopitiam** | b1 |
| 茶餐廳 | **Cha Chaan Teng**（套裝名）／cafe（地圖位置） | b1 |
| 五腳基 | **Five-Foot Way** | b1 |
| 拿督公神位 | **Datuk Kong Shrine** | b1 |
| 鹹煎餅 | **Ham Chim Peng** | b1 |
| 巴剎／濕巴剎停車場 | market／**Wet Market Car Park** | b1 |
| 義莊 | **Coffin Home**（唔用 funeral parlor；參照 Tung Wah Coffin Home） | b1 審稿必改 |
| 休息室 | **Break Room**（唔用 rest room） | b1 審稿必改 |
| 地區分類 | 野外區 Wild Zone／資源區 Resource Zone／開放區 Open Zone／地標 Landmark（「區　名」→「區: 名」） | b1 |
| 嚇人訓練班／嚇人訓練 | **Scare School**／Scare Training | b1 |
| 地府門神 | **Underworld Gatekeeper**（地府一律 Underworld，Hell 只留畀 Hell Money） | b1 審稿必改 |
| 夜冷村 | **Bargain Bin Village** | b2 |
| 冥牌坊 | **Ghostique** | b2 |
| 陰間酒館 | **Underworld Tavern** | b2 |
| 隨村台 | **Traveling Bench** | b2 |
| 物料等級 | Tier 1 Raw Materials／Tier 2 Semi-Finished／Tier 3–5 Goods | b2 |
| 戰鬥道具／紙紮裝備 | Battle Items／Paper Gear | b2 |
| 義勇軍 | volunteer militia | b2 |
| 夜班巡陰：第 N 章 N-N | **Night Patrol: Ch. N · N-N** | b2 |

### G2. 人物、稱呼
| 中文 | 英文 | 來源 |
|---|---|---|
| 冼小姐 | **Ms. Sinn**（統籌 12-02 定；禁用 Miss Sin／Ms. Seen） | b1 |
| 名鬼 | **Famous Ghost(s)** | b1/b2 |
| 陳大福 | **Chan Tai Fook** | b2 |
| 蓋 Sir | **Officer Stamp** | b2 |
| 天花姐 | **Sister Ceiling** | b2 |
| 潮鬼／伯伯鬼／八卦餓鬼 | Hypebeast Ghost／Old Uncle Ghost／Nosy Hungry Ghost | b2 |
| 碼頭苦力鬼 | **Dockhand Ghost**（禁用 coolie，種族侮辱詞） | b1 審稿必改 |
| 布哥／跳哥（市集熟客） | **Shroud Bro／Hopper Bro** | b1 |
| 伯（稱謂）／黃伯 | **Old Uncle**／Old Uncle Wong（唔用 Grand-Uncle） | b1 審稿必改 |
| 太（稱謂） | **Mrs.**（Madam 留畀小紙叫夫人） | b1 審稿必改 |
| 保安阿伯 | **Security Uncle**（統籌 12-02 定） | b1 |
| Bryan 叫女主「同學」 | **Scholar** | b2 |
| 師傅（驅鬼） | Taoist master／master | b2 |

### G3. 物品、梗
| 中文 | 英文 | 來源 |
|---|---|---|
| 保全手電筒 | **Security Flashlight**（Torch 留畀火把） | b1 審稿必改 |
| 白／黑無常帽字 一見生財／天下太平 | Fortune at First Sight／Peace Under Heaven | b1 |
| 聻／聻字當頭 | The Ghost of a Dead Ghost／The Ji Talisman | b1 |
| 黃總一號木桿 | Boss Wong's Driver | b1 |
| 已讀不回 | Read, No Reply（審稿建議 Left on Read，未採） | b1 |
| 「哦」（前女友鬼） | **"k."**（統籌 12-02 定，全套統一：天賦 k.、支線 No Replying "k."） | b1/b2 |
| Hellmès Burnkin 鉑金包 | **Hellmes Burnkin Bag**（字型冇 è） | b2 |
| 企業家→企業象（Dato' 冥金匾錯字） | **Tycoon → Typhoon**：正確版 Outstanding Underworld Tycoon，錯版 Outstanding Underworld Typhoon，牛頭／馬面 "...Typhoon." | b2 |
| 鹹魚翻身 | "Every salted fish gets its comeback" | b2 |
| 四號（香水）「夠衰」 | 加半句 "sounds like 'death' in Chinese" | b2 |
| 躺平 | lie flat（陣營名 Lie-Flat Ghosts） | b1/b2 |

## H. 第三批新定譯名（story p1–p4，統籌 12-02 跨 part 統一後，定）

> 「勿用」欄＝第三批出現過、已統一走嘅譯法，之後任何批次唔好再用。

### H1. 系統、機構、地點
| 中文 | 英文 | 勿用 | 備註 |
|---|---|---|---|
| 陰司好好系統（系統重啟後新名） | **【Netherworld Nice System】**（台詞內無【】時 the Netherworld Nice System） | Netherworld Feel-Good System、Netherworld Wellbeing System | 統籌 12-02；對 Netherworld KPI System |
| 陰間新聞台 | **Underworld News** | Underworld News Network | 標題同主播口播一致 |
| 午夜怪談熱線 FM 4.44 | **Midnight Ghost Stories Hotline**（FM 4.44） | Midnight Ghost Story Hotline、Midnight Spooky Hotline | |
| 鬼門／鬼門關（七月鬼門開） | **the Ghost Gate** | Gates of Hell | Hell 只用喺 Hell Money；「地獄」作比喻（熬過地獄）照用小寫 hell |
| 黃泉路 | **the Road to the Underworld** | the road to the Yellow Springs | |
| 奈何橋 | **Naihe Bridge**（句中可加 the） | | 酒館木匾「奈河一杯」＝ONE FOR THE NAIHE |
| 生死簿 | **Book of Life and Death** | | |
| 地府銀行 | **Underworld Bank** | | |
| 陰陽通關署（・落魄分署） | **Underworld Border Control**（· Rockbottom Branch） | Yin-Yang Customs Office | |
| 陰間入職處 | **Underworld Onboarding Office**（· Take-a-Number Desk／· Vetting） | | |
| 投胎辦事處／職員 | **Reincarnation Office**／Reincarnation Office Clerk | | |
| 總裁辦／總裁辦公室 | **Office of the CEO** | CEO's Office | D27 |
| 橫死路口 | **Fatal Crossroads** | Untimely Death Crossroads | D27；敵群「X橫死組」＝X Untimely-Death Crew、雜兵橫死新鬼＝Untimely-Dead Newbie（唔同物，照留） |
| 河口蕉園／南下古道／甘榜夜路 | Estuary Banana Grove／Old Southern Road／Kampung Night Road | | |
| 出殯巡遊・過勞鬼市集 | Funeral Procession · Overworked Ghost Market | | |
| X 分村（槐林／甘榜／古道／蕉園／路口） | **X Branch Village**（Pagoda Grove／Kampung／Old Road／Banana Grove／Crossroads） | | |
| 陰間酒館・三更 | Underworld Tavern · Midnight | | |
| 陰間拆遷及重建辦事處 | Office of Underworld Demolition & Redevelopment | | 跟 D 表 |
| 地府集團職銜 | 區域經理 Regional Manager；營運總監 Director of Operations；集團業務總監 Director of Business；KPI 轉型顧問 KPI Transformation Consultant；主席 the Chairman | | |

### H2. 人物、稱呼、口頭禪
| 中文 | 英文 | 勿用 | 備註 |
|---|---|---|---|
| 收到（回覆上司／群組，包括女主學生群組） | **Copy that** | Noted、Got it、Received | D22／D30。「收件」本義照普通英文（got it mom／received a complaint）。黃總「照抄」寫 copy it word for word，唔好寫成 "Copy that" |
| 「好」（阿福回覆） | "ok"／"OK" | | 句號梗 |
| 福報（黃總口頭禪） | **privilege**（What a privilege／OVERTIME IS A PRIVILEGE） | blessed、blessing | D22 |
| Bryan 叫阿福「兄弟」 | **Bro／bros**（女主版「精神上是兄弟」＝Bros in spirit） | My man、brothers | D27；Bro 係 Bryan 專屬 |
| 餓鬼王叫阿福「兄弟」 | **Brother** | | D27 |
| 拍膊頭鬼「喂，兄弟」 | **Hey, buddy.** | Hey, bro.、pal | 統籌 12-02；Bro 留畀 Bryan |
| 其他角色叫「兄弟」（遊魂阿強、倀鬼、竹竿鬼等） | Brother | bro | |
| 牛頭大哥 | Brother Ox-Head | Mr. Ox-Head | |
| 打工人／打工鬼（自嘲） | wage slave／**wage ghost**（打工鬼年度報告＝Wage Ghost: Year in Review） | worker ghost、Overworked Ghost: Year in Review | 鬼名「打工鬼」（batch1）另計 |
| 學霸（女主） | **genius**（自稱 the class genius／My classmates call me Genius） | the Brain | Bryan 叫「同學」仍係 Scholar |
| 過勞死學霸（女主稱號） | Studied to Death | | |
| 頭七 | **the Seventh Day**（on my seventh day） | the seventh night | |
| 本官（老殭自稱） | this official（第三人稱） | him（指自己） | |
| 陳先生／陳小姐（DJ 稱阿福） | Mr. Chan／Ms. Chan | | |
| 陳大富／陳家偉 | Chan Tai Fu／Chan Ka Wai | | 生死簿撞名梗 |
| 三更嬸／抬棺鬼 | Auntie Midnight／**Coffin-Bearer Ghost** | Pallbearer Ghost | D27 |
| 遊魂（甲乙丙） | Wandering Soul(s)（A／B／C） | | |
| 後生女／小姑娘 | young lady | | |
| 女主版小紙稱呼（底本寫少爺／大小姐） | Miss | Young Master | D30 |

### H3. 新鬼圖鑑名（以 part 2 codex 為準）
Ghost Fire、Fox Spirit、White-Haired Jiangshi、Unrotting Bones、Ghost Wall、Painted Skin、Ame-onna、Snake Spirit、Tengu、Scapegoat Ghost、Hone-onna、Mummy、Paper Phone、Paper Sports Car、Underworld Courier、Paper Mansion、Underworld Approvals Officer、Reincarnation Office Clerk、Bargain Bin Village Security Guard／Salesman、Bifang、Qiongqi、Nian Beast、Shen, the Mirage Clam、Wangliang、Nie Xiaoqian、Paper Horse、Luotoumin、Eye-Covering Ghost（鬼揞眼）、Mud-Eating Ghost（鬼食泥）、Shoulder-Tap Ghost（拍膊頭鬼）、Taxi-Hailing Ghost（搭的士鬼）、Mo-sin-a、Kamaitachi、Nurikabe、Akaname、Makuragaeshi、Dodomeki、Ungaikyo、Jinmenken、Ushi-oni、Nekomata、Taotie、Hou、Shuten-doji、Jembalang、Krasue、Phi Krahang、Kapre、Manananggal、Hantu Bonceng。
- lore 內指該鬼本身時用圖鑑大寫寫法（the Kamaitachi、a Nekomata）；泛指民間概念可用小寫（"ghost fire" 磷火、fox-spirit tales）。
- 趕屍匠：圖鑑 dict_key 照留中文，顯示名 **Corpse Driver**（程序組對應）。
- 雜兵：Skeleton Soldier、Untimely-Dead Newbie、Woman in Red、Errand Ghost、Hill Spirit、Water Monkey、Underworld Constable、Paper Horse。
- 牛頭台詞「鬼差上班…」＝Ghost bailiff on duty（鬼差；描述牛頭馬面身份用 ghost runner）。

### H4. 物品、梗、戰鬥術語
| 中文 | 英文 | 備註 |
|---|---|---|
| 嚇氣 | Fear | 跟 batch1 Fear Drain |
| 霸體／隱／分身／迷魂／屍變 | Unstoppable／Stealth／Clone／**confusion (Confused)**／Reanimating | 機制 dict_key 照留中文，顯示層程序組對應。v7：迷魂＝Confused（D34），迷惑先係 Charmed；舊 charm 已清 |
| 腳軟 | weak in the knees（狀態） | 勿用 weak at the knees；程序組同戰鬥 UI 狀態名對齊 |
| 斬殺 | finish off／execute | |
| 七品 | Seventh Rank（標題）／seventh rank | 唔用 Seventh Grade |
| 會動的竹蒸籠 | Wriggling Bamboo Steamer | 跟 batch1 |
| 媽燒嘅三層飯盒 | lunch box | 唔用 tiffin carrier（Tiffin 係餓鬼王物品） |
| 萬字 | 4D | 大馬 |
| 歌台 | getai | |
| 殺豬盤 | pig-butchering | |
| 問米 | spirit medium | |
| 為虎作倀（倀鬼稱號） | Leads Prey to the Tiger | |
| 人話／鬼話 | human being → ghost being | |
| 待定（船票） | TBD（To Be Determined） | |
| 東主有事 | Closed for personal reasons | |
| 手冊第 666 條 | Article 666 | D22 |

## I. 第四批新定譯名（chatter p1–p6，統籌 12-02 跨 part 統一後，定）

> 「勿用」欄＝第四批或之前出現過、已統一走嘅譯法，之後任何批次唔好再用。

### I1. 建築、地點大小寫規則（統籌 12-02）
- **村內建築／遊戲地點作專名時一律大寫，跟 batch1 名**：Bun Shop、Coffin Shop、Lumber Yard、**Sticky Rice Paddy**、**Warehouse**、**Banana Plantation**、**Joss Furnace**、Scare School、Summoning Altar、Cottage、**Night Market**（遊戲內夜市）、Overworked Ghost Market、Coconut-Grating Hut（刨椰寮）。句中照樣加 the（the Warehouse、the Sticky Rice Paddy）。
- **細楷只限泛指**：不定冠詞描述（an empty coffin shop、a banana plantation 指陽間嗰片地）、陽間／別處嘅同類地方（郵局 our warehouse、「以前這裡也有夜市」a night market、擴倉 a bigger warehouse）、泛指概念（a joss furnace 解釋句、joss furnace service fee）。
- 鬼宅照 A 表 **the haunted house**（細楷，刻意平凡；batch1 建築名 Haunted House 只喺 UI／任務名用）。

| 中文 | 英文 | 勿用 | 備註 |
|---|---|---|---|
| 香蕉園（村內 Pontianak 地盤） | **Banana Plantation** | banana grove | batch1 建築名；全庫統一 |
| 蕉園／河口蕉園（資源區、地圖） | **Banana Grove**／**Estuary Banana Grove** | estuary banana grove（細楷） | batch1 資源區 A 名；同香蕉園係**兩個地方**，唔好互換 |
| 糯米田 | **Sticky Rice Paddy** | sticky rice paddy（作專名時） | 泛指田「paddy fields」照細楷 |
| 倉庫 | **Warehouse** | warehouse（指村內倉庫時） | Warehouse Manager 照用 |
| 夜市（遊戲內） | **Night Market** | night market（指遊戲地點時） | 冥街夜市＝Ghost Street Night Market（D13）；冥街＝Ghost Street |
| 刨椰寮 | **Coconut-Grating Hut** | coconut-grating shack | batch3 p2 建築名 |
| 殭屍兵 | **Jiangshi Soldier** | jiangshi soldier | batch1 兵種名；同 a Hungry Ghost、an Imp、a Wandering Soul 一樣大寫 |
| 村長 | **Village Chief**（稱呼／職位） | village chief | 「a village chief like you」等泛指罵人句可細楷 |
| 冥街 | **Ghost Street** | | |
| 屍隊（市集事件泛指） | corpse convoy | | 專名仍跟 batch1「Coffin Home Corpse Squad」 |
| 輕快鐵／聯邦大道／吉隆坡／茨廠街／北海 | LRT／the Federal Highway／KL／Petaling Street／Butterworth, Penang | | 大馬實地名照留 |
| 湘西／南洋 | western Hunan／Nanyang | | |

### I2. 人物、稱呼、口頭禪
| 中文 | 英文 | 勿用 | 備註 |
|---|---|---|---|
| 年輕人（長輩叫阿福／新鬼／玩家） | **Young one,**（或 Youngster,） | Young man | 統籌 12-02：女主版都會見到；全庫統一。只有第三人稱講某個明確男性（「有個年輕人…他說」）先可以寫 a young man。女主專用 fem 句「小姑娘」＝young lady 照舊 |
| 黑白無常互稱 老黑／小黑（白無常叫）、老白／小白（黑無常叫） | **Old Black**／**Old White** | Black、White（單獨作名）、Blackie、Whitey | D32 |
| Bryan 叫黑無常「小黑」→「黑哥」 | **"Impy"** → "sir" | Inky（美國俚語 inky-dink 係膚色貶稱） | D32；Impy 由 Impermanence 縮出 |
| 黑白無常講者標註（白）（黑） | **(White Impermanence)**／**(Black Impermanence)** | (White)、(Black) | D32：膚色字唔單獨做標籤 |
| 一白一黑（衫色） | one in white, one in black | one white, one black | 同上 |
| 白無常帽「一見就收」（錯印梗） | **Reaped at First Sight** | Collected at First Sight | 對 Fortune at First Sight |
| 唐伯（街口賣糖水） | **Uncle Tong** | Old Uncle Tang、Uncle Tang | D32；白骨精問「姓唐」嗰句加半句 same surname, Cantonese spelling |
| 倀鬼「擦鞋」（粵＝拍馬屁） | **bootlicker** | shoe-shiner | 統籌 12-02 |
| Bro | **只畀 Bryan**；其他角色（衝浪水鬼、投資殭屍）＝**Dude**／buddy；DJ 遊魂＝Yo | Bro（非 Bryan） | D32 |
| 孟婆婆（小鬼叫） | Granny Meng | | |
| 老夫（清朝老學究自稱） | **this old scholar**（第三人稱） | he（指自己） | 跟老殭 this official |
| 學生（殭屍兵拜見村長） | this humble student | | |
| 保安阿伯／保安伯伯 | **Security Uncle** | that old security guard | 跟 C 表；PRES 補救句同第三批 fem 句一齊統一 |
| 巡邏鬼／客人（市集講者） | Patrol Ghost／Customer | | |
| 馬面大人 | Lord Horse-Face | | |
| Tikbalang 被叫「馬頭」 | Horse Head | | 刻意同 Horse-Face 分開 |
| 道長 | Taoist master | | 跟 G2 |
| 外賣員 | delivery rider | | |
| 蛇咬鬼條蛇「阿青」 | Ah Ching | | 粵拼 |
| 王大發（寄錯地址） | Wong Tai Fatt | Ah Fat | 「發」＝Fatt |
| 酒館姓名：何／豪 | Hoh／Hou | Ho（單獨同綽號拼接時） | 避開 Ho；考核官何大睡照舊 Director Ho |
| 新鬼 {N}／{n}／{B} | they／them | he／him | D32 |
| 「好」（稀有度） | Good | | 名字碎片「阿好」要程序組拆 key |
| 綽號＋姓（酒館生成名） | 綽號在前、姓在後（Sleepyhead Chan） | | 同考核官格式 |

### I3. 系統、梗、物品
| 中文 | 英文 | 勿用 | 備註 |
|---|---|---|---|
| 冥其林指南／陰間米其林／地府米其林（名氣稱號） | **Michelgrim Guide**／Michelgrim Starred | Michelin、Underworld Michelgrim Guide | D32；講陽間真米其林嗰句用泛稱（three stars from some fancy food guide） |
| 名氣稱號 無名小檔／街坊口碑／陰間打卡點／地府米其林／傳說老字號 | Nameless Little Stall／Local Favorite／Underworld Hot Spot／Michelgrim Starred／Legendary Institution | | UI 稱號，程序組量長度 |
| 存在感 | **Presence**（系統詞大寫；口語「淡了」＝faded） | | D32 |
| 淡化處理（蓋章「淡化」） | **Fade-Out Processing**（Faded） | | D32；【淡化危機】＝【Fading Crisis】（第三批） |
| 補救期／轉正 | grace period／go permanent | | 職級跟 batch1：Temp Ghost／Permanent Ghost／Team Lead／Manager／Director／Partner Ghost |
| 傳說熱度 | Legend Buzz | | 介面如已有譯名請跟介面 |
| 試用期合約／年度考核 | 【Probation Contract】／Annual Review | | |
| 出陣攻擊 | sortie attack | | |
| 存在感不足警告 | Presence Shortfall Warning | | |
| Pontianak 笑聲「呵呵呵」 | **Hee hee hee** | Ho ho ho（聖誕老人） | 男女主版、頭目台詞全庫統一 |
| Pelesit「唧」 | **Chirp**（多個用空格：Chirp chirp chirp） | Chirrup、Chirp-chirp | （意思：）＝(Meaning: ...)；（翻譯：）＝(Translation: ...) 跟底本 |
| 紙紮車牌 | paper-car license | paper driving test | 避免撞「筆試」 |
| 辮子（殭屍） | braid | queue | D7 |
| 單（送貨單） | order slip | docket | 美式 |
| 兩毛 | twenty cents | two cents | |
| 已閱 | "Noted"（批閱） | | 唔係「收到」，唔受 H2 限制 |
| 紅包 | red packet | red envelope | |
| 已讀（訊息） | "Seen" | | |
| 前女友鬼「哦」 | "k." | | G3 |
| 掛機 | AFK（permanently AFK） | | |
| 大老二／鋤大D | Big Two | | |
| 最佳員工獎 | Employee of the Month | | |
| 調解會／工傷／墊付／排位賽 | mediation session／workplace injury／advance／ranked match | | |
| 宵夜 | supper／late-night supper／midnight snack | | |
| 替身（水鬼） | stand-in（首次：someone to drown in my place） | | |
| 時辰 | 換算成小時（三個時辰＝six hours） | shichen | |
| 臨時動議 | Any other business | | |
| 得閒飲茶 | Let's grab tea sometime | | |
| 雙十一 | 11.11 | | |
| 笑口常開 | Always Smiling | | 白無常天賦名同用 |
| 殭屍幣 | JiangshiCoin | | |
| 戰敗險／魂飛魄散險 | Defeat Insurance／Soul Obliteration Plan | | |
| 非戰之罪 | Defeat Not Attributable to Performance | | |
| 準時下班（新四字） | Clock Out On Time | | |
| 食物：貓山王、炒粿條、肉骨茶、椰漿飯、米粉、糖水、甘榜糕點、當歸、雞蛋花 | Musang King、char kway teow、bak kut teh、nasi lemak、bee hoon、tong sui／sweet soup、kuih、dong quai、frangipani | | 借機介紹文化 |
| 上火／熱氣 | heaty | | 大馬英文 |
| 離子燙／跌打館 | rebonding／bonesetter | | |
| 普通凍檸茶（旱魃、中暑鬼等） | iced lemon tea | | D18；Mae Nak 長臂梗先用 lime |

## J. 第五批新定譯名（data p1–p4，統籌 12-02 跨 part 統一後，定）

> 「勿用」欄＝第五批或之前出現過、已統一走嘅譯法，之後任何批次唔好再用。

### J1. 戰鬥、系統術語
| 中文 | 英文 | 勿用 | 備註 |
|---|---|---|---|
| 嚇彈起 | **leap in fright**（名詞 fright leap；「對嚇彈起目標追擊」＝follow-up strike on targets leaping in fright） | **knocked up**（美式俚語＝搞大肚）、knocked up in fright | 全庫殘留 0；「踢上半空」照字面 launches into the air 可以 |
| 追擊 | follow-up strike／follow-up | | 技能說明統一句式 |
| 嚇退 | fright knockback／frighten back | | 跟 batch3 |
| 能量（技能能量） | **energy**（細楷）；削能量＝drain energy；開場能量＝starting energy | Energy（句中大寫）；同 Fear 混用 | **同嚇氣 Fear 分開**；套裝屬性欄「儲能」＝Energy gain（屬性標籤可大寫，同 ATK／HP） |
| 怕意（嚇樓資源） | **Dread** | Fear | 刻意同嚇氣分開 |
| 應對標籤 削／定／刺／收／掃／破／拉／回 | **"Sap"／"Steady"／"Pierce"／"Seal"／"Sweep"／"Break"／"Pull"／"Heal"**；遠＝Ranged；照＝Reveal | | 跟 ab_icon.gd 正名；UI 批照用。batch1 鬼技名「削嚇氣」仍＝Fear Drain（唔同嘢） |
| 裝備品級 凡／良／精／名／絕 | **Common／Fine／Superior／Famous／Legendary** | Ordinary、Rare、Epic | 凡、名喺 UI 批（GRADE_N[0]／[3]）照用 |
| 裝備欄 武器／護身／隨身物／專屬物／掛繩 | Weapon／Armor／Accessory／Signature／Lanyard | | patrol 衣服（arm）建議 Clothing；陰兵 SLOT_N 交程序組確認顯示位（D33） |
| 套裝效果 | "2 pcs: ..."／"3 pcs: ..."；攻＝ATK、攻速＝ATK SPD、血＝HP、受治療＝Healing received、受傷＝Damage taken | | |
| 戰鬥狀態 定身／封口／驚逃／嘲諷／護盾／斬殺／大招／讀條 | root／silence／flee in fear／taunt／shield／execute／ultimate／channel | | 程序組介面如已有狀態字串以介面為準 |
| 免疫控制／易傷（受傷 +X%） | immune to crowd control／take +X% damage | | |
| 屬性 力／智／武 | Strength／Intelligence／Might | | 嚇功＝Scare；陰氣＝yin energy；巡陰＝Night Patrol |
| 機制警告 MECH | 再生 Regen／分身 clones／反傷 reflect damage (thorns)／召喚 minion／嚇氣光環 Fear Aura／屍變 rises again／散骨 bone-scatter／殼 Shell／突襲 ambush／迷魂 confusion（D34，狀態名 Confused；迷惑＝Charmed）／隱 invisible／霸體 Unstoppable／飛 Airborne | | 軍團主題用短版：Regen / Lifesteal、Drag / Rush、Thorns / Fears Fire 等 |
| 洩氣 | deflate | | |
| 拔營／分村／地頭王 | Break Camp（動作 breaking camp）／branch village／turf boss | | |
| 市集考核 | Market Inspection N | | |
| 陣營素材 饞念／懶念／怨念 | Craving／Sloth／Grudge | | |
| 時段（PH） 凶鬼／收編／掉落 | Fierce ghosts／Recruit／Drops | | 遊魂＝Wandering Souls |
| 里程碑 熟手／老手／師傅／老字號 | Skilled／Veteran／Master／Time-Honored | | 傳說老字號仍＝Legendary Institution |
| 鎮宅／陰門 | house guardian（未破＝still up）／the Yin Gate | | 拿督公 Datuk Kong shrine、門神 door gods、紅紙符 red paper talisman |
| 牽絆／拍檔 | Bad fit／Squabbling／Natural fit!／No night shifts／In sync；Impermanence duo／Paper Duo／Hop Squad／Master and apprentice／Nanyang sisters | Black and White pair | D32 精神 |

### J2. 兵種、地點、物品
| 中文 | 英文 | 勿用 | 備註 |
|---|---|---|---|
| 遊魂兵 | **Wandering Soul troops** | wandering soul troops、Wandering Soul soldier | 統籌 12-02 |
| 遊魂（鬼種／兵種） | **Wandering Soul(s)**（大寫） | wandering soul(s)（指鬼種時）、Drifting Souls | 第三批 6 處細楷已改；街道裝置「遊魂飄蕩」＝Wandering Souls Adrift。batch1 頭目名「X 遊魂頭目」＝X Wanderer Boss、遊魂阿強＝Ah Keung the Wanderer 照舊 |
| 員工證／職員證／工作證／工牌 | **staff ID** | staff badge、staff pass、work pass、company ID | 掛繩裝備：Intern ID／Full-Time Staff ID／Team Lead ID／Supervisor ID／Manager ID／Director ID；batch1 Staff ID Lanyard |
| 老大（手下叫頭目） | **the boss**（直呼 Boss） | Big Brother（Orwell 聯想） | 弟弟信「哥：」＝Brother:；batch1 鬼名「大佬鬼」Big Brother Ghost 係另一回事，照舊 |
| 餓鬼王大宅／大宅後廚 | **Hungry Ghost King's Manor**／**Manor Back Kitchen** | Mansion、manor（細楷作專名） | Mansion 留畀 Paper Mansion（D11） |
| 餓鬼王的三層鐵飯盒 | **Hungry Ghost King's Three-Tier Tiffin**（說明句 a tiffin） | lunch box（指餓鬼王物時） | Tiffin 專屬；巡陰普通武器「三層鐵飯盒」＝Three-Tier Lunch Box；媽燒嘅＝lunch box |
| 椰殼／椰殼山 | coconut shell／**Coconut Shell Mountain** | Coconut Husk | 跟 Coconut-Shell Charcoal |
| 三層洋樓 | **Paper Three-Story Villa**（DECO：Paper Three-Story Villa (One Unit)） | Three-Story Mansion | batch1 DECO 名已改 |
| 甘榜竹林 | Kampung Bamboo Grove | kampung bamboo grove | batch1 資源區名 |
| 水稻田邊 | Edge of the Rice Paddy | Paddy's Edge（Paddy 係蔑稱） | |
| 黑白無常值班室 | Impermanence Duty Room | | 地頭名短版 |
| 歷任董事油畫 | Portraits of Past Board Members | Portraits of Past Directors | Director 係職級 |
| 地圖七 龍脈十八洞墓園 | Map 7: Dragon Vein 18-Hole Cemetery；Map 12 (Finale) | | 十八洞＝高爾夫梗 |
| 白蠟木槍 | Waxwood Spear | White Wax Wood Spear | |
| 陰兵兵種 刀盾手／長兵 | Sword-and-Shield／Polearm | | |
| 地區 REG | China／Japan／Europe／Korea／Malay/Indonesia／Thailand/Philippines/India／Original Accident Ghosts | | codex LIST[].reg 七字照留中文（查表鍵） |
| 番鬼（N30 地區） | "Foreign ghosts"（加引號） | | |
| 陽間包裹物品 | 一律 Paper X（Paper Mailbox、Paper 4D Ticket、Paper Aircon…）；大包＝Mega Pack | | 紙紮大屋＝Paper Mansion；跑步機梗＝Luxury Paper Cardio Machine |
| 材料欄 | 「＋」→「 + 」，材料名 Title Case 跟 batch1 | | 新：Pagoda Blossoms、Incense Ash、Mirror Shards、Cinnabar、Peachwood、Salted Eggs、Gold Foil Paper… |
| 都市傳說 hashtag／KOL 帳號 | #UrbanLegendBusted、@RuinsNightWalker 等（ASCII、無空格） | | |

### J3. 人物、稱呼、固定句
| 中文 | 英文 | 勿用 | 備註 |
|---|---|---|---|
| 阿Ken／小晴／美美／阿福哥 | Ah Ken／Siu Ching／Mei Mei／Brother Fook | | |
| 陳伯（組屋）／芳姐（店屋裁縫） | Old Uncle Chan／Sister Fong | | |
| 雜鬼名 NICKS | Ah Keung、Ah Bun、Ah Kuen、**Ah Hou**、Ah Lin、Ah Lung、Ah Ling、**Ah Fatt**、Ah Fai、Ah Ying、Ah Tak、Ah Kit、Ah Kwai、Ah Sau、Ah Chun、Ah Wah、Ah Mui、Ah Ben、Ah Choi、Ah Hei、Ah Wong | Ah Ho、Ah Fat | I2 |
| 寄件人 | Groupmate Ah Sze／University Student Affairs Office／Boss Wong's HR Department | | |
| 信件稱呼 | Dear Student Ah Fook:／Dear Mr. Chan Tai Fook:；家書 "Ah Fook: ... —Mom" | | 寄錯地址：陳大富＝Mr. Chan Tai Fu |
| 走數被捉 TEMPERS.caught[1]（別報警／別囂張） | **Don't call the cops! I'll pay, I'll pay!**（兩個變體同一句） | Don't get cocky! | 粵「唔好報串」應係「報差」錯字，交中文組 |
| 牛頭「我的角不是拿來插隊的」 | My horns aren't for butting in line. | cutting in line（失雙關） | |
| 賭鬼／煙鬼（lore 俗稱句） | "Gambler ghost"／"Chain-smoker ghost"（對返鬼名） | Gambling ghost、Smoke ghost | |
| 本作原創： | Original to this game: | | |
| 「本作把這個說法變成一隻真的鬼」 | This game turns it into an actual ghost. | | 玩家內容，保留 |
| KS 出處（D33） | From the dark supernatural stand-up KSxx, "標題": … | | KS08 "Don't Look Up"、KS111、KS115 "Don't Make Me Say It Twice" |
| 倭寇免責（D33） | No ethnic caricature is intended. | | 地痞：(not based on any real gang) |
| 古惑仔 | gu waak jai（a triad punk） | gu wat jai | |
| 二房東自動回覆「收到」 | Copy that | | D22 |
| 共用「不怕電話：自己就是因為電話死的」 | ...a phone is what killed **them** | him | 多隻鬼共用，用 them（第三、五批一齊改） |
| 白骨精「人家」 | a girl（A girl just wants to...） | | |
| 本將軍／本王／朕 | this general／this prince／Our（帝王第一人稱複數） | | 本官＝this official |
| 時間溫度 | 36-degree Celsius heat；4 degrees | ° 符號 | 字型冇 ° |

## K. 第六批（介面 ui p1–p6）新定譯名（統籌 12-02 跨 part 統一後，定）

> 依據 DECISIONS 34–36、六份 notes／review、batch6/CONSOLIDATE.md。「勿用」欄＝第六批或之前出現過、已統一走嘅譯法，之後任何批次唔好再用。介面窄位用「短版」。

### K1. 老闆／統籌定案（D34、D36）
| 中文 | 英文 | 短版 | 勿用 | 備註 |
|---|---|---|---|---|
| 回陽間（玩法名、標題、按鈕） | **Back to the Living World** | To the Living（只限窄位） | Living World · …（標題漏 Back to）、Go: Back to… | 句子入面照講 the living world；「出發，回陽間」按鈕＝Head Back to the Living World；回陽間・夜班＝Back to the Living World · Night Shift |
| 陽間站崗（玩法名） | **Living-World Sentry**；站崗＝sentry duty／post ghosts on guard | Sentry | **Living-World Patrol**、Patrol（指站崗時）、patrols | batch1 names_item 已改；站崗守則＝Sentry Rule；陽間地盤・站崗＝Living-World Turf · Sentry；陽間街・站崗＝Living-World Street · Sentry。Patrol 只留畀巡陰／巡邏 |
| 樓裡有鬼（玩法名） | **Haunted Building** | | Ghost in the Building、Haunted Floors | |
| 鬼力 | **Ghost Power** | GP（tower 頭像 pill、juice 數字等窄位） | ghost power（細楷） | 第四批鬥嘴句 16 條已改大寫 |
| 品級六階（品） | **Common Soul／Spirit／Wraith／Ghost King／Nether Lord／Shadow Emperor**；品級＝**Tier** | | grade（指品時） | 下品／中品／上品＝Low／Mid／High（grade）；「每品分下中上」＝Each tier has Low, Mid and High grades；框色灰藍紫金 |
| 迷魂／迷惑（狀態） | **Confused**（confusion）／**Charmed** | | charm（指迷魂時） | 第三、五批 6 處 charm 已改 confusion／confused |
| 鬼潮 | **ghost wave**（迎戰鬼潮＝Face the Ghost Wave；鬼潮頭目＝Ghost Wave Leader） | | Ghost Tide | 陰潮入夜＝Yin Tide at Night、夜潮＝night rush 另計 |
| 名聲（市集） | **Fame** | | Reputation | batch1 名聲等級＝Fame Level |
| 移動村 | **Moving Village** | | Mobile Village、traveling village | 移動村開工（崗位）＝Moving Village Duty |
| 雜鬼 | **stray ghost(s)**；雜鬼名額＝Stray ghost slots；祭壇分頁「招雜鬼」＝Stray Ghosts | | generic ghost、common ghost、Commons、some random ghost | 同散魂 Stray Souls、孤魂 lost soul 分開 |
| 帶隊主管 | **Squad Leader(s)**（主管＝Leaders） | | Team Lead（指帶隊主管時）、Lead Supervisor | batch2 任務句已改；Team Lead 只係職級（主任）／組長 |
| 招降／收服（我方招名鬼、野鬼） | **Recruit／Recruited**（未收服＝not recruited） | | Tamed、tame、subdue（指我方時）、win them over | tower.gd 鬼被道士「收服」＝subdued（另一意思，照留）；酒館「招」普通鬼＝Hire |
| 陰陽交界 | **Between Worlds**（去陰陽交界救人＝Rescue Souls Between Worlds） | | the Yin-Yang Border | 全庫只第六批有（4:2 多數）；亦避開陰陽通關署＝Underworld Border Control |
| 子時（時段） | **Witching Hour**；子時→丑時→寅時＝Witching Hour → 1-3 AM → 3-5 AM；子時到寅時（上班時間）＝11 p.m. to 5 a.m. | | Hour of the Rat | batch1 子時＝Witching Hour |
| 壽包 | **Longevity Buns**（標籤大寫；句中 longevity buns 可） | | Buns（單用指壽包時） | 普通包子＝Plain Bun(s) |
| 三分／七分／十分（快樂指數） | **3 out of 10／7 out of 10／10 out of 10** | | Three／Seven／Ten | Bryan 投籃「三分！」＝Three!（籃球三分波，唔同嘢） |
| 胖（vfx_cat 圖示，底本錯字） | **Boss Pong**（＝龐總） | | Fatty | 中文組確認底本 |
| Mae Nak 待機「摘芒果」 | **Reach for a Lime** | Reach for a Mango | | D5／D18；中文底本交中文組改 |
| 亂葬崗依賴鎖 | 下一位＝**Next, Please**；好評＝**Reviews** | | | 改任何相關 key 必須重跑 batch6/work_p4/gycheck.py（0 不符先算數） |

### K2. 系統、建築、介面
| 中文 | 英文 | 勿用 | 備註 |
|---|---|---|---|
| 全部資源（頂欄按鈕／頁標題） | All Items（按鈕兩行 All⏎Items） | All（指全部資源時） | 見 B 表 |
| 鬼宅（建築、介面） | Haunted House | | 故事描述照 A 表細楷 the haunted house |
| 祭壇（招魂台） | Summoning Altar（短稱 the Altar） | Summoning Platform | batch1 招魂台 |
| 陰兵兵營／防衛隊長／清剿隊長 | Ghost Troop Barracks（Barracks）／Defense Captain／Sweep Captain | | 野外清剿＝Wild Sweep；待命＝Standby；攻佔＝Takeover（兵營）／Capture（出擊） |
| 分村／管事／幫工 | branch village／Head／Helper | | 管事避開職級 Manager |
| 孤魂 | **lost soul(s)** | stray soul（指孤魂時） | 全庫多數；Stray Souls 留畀散魂 |
| 魂魄／散魂／精魄／冥火 | Souls（貨幣名大寫）／Stray Souls／Essence／Netherfire | | 主魂／副魂＝Primary／Secondary；本鬼魂魄＝own souls |
| 招降／升職／融合／突破／分解 | Recruit／Promote／Fuse／Breakthrough／Dismantle | | 祭壇分頁 |
| 職業 坦克／戰士／刺客／射手／法師／輔助（醫） | Tank／Warrior／Assassin／Marksman／Mage／Support（Healer） | | |
| 陣容／一鍵上陣／軍師／王牌／王牌技 | Lineup／Auto Team／Strategist／Ace／Ace Skill | | 天生王牌＝born ace |
| 羈絆／冤家／和好／死對頭／同仇敵愾 | Bonds／**Frenemies**／Made Up／Archrivals／**United Front** | Feud(s)、United front、United against a common foe | 收服劇情・冤家＝Recruitment Stories · Frenemies |
| 職級 試用／正式／主任／合夥人 | Temp Ghost／Permanent Ghost／Team Lead／Partner Ghost | | 駐點主任＝Office Head（另一職位） |
| 據點／駐點辦事處／圈 | Stronghold／Field Office／Ring；近郊／荒野／深處／絕地＝Outskirts／Wilds／Deep Wilds／Deadlands | | 反撲＝Counterattack |
| 出擊／親征／迎擊／守村／王戰／王座重遊 | Sortie／Lead Assault／Intercept（迎擊惡鬼＝Intercept Evil Ghosts）／Defend Village／Boss Fight／Throne Rematch | Repel Evil Ghosts | 擊退惡鬼（結果）＝Evil Ghosts Repelled |
| 魔王 | Demon King(s) | overlords | |
| 打造（裝備房） | **Craft**（打造了＝Crafted） | Forge | 裝備房＝Gear Room |
| 名品／絕品／專屬物 | Famous (gear)／Legendary／Signature | | J1 裝備品級 |
| 戰鬥狀態（頭頂） | Rooted、Slow、Vulnerable、Armor Break、Wounded、Fleeing、Guard、Fear Locked、Burn、Poison、Clawed、Airborne、Dazed、ATK Up／Down、Swift、Fortified、Heal Boost、Taunting／Taunted、Sluggish、Weak in the Knees、Fright Leap、Confused、Charmed | | 屬性短寫 STR／INT／MGT |
| 畫大餅（巡陰技能掣） | **Pie in the Sky** | Big Promises | 跟第二批任務名（Use Pie in the Sky 2 times）；掣 58px 圓，程序組量 |
| 夥計 | Staff | | batch1 夥計打瞌睡 Staff Dozing Off |
| 出擊兵力／建議戰力 | Sortie Power／Recommended Power | | |
| 生產鏈／原料／半成品／頂級貨 | Production Chain／Raw Materials／Semi-Finished／Top-Tier Goods | | 開墾＝Clear Land；親手做／派人＝Make by Hand／Assign |
| 招牌菜／領班／大單 | Signature Dish（%s Signature Dish，%s＝Bronze／Silver／Gold）／Foreman／Big order | | |
| 走數鬼／義勇軍 | Dine-and-Dasher／Militia | | |
| 巡陰 部門／地頭／地頭王／秘境／暗路／殘頁／地標 | Department／Turf／Turf Boss／Hidden Realm／Secret Path／Lost Pages／Landmark | | 執念＝Obsession；過勞（數值）＝Burnout；編制＝headcount |
| 部門主管／區域總監 | Department Head／Regional Director | | 主線關卡 |
| 夜班巡陰計劃 | Night Patrol Program | | 巡陰＝Night Patrol |
| 存在感不足 | **Presence Shortfall**（⚠ 標籤） | Low Presence | 跟 I3 存在感不足警告；休養中／變淡中＝Resting／Fading |
| 魂飛魄散（名單／倒數） | Scattered Souls／Soul scatters in N days | | 失憶回歸＝Returns with Amnesia；重新招魂＝Re-summon |
| 陽間地盤／收租／奪回地盤 | Living-World Turf／rent／Retake Turf | | 見慣度＝Jadedness；嚇破膽＝Terrified；氣勢＝Morale |
| 怪談等級 傳聞／都市傳說／經典 | Rumor／Urban Legend／Classic | | 傳說熱度＝Legend Buzz（scare_squad）；傳說名氣＝Legend Fame（street.gd hot，兩樣嘢） |
| 驚嚇值 | 夜班結算／KPI 句＝**Scare Score**；街道裝置屬性欄＝Scare | Fright（指驚嚇值時）、Scare value | 恐懼 +N（浮字）＝Fright +N；穿崩＝Busted／Exposure；陰德＝Karma |
| 設備／裝置（街道塔防、站崗嚇人裝置） | **prop(s)** | devices、gear（指設備時） | 設備被封＝Prop sealed!；gear 留畀裝備 |
| 勵鬼加持／加持 | Ghost Boost／boost | | 路崗／牆崗＝Path post／Wall post |
| 膽量（路人） | Nerve | | 羅盤保安＝Compass Security Guard（窄位浮字 Compass Guard） |
| 陰氣（嚇人頂欄條） | Yin（Not enough Yin）；其他標籤 Yin Energy | | J1 句中 yin energy |
| 野鬼出沒 | Wild Ghosts Sighted（・打贏就收服＝ · Beat Them to Recruit Them） | Wild Ghosts About | |
| 新鬼圖鑑 | New Ghost Codex | | |
| 冥街夜市攤 | Haggle Stall／Hell Money Exchange／Supper Stall | | 收藏家＝Collector |
| 亂葬崗 | Mass Graves · Night N；碑文＝Epitaph；祭品＝Offering；送他們安息＝Lay Them to Rest | | 職業／姓／年齡／祭品顯示表交程序組（D34 同音姓） |
| 陰間運動會 | Underworld Sports Day | | 四項：Jiangshi Long Jump／Tongue vs. Neck Tug-of-War／Ceiling Hang Endurance／Kappa Swim |
| 茅山道士／現代捉鬼師／貧道 | Maoshan Taoist／Modern Ghost Hunter／this humble Taoist | Ghostbuster | |
| 巡夜的（黑無常、牛頭） | on Night Watch | on Patrol | 避同 Night Patrol 混 |
| 打工仔／四眼妹（頭像） | Wage Slave／Four-Eyes | | |
| 社交平台戲仿 陰聞／夜遊誌／ApaKhabar | SpookFeed／Night Walk Diary／ApaKhabar | | 集團主席＝the Chairman |
| 流暢模式／爽感特效／安全畫面模式 | Smooth Mode／Juicy Effects／Safe Display Mode | | |
