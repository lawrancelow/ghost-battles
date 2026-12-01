# 《過勞鬼大作戰》英文第二批（任務文字）獨立審稿 review_b2 — 2026-12-01

- 審稿範圍：`en/batch2/quest.json` 780 條，逐條對 `batch2/in_quest.json`（zh 為準，yue 睇語氣）。語境唔清楚嘅條目查咗 `/home/claude/wt/int/godot/data/quests.json`、`nat/kpi.json`（Genderuwo、Vetala、Bryan 第 18/24 段、錢不漏／Dato' 抓包場景）。
- 對照：DECISIONS_20261201（優先）、REVIEW_BRIEF_b1、glossary v2、style v2、batch1 定譯名（names_ghost / names_item）、譯者 notes.md。
- 必改已套入 `quest.json`（原檔備份 `quest_before_review.json`）；建議同拍板事項**冇改**，等統籌／老闆。

## 0. 總評

| 項目 | 結果 |
|---|---|
| 審過 | 780 / 780 |
| 必改 | **6 條**（已套用） |
| 建議 | **13 項**（涉及 17 條 key） |
| 要老闆拍板 | **3 項**（另有 2 項交中文組／程序組） |
| 整體質素 | **9 / 10**。似母語喜劇文案，笑點多數放句尾，節奏好（例："Forms come in triplicate. Tasks come in quadruplicate."、"I've reviewed your clock-in records. Very neat. Suspiciously neat."、"Fair. I don't trust me either."、"Deferral... is a form of respect."、Bryan 嘅 "I don't keep score." 配佢個計數簿）。溫情位收得乾淨（吊死鬼、鬼新娘、Gashadokuro）。|

DECISIONS 逐條核對：
- 第 1 條 棟篤笑／脫口秀 → "stand-up show"（#529）✔
- 第 5 條 長臂梗用 lime：#676 Mae Nak 伸手撿檸 → lime ✔；#403 旱魃、#678 水鬼普通凍檸茶 → lemon ✔（但見拍板 1）
- 第 7 條 美式：0 命中 queue／rubbish／bonnet／grey 等；電梯 → lift、組屋 → flats、冷氣 → aircon、引擎蓋 → hood ✔；line 統一 ✔
- 第 10 條 黃總＝Boss Wong（#98 上頂樓見黃總）、陳總＝Boss Chan（#776 秘書、#779 新老闆）✔，冇混用
- 老闆已定：考核官名（Pending Chan／Director Ho／Watertight Chin／Dato' Ming／Granny Sticky）✔；sticky rice ✔
- batch1 譯名一致性（腳本對照 70 個詞）：Pagoda Wood、Cottage、Scare School、Joss Furnace、Summoning Altar、Wandering Soul、Pantry、The Cold Kiln、Clock-Off Vinegar、Forms in Triplicate、Meng Po Soup (No Sugar, Less Ice)、Back-Hill Bamboo、Dry-Well Water、Misty Valley Tea、Hell Money Exchange、Travel Pack、Coffin Home、Ms. Seen 等全部一致 ✔

## 1. 必改（已套入 quest.json）

