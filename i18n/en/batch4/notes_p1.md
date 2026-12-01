# 英文第四批 part 1 譯註（chatter_p1）— 2026-12-02

輸入 `batch4/in_1.json` 848 條 → 輸出 `en/batch4/chatter_p1.json` 848 條。工作檔：`en/batch4/work_p1/`（chunks/c01–c04.json 按輸入序號、build.py、prior.json＝batch1–3 已譯對照表）。核對腳本：`en/batch4/check_p1.py`。

範圍：core.json CHATTER（主角／名鬼／n30 鬼閒聊）、GHOSTS.say（招募句）、PRAISE_CHOP/RICE/CRAFT/KIND、WIN/LOSE_QUIPS、market_fun（冥其林、名氣稱號）、market_lines（complain、ev／pat 六區事件、pat_n、praise、甄好賣 zhen 0–5）、bonds_data BOND_FEUDS[0]（雪女×旱魃）結局。

## 核對結果
- 條數 848＝848，漏 0、空 0、多出 0。
- 佔位符：本 part 冇 %s／%d／{x}／[b]／\n；（舞台指示）括號數逐條一致。
- CJK 殘留 0（內部鍵 4 條除外，見下）；非 ASCII 字元 0（只用 — · ~）。
- 同一 ref 組內重複譯文 0；全 part 重複譯文 0。

## 內部鍵（照留中文，未譯）
| 序 | key | 原文 | flags | 備註 |
|---|---|---|---|---|
| 415 | 孟婆 | 孟婆 | dict_key | GHOSTS.mengpo.name／codex；顯示名照 glossary Meng Po（程序組對應） |
| 440 | 小紙 | 小紙 | dict_key | quests beats lines_f 講者鍵；顯示名 Paige |
| 829 | 旁白 | 旁白 | dict_key, internal_cmp | BOND_FEUDS 講者鍵 |
| 846 | 冼小姐 | 冼小姐 | dict_key, internal_cmp | 同上；顯示名 Ms. Sinn |
（concat_fragment：本 part 0 條。）

## 新定譯名（建議補 glossary）
| 中文 | 英文 | 備註 |
|---|---|---|
| 冥其林指南（market_fun critic.guide） | **Michelgrim Guide** | 米其林＋grim；避開真商標同 Hell。系統讚「陰間米其林」(#466)、名氣稱號「地府米其林」(#495 Michelgrim Starred) 一併用同一戲仿名 |
| 名氣稱號 無名小檔／街坊口碑／陰間打卡點／地府米其林／傳說老字號 | Nameless Little Stall／Local Favorite／Underworld Hot Spot／Michelgrim Starred／Legendary Institution | UI 稱號，程序組量長度 |
| 巡邏鬼（pat_n who）／客人 | Patrol Ghost／Customer | 講者標籤 |
| 甄好賣（praise who） | Bestseller Yan | 跟 glossary D |
| 屍隊（市集事件泛指） | corpse convoy | 建築／專名仍跟 batch1「Coffin Home Corpse Squad」「The Corpse Convoy Heads South」 |
| 道長 | Taoist master | 跟 G2「師傅（驅鬼）」 |
| 外賣員 | delivery rider | |
| 飛頭（泛指 Penanggal 類） | flying head(s) | 小寫泛稱；物品 Flying-Head Neck Collar 跟 batch1 |
| 馬面大人 | Lord Horse-Face | |
| 小黑／小白（黑白無常互稱） | Black／White | 唔用 Blackie／Whitey（Blackie 有種族歧視意味） |
| Tikbalang 被叫「馬頭」 | Horse Head | 刻意同 Horse-Face 分開 |
| 管理處巡市 | Management Office inspection | 跟 Market Management Office |
| 業績圖／達標／新街，開！ | sales chart／Target met／New street, open! | 甄好賣口頭禪；「達標」跟 batch1「Target met!」 |
| 輕快鐵／聯邦大道／吉隆坡 | LRT／the Federal Highway／KL | 大馬實地名照留 |
| 湘西／南洋 | western Hunan／Nanyang | |

市集物品名全部跟 batch1 names_item（Sigh Bun、Steamer Shield、Car-Hood Popcorn、Clock-Off Vinegar、Duty-Room Overtime Lamp、Top-Floor Coffin-Board Recliner 等）；長臂凍青檸茶＝Long-Arm Iced Lime Tea（D5/D18）；旱魃、凍死鬼等普通凍檸茶＝iced lemon tea。

## 換梗／難處理
1. **#296 夜叉「我本身就是『夜』叉」**：英文 Yaksha 冇 night。按老闆「借此介紹文化」直講：In Chinese, my name literally starts with "night."
2. **#271 無頭鬼「不是沒主見，是沒頭見」**：換成 I'm not spineless. I'm headless.
3. **#729–730 兩隻鬼搶喊「收到」＋巡邏「全部不准收到」**：收到＝Copy that（D22），梗改用 copy 動詞：You both copied. I copied too. Now nobody copies anything.
4. #106 吊死鬼「只怕吊著」＝afraid of hanging around；#190 雷劈鬼「焦黑不是曬的，是被劈的」＝I'm not tanned. I'm struck.；#327 Penanggal「很有頭腦」＝good head on my shoulders. I don't have shoulders.（加尾句做 punchline）。
5. #293 煙鬼「在禁菸紙下面抽不算犯規」：英文補半句邏輯 The sign can't see me there, so it doesn't count.
6. #8 白無常帽字「一見就收」＝Collected at First Sight（對 Fortune at First Sight）。
7. #35 老殭「已讀」＝"Seen"；#330 前女友鬼「哦」＝"k."（統籌 12-02 定）。
8. PRAISE_* 係系統彈字：有「親」先加 dear（每句最多一個），句尾 ~ 跟原文「～」；「福報」＝privilege（D22）。
9. Pelesit「唧」＝Chirp（跟 batch3）；（意思：…）＝(Meaning: ...)。

## 底本新舊兩版（同義碎片）
以下 key 係同一句嘅舊／新兩個中文版本（例如 BOND_FEUDS [1]／[2]、ev/pat 變體），遊戲只顯示其一。譯文意思一致，措辭略分（避免審稿重複報警）：550/551、585/586、587/588、697/698、830/831、832/833、836/837、838/839、840/841、842/843。
- 836 vs 837、838 vs 839：舊版「他」、新版「她」（雪女同旱魃互稱）。現行遊戲檔用「她」，英文照分 he／she。

## 要拍板／交統籌
1. **旱魃性別**：bonds 現行檔雪女叫旱魃「她」，但其他檔未見明確。英文 #111（凍死鬼講旱魃）已寫中性（重複名字代替代名詞），#836/#838 照底本 he。如定旱魃係女，舊版 836/838 唔會顯示，冇影響。
2. **Michelgrim**：冥其林／陰間米其林／地府米其林三處統一用 Michelgrim 戲仿名，請確認（另一方案係直接寫 Michelin，有商標風險）。
3. 交程序組：dict_key 4 條（孟婆、小紙、旁白、冼小姐）顯示名對應 Meng Po／Paige／Narrator／Ms. Sinn；名氣稱號 UI 長度。

## 最難三句
1. #296 夜叉「我本身就是『夜』叉」（字形梗，英文無對應，改文化直講）。
2. #730 巡邏「兩位都收到了，我也收到了。現在，全部不准收到。」（收到固定 Copy that，要令動詞梗成立）。
3. #774 甄好賣「十件……這說明之前有十件沒管好。我們是一個大家庭，家裡不該有十件事。」（企業口號 We are one big family 要同第三批龐總句一致，又要保留反諷）。
