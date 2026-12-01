# 英文第二批（任務文字）譯註 — 2026-12-01

輸入：`batch2/in_quest.json`（780 條）。輸出：`en/batch2/quest.json`（{key: 英文}）。
做法：#0–630 沿用前手 `_work/tr_a.tsv`、`tr_b.tsv`，逐條照 DECISIONS_20261201 同 glossary／batch1 覆核，改咗嘅見下；#631–779 新譯（`_work/new_tr.py`）。`_work/build.py` 合併輸出。

## 核對結果（`python3 check_quest.py`）
```
來源條數： 780
譯文條數： 780
錯誤： 0
提示： 1
  [提] 尾隨空格（拼接位，刻意保留） 1 ['quest.2fa9654884']
```
檢查項目：0 漏、0 空、無多出 key；`%s/%d` 逐條次序同數量一致；`{x}` 具名佔位符、`[b]/[color]` 標籤一致；換行 `\n` 數一致（並確認冇殘留字面 `\n`）；括號（舞台指示／註）數一致且平衡；冇殘留中文／全形字元；非 ASCII 字元只准 — · ~ 【】（字型限制）；DECISIONS 7 禁用詞（queue、rubbish、bonnet、loo、sweets、rota、lost property、plant room、set square、grey、colour、centre、elevator 等）0 命中。另用腳本核對：原文同 batch1 名稱完全相同嘅條目譯法一致；同一中文原文冇出現兩種譯法。檢查腳本有做過反向測試（故意刪條、清空、刪 %d、刪換行、加 è／彎引號），全部捉到。

## 陳總／黃總（老闆 15:26 最終定案：唔合併）
黃總＝大老闆 **Boss Wong**（第 6 章死咗）；陳總＝陽間被嚇嘅老闆、黃總下屬，照 batch1 用 **Boss Chan**。
15:18 曾經按「合併」改做 Boss Wong，15:26 已改返 Boss Chan，重跑 check_quest.py 結果不變（0 錯誤）：
- `quest.7e98287b23`（#776）Mei Mei, **Boss Chan's** secretary…
- `quest.696e6d92b2`（#779）**Boss Chan**, the new boss…
（本批冇其他「陳總」；batch1 唔使改。）

## 覆核前手譯文後改動
- 電梯／升降機 → **lift**（DECISIONS 7 保留大馬詞，同 batch1「電梯口＝Lift Lobby」一致）：`quest.677f16416b`（#214）、`quest.a475f20847`（#258）。
- 「夜班巡陰：第 N 章 N-N」前手寫成 `Night Patrol: Ch. 1 (1-1)`，原文冇括號，改成 `Night Patrol: Ch. 1 · 1-1`（10 條：#55 `quest.386dc6f2f5` 起，第一至六章）。
- 其餘 0–630 經覆核保留：「棟篤笑」已用 stand-up；line／trash 已合規；普通凍檸茶（旱魃）照用 lemon。

## 新定譯名（請補 glossary）
- 夜冷村 = **Bargain Bin Village**（夜冷＝清貨拍賣）；冥牌坊 = **Ghostique**；蓋 Sir = **Officer Stamp**；天花姐 = **Sister Ceiling**；潮鬼 = Hypebeast Ghost；伯伯鬼 = Old Uncle Ghost；八卦餓鬼 = Nosy Hungry Ghost（以上前手所定，沿用）。
- Bryan 叫女主「同學」= **Scholar**（前手定，帶點裝腔，沿用）。
- 陰間酒館 = **Underworld Tavern**；名鬼 = **Famous Ghost(s)**（跟 batch1）；陳大福 = Chan Tai Fook。
- 物料等級：一級原料 Tier 1 Raw Materials／二級半成品 Tier 2 Semi-Finished／三至五級貨 Tier 3–5 Goods；隨村台 = **Traveling Bench**；義勇軍 = volunteer militia；戰鬥道具 = Battle Items；紙紮裝備 = Paper Gear。
- 師傅（請師傅驅鬼）= Taoist master／master。
- Hellmès Burnkin 鉑金包 → **Hellmes Burnkin Bag**（è 字型冇，改 ASCII）。