| # | key | 原文 | 現譯（改前） | 改譯 | 理由 |
|---|---|---|---|---|---|
| 4 | quest.5524fcf468 | 解鎖化寶爐，定時燒出冥幣 | Unlocks the Joss Furnace, which burns out Hell Money on a timer | Unlocks the Joss Furnace, which churns out Hell Money on a timer | 錯譯：burn out＝燒盡／熄滅（或過勞），意思變成「把冥幣燒光」，同「燒出（產出）冥幣」相反 |
| 390 | quest.c679e215cb | 有壽包，有榴槤，有餓鬼王吃剩的。 | Longevity buns, durian, and whatever the Hungry Ghost King leaves over. | Longevity buns, durian, and the Hungry Ghost King's leftovers. | "leaves over" 唔係英文講法（中式直譯）；leftovers 自然而且笑點落句尾 |
| 418 | quest.09f71cef36 | 我們村餵壽包。 | Our village feeds longevity buns. | In our village, we feed you longevity buns. | 語法唔通（feed 後面要接被餵嘅對象），讀落似機翻；回應上句「用手指血餵我」 |
| 577 | quest.673e10954a | 我們村吃飯不用錢，所以不用吃回本。 | Meals in our village are free, so there's no money's worth to eat. | Meals in our village are free, so you don't have to eat your money's worth. | "no money's worth to eat" 唔成句；改後同下一句 "...No money's worth? So I can stop when I'm full?" 接得順 |
| 623 | quest.31bf25c183 | 吃了。吃了媽媽燒下來的飯盒。你呢？ | Yes. I ate the lunch box Mom burned down for me. What about you? | Yes. I ate the lunch box Mom burned for me. What about you? | burn down＝燒毀（屋），英文讀者會理解成「媽媽燒毀咗」；同 #277 "you burned me a Tang suit" 用法統一 |
| 733 | quest.46361ced95 | 跟著紙紮大屋一起抬，每張地圖都在 | Carried along with the paper Big House—there on every map | Carried along with the Paper Mansion—there on every map | 大細階混亂（paper 細楷、Big House 大楷）似半成品；紙紮大屋係移動村主建築（鬼宅），跟 batch1「鬼節紙紮大屋＝Ghost Festival Paper Mansion」用 Paper Mansion。**需補 glossary**（見拍板 2） |

## 2. 建議（未改，供統籌取捨）

| # | key | 原文 | 現譯 | 建議 | 理由 |
|---|---|---|---|---|---|
| 83/88/91/93 | quest.c452368ded 等 | 收服老殭／為 Pontianak 釘上那根釘／解開 Pocong 的結／送 Penanggal 回家 | Win Over Old Jiangshi／Put the Nail Back in Pontianak／Untie Pocong's Knots／Walk Penanggal Home | Win over Old Jiangshi／Put the nail back in Pontianak／Untie Pocong's knots／Walk Penanggal home | 同一 QUESTS 列表其餘 47 條都係句首大寫（Build the Coffin Shop…），呢 4 條 Title Case，任務條上會唔一致（style §6） |
| 59 | quest.0f032367db | 下班後去冥街夜市逛逛 | …the Ghost Street Night Market | 保留，但 batch1「冥街夜市・暗巷」譯 Night Market Back Alley 冇 Ghost Street | 提醒：兩批地名寫法唔同，建議 batch1 改 "Ghost Street Night Market: Back Alley" 或本批改 "the Night Market"，二揀一 |
| 261 | quest.087ef9b4b2 | 第五頁 Pocong：叫我綁結。我很忙，要打球。 | …I'm very busy,\nI had basketball. | …I'm very busy.\nGot basketball. | 現在式／過去式混用；日記體短句更順 |
| 286 | quest.63fc9838ac | 縫線每吋只有四針，正版是八針 | the stitching is four stitches per inch. The real thing has eight. | the stitching is only four stitches per inch. The real thing has eight. | 漏「只有」，對比感弱咗 |
| 391 | quest.65eaf01dcb | 我瘦到只剩骨頭，其實也是因為沒東西吃。 | I'm only skin and bones because there was nothing to eat, actually. | ...Honestly, I'm all bones because there was never anything to eat. | 白骨精冇皮，"skin and bones" 同角色矛盾；"all bones" 字面成立又好笑 |
| 444 | quest.05d95b3412 | 回村，我賠你一串。 | I'll pay you back a bunch. | I'll get you a whole bunch to make up for it. | 前一句（Genderuwo 香蕉被藏）係家鄉話，英文玩家未必知道係香蕉；"pay you back a bunch" 易讀成「賠好多錢」。下一句 "A whole bunch?..." 照接 |
| 473 | quest.4161906d93 | 我生前公司茶水間那塊抹布。 | The dish rag in my old office pantry. | From the dish rag in my old office pantry. | 上句（不在本批）Vetala 問「你怎麼知道？」，加 From 先答得上 |
| 494 | quest.50e8ce006a | （頭頂的碟子立刻濕了） | (the dish on its head instantly goes wet) | (the dish on its head instantly fills with water) | "goes wet" 偏英式口語；河童頭碟有水＝有力，fills with water 更有畫面 |
| 537 | quest.32183fec09 | 他說：那冬至怎麼過？ | He says: then how do we celebrate the Winter Solstice? | He says: then what do we eat at Winter Solstice? | 英文玩家唔知冬至食湯圓；改 "eat" 令笑點（怕湯圓又捨唔得）自己成立 |
| 679 | quest.2e2ab38469 | 要一份冥鏹匯兌加一個救生圈才肯開票 | They'll only issue a ticket for one Hell Money Exchange plus one lifebuoy. | It takes one Hell Money Exchange plus one lifebuoy before they'll issue a ticket. | "issue a ticket for X" 易讀成「為 X 開票」，唔似「要 X 先開票」 |
| 707 | quest.7a4ba2d032 | 別怕，那是職業病。 | Don't worry, it's an occupational habit. | Don't worry, it's an occupational hazard. | 「職業病」英文慣用 occupational hazard（口語常用嚟講職業習慣） |
| 768 | quest.856cfd2323 | 燒出來的鉑金包，邊邊還有一點焦。 | A Burnkin burned down to you, still a little singed… | A Burnkin, burned and sent down to you, still a little singed… | 同必改 #623：burn down＝燒毀 |
| 326/532 | quest.d4c30bd4b4、quest.3bfbfd5243 | 叮！警告／叮！檢測到… | Ding! … | 可考慮句尾加 "~" | 系統聲線（style §2）；原文冇「親」，唔加 dear 係啱嘅，加唔加 ~ 由統籌定 |

## 3. 要老闆拍板

1. **凍檸茶名同描述 lemon／lime 唔一致（#676 quest.9835a7a9e6）**：物品 m_ningmengcha 描述就係 Mae Nak 長臂撿檸梗，譯者按 DECISIONS 5 用 lime（審稿同意）；但 batch1 物品名「凍檸茶」＝Iced Lemon Tea，名 lemon、描述 lime。建議二揀一：(a) 中文描述改「青檸」＋物品名改「凍青檸茶／Iced Lime Tea」；(b) 描述刪走長臂梗，保留普通凍檸茶（lemon）。
2. **紙紮大屋英文名**：本批第一次出現（#733）。審稿套用 **Paper Mansion**（同 batch1「鬼節紙紮大屋＝Ghost Festival Paper Mansion」一致）。請確認並寫入 glossary；之後 UI／教學（main.gd、mv_bridge.gd 都有「紙紮大屋」）要跟。
3. **紙紮外賣 Paper Takeaway → Paper Takeout？**（batch1 物品名，#682 有引用）：DECISIONS 7 走美式，takeaway 係英式；描述內文已用 takeout。建議 batch1 改 Paper Takeout，#682 同步改 "a Paper Takeout box"。

另交中文組／程序組（唔使老闆）：
- #658 井底豆花描述寫「兩碗豆漿」，物品係豆花（英文照原文 soy milk）；如屬筆誤請中文組改，英文跟住改 tofu pudding。
- #729「缺料！等待：」英文留尾隨空格 "Waiting for: "，請程序組確認拼接。

## 4. 機械檢查

套用必改後跑 `python3 en/batch2/check_quest.py`：
```
來源條數： 780
譯文條數： 780
錯誤： 0
提示： 1
  [提] 尾隨空格（拼接位，刻意保留） 1 ['quest.2fa9654884']
```
另外審稿自行檢查：阿福台詞 0 個驚嘆號；英式詞（torch／mobile／takeaway／flavour 等）只命中 Paper Takeaway 一處（見拍板 3）；batch1 譯名 70 個詞對照一致。