## 換梗
- **企業家→企業象（Dato' 冥金匾錯字）**：英文改成 **Tycoon → Typhoon**（一兩個字母之差、變咗另一樣嘢，笑佢係「風大」嘅人）。本批 `quest.2daf47ac55`（#756）"...Typhoon?"、`quest.f29a0b12ae`（#757）。**同場其他台詞唔喺本批，負責嗰批要跟**：金匾正確字＝"Outstanding Underworld Tycoon"，寫錯版＝"Outstanding Underworld Typhoon"；牛頭／馬面跟住講 "...Typhoon."；龐總嗰句「陰間傑出企業家」＝Outstanding Underworld Tycoon。
- 鹹魚翻身（復活道具）→ "Every salted fish gets its comeback"（保留鹹魚，借 comeback 帶出翻身）。
- 四號香水「夠衰」→ 加半句解釋 "sounds like 'death' in Chinese"（藉機介紹文化，唔用括號）。
- 躺平 → "lie flat"（英文媒體通行譯法）。
- Rolegs「鬼冇腳但有手」原句英文已成立，直譯。

## 難處理／要統籌留意
1. **m_ningmengcha 凍檸茶 描述（`quest.9835a7a9e6`，#676）**：原文寫「檸檬掉到高腳屋底下，Mae Nak 把手伸長…」——呢個就係長臂梗（Mae Nak 傳說），所以照 DECISIONS 5 譯 **lime**。但物品名本身係「凍檸茶」（batch1＝Iced Lemon Tea），名同描述會一個 lemon 一個 lime。建議：中文原文呢句改「青檸」，物品名考慮跟長臂凍青檸茶一致。#678 救生圈描述嘅凍檸茶（水鬼飲）係普通梗，照用 lemon。
2. `quest.2fa9654884`（#729「缺料！等待：」）係程序拼接位（後面接材料名），英文刻意留尾隨空格 "Waiting for: "；請程序組確認拼接方式。本批 flags 冇 concat_fragment，**碎片清單：無**（只此一條拼接提示）。
3. #631–634 `chain.json RULES` 係公式說明：變數名（n、in、out、out(lv)、rate、time、ci、cost）原樣保留；× − ÷ 字型冇，改 `*` `-` `/`。
4. #658 原文寫「兩碗豆漿」，但物品係井底豆花，照原文譯 soy milk；#667 椰漿飯原文用糯米，照原文。如屬筆誤請中文組改。
5. #620 前女友鬼「回『哦』」譯 "k."（英文短訊最冷淡嘅回覆）；batch1 道具名用 "OK"（Seven Years Together, and She Only Got "OK"），兩者可以並存，如要統一請拍板。
6. dict_key flag（17 條，鬼名）：程序用作字典 key，譯文只作顯示，請程序組確認唔會拿英文去查表。
7. yue_only flag（14 條）：同一句粵／中兩個欄位，英文譯同一句。
8. 外賣：描述內文用美式 takeout；物品名跟 batch1 "Paper Takeaway"（#682 引用物品名）。如要全美式可改 Paper Takeout。

## batch1 需要跟 DECISIONS 7 同步嘅舊譯（唔喺本批，列出畀統籌）
- 長臂凍檸茶 Long-Arm Iced Lemon Tea → **Long-Arm Iced Lime Tea**
- 引擎蓋爆米花 Car-Bonnet Popcorn → **Car-Hood Popcorn**
- 垃圾槽／垃圾桶／垃圾籠 Rubbish Chute/Bin/Cage → **Trash** Chute/Can/Cage
- 天台機房 Rooftop Plant Room → **Rooftop Machine Room**
- 三角尺 Set Square → **Triangle Ruler**
- 半盒瓜子糖果盒 …Sweets → **Candy**
- 名鬼排班 Famous Ghost Rota → **Famous Ghost Schedule**
- 失物 Lost Property → **Lost Item**
- 南下古道（冷灰青石…）Cold Grey Stone → **Gray**
- 排隊 Queueing → **Waiting in Line**
