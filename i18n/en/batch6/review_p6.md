# 英文第六批（介面 ui）part 6 獨立審稿 — 2026-12-02

- 範圍：`batch6/in_6.json` 1359 條，逐條對住 refs 程式上下文睇過（street.gd、station_foes.gd、tower*.gd、world.gd、main.gd、menus.gd、settings_panel.gd、patrol_menu.gd、bt_select.gd、sc_select.gd、launch.gd、name_card.gd、whatsapp.gd、wm_run.gd 等）；334 條 concat_fragment 逐條按 refs 砌返成句檢查。
- 對照：DECISIONS 1–34、glossary v6（A–J）、style v4（含 §9 自稱表）、batch1／batch2 譯名、第三至五批已審定譯法，同 batch6 其他 part 嘅現譯。
- 備份：`ui_p6_before_review.json`；工作檔舊版 `work_p6/_before_review/`。改動已同步寫入 `work_p6/tr/c*.py`，重跑 `build.py` 生成 `ui_p6.json`（唔會被蓋走）。
- 本 part 冇亂葬崗碑文（world.gd 只有一句地點描述），唔使跑 gycheck。

## 總評
審 1359 條：**必改 9 條（已改入）、建議 14 條（未改）、要老闆拍板 0 項**。整體質素高：口語自然、短句、笑位（喂他奈換普通 soy milk、投胎辦事處 loooong／凌晨三點午飯）處理得好，拼接碎片空格、單複數大致正確，佔位符零錯；問題集中喺 D34 新定名未套用、同 batch2 叫法唔一致。

## 必改（已改入 ui_p6.json 同工作檔）

| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 1085 | ui.90519d9d3e | 鬼力會帶到主線戰鬥、陽間站崗、樓裡有鬼、夜班嚇人… | …main battles, Living-World Patrol, Ghost in the Building, Night-Shift Scares… | …main battles, **Living-World Sentry, Haunted Building**, Night-Shift Scares… | D34：陽間站崗＝Living-World Sentry、樓裡有鬼＝Haunted Building |
| 1250 | ui.27ebe56f45 | 出發，回陽間 | Depart for the Living World | **Go: Back to the Living World** | D34 回陽間＝Back to the Living World；同 part 5 同一個按鈕（scare.gd／scare_squad.gd「出發，回陽間」＝Go: Back to the Living World）一致 |
| 269 | ui.d87913bf78 | 未有（同類型雜鬼或任何有名鬼都可以；…） | None (any ghost of the same type, … | None (any **stray ghost** of the same type, … | 漏譯「雜鬼」；雜鬼跟 batch2 quest.json「stray ghost」 |
| 931 | （招魂一次） | …雜鬼名額 %d/%d… | Common ghost slots %d/%d | **Stray ghost slots** %d/%d | 雜鬼：batch2 已審定 stray ghost（「在招魂台招 1 隻雜鬼」＝Summon 1 stray ghost；「增加雜鬼名額」＝more stray ghost slots），任務句同介面要對得上；另 common 易同 D34 品級 Common Soul／裝備 Common 撞 |
| 945 | ui.033d4a347b | 雜鬼名額 %d　遊魂自願當陰兵… | Common ghost slots %d … | **Stray ghost slots** %d … | 同上 |
| 967 | ui.0ef0e4d20f | 升級鬼怪：…雜鬼名額 %d/%d　壽包 %s | …Common ghost slots %d/%d… | …**Stray ghost slots** %d/%d… | 同上 |
| 1084 | ui.0bd46d88a0 | 升級鬼怪：…雜鬼名額 %d/%d　壽包 %s（menus 版） | …Common ghost slots %d/%d… | …**Stray ghost slots** %d/%d… | 同上 |
| 1192 | ui.9861152c23 | （村裡沒有閒置的雜鬼。先去招魂台招，或在巡邏中收編。） | (No idle common ghosts in the village. …) | (No idle **stray ghosts** in the village. …) | 同上；part 4 同一句（patrol.gd 網頁版）已譯 stray ghosts |
| 575 | ui.9dd1b0fa8e | 全樓警覺 3：管理處加派「羅盤保安」—— | …sends in a "Compass Guard"— | …sends in a "**Compass Security Guard**"— | batch1 names_item 已定「羅盤保安＝Compass Security Guard」，引號內介紹敵人名要同圖鑑／名稱一致 |

## 建議（未改，交統籌合併時一齊睇）

1. **#382 浮字「羅盤保安膽量 -1（剩 」＝"Compass guard nerve -1 (left: "**：頭頂浮字位窄，全名 Compass Security Guard 會好長，暫留短版；如程序組量過夠位，建議改 "Compass Security Guard: nerve -1 (left: "，否則保留短版但大寫 "Compass Guard"（同 #575 都係「縮寫」，可接受）。
2. **帶隊主管 三種譯法**：batch2 quest「讓帶隊主管放 5 次技能」＝Team Lead；part 4（patrol.gd）＝Squad Leader；本 part（patrol_menu.gd #1190、#1211、#1212）＝Lead Supervisor(s)。Team Lead 同 batch1 職級（Temp Ghost／Permanent Ghost／**Team Lead**／Manager…）撞名，建議全庫統一 **Squad Leader**（連 batch2 一齊改）；本 part 未改，等統籌定。
3. **設備（街道塔防）**：本 part 譯 prop(s)，part 4（同一玩法教學「幫設備勵鬼加持」）譯 devices。建議統一 prop（本 part 出現次數多、HUD 已用 Prop sealed!／2-tile props）。
4. **收服**：part 1「魔王收服」、part 4「已收服」用 Tamed；本 part（圖鑑、野鬼）用 Recruit／Recruited，part 2、3 亦係 recruit。建議統一 recruit（tower.gd 鬼被道士「收服」＝subdued 係另一意思，照留）。
5. **驚嚇值**：part 4 presence 說明（KPI 怎樣算）譯 Fright，本 part 同一句（menus.gd:535）譯 Scare value，街道屬性欄 #210 亦係 Scare。兩句內容一樣，建議統一 Scare。
6. **鬼力大小寫**：part 3、4 有 "ghost power" 細楷；D34 定 Ghost Power，建議全部大寫（系統詞）。
7. **陰陽交界**：part 1／3 Between Worlds、part 4 the Yin-Yang Border，未統一（本 part 只有副題「生死之間」＝Between life and death，唔受影響）。
8. **part 3 共用 key「嚇走」＝"Scared "**：refs 包括 native/tower.gd:430 `"嚇走"+FLN+"拍門嘅收數佬"`，配本 part #551 " debt collector banging on the door" 會砌成 "Scared 3rd Floor debt collector…"（文法錯）。建議程序組拆 key，tower.gd:430 用 "Scare off the "；或者改整句模板 `Scare off the {floor} debt collector banging on the door`。
9. **#1341「集團主席」＝Group Chairman**：glossary H1 主席＝the Chairman，可改 "...and neither can the Chairman."（Group Chairman 意思冇錯，屬細節）。
10. **#1279 對白語言「中文」＝Mandarin**：選項其實係切換書面中文／粵語字幕，英文版用 "Chinese" 可能更準；英文版會唔會顯示呢個切換，交程序組。
11. **#469「建議鬼力 」＝Suggested GP**：tower.gd:2266 呢行冇寬度限制（置中、13px），可用全寫 Suggested Ghost Power，同 #885 一致；GP 留畀 60px pill 同 juice 數字。
12. **#384／#412–#417 共用 key「第 」＝" #"**：砌出 "Tonight: Flats #2: recommended Ghost Power 40. The three of us total 35—not enough…" 意思通，但「#2」唔清楚係難度級；同意譯者 notes 建議拆 key 做 `Tier {n}`。
13. **認同譯者 notes 列出嘅程序組整句模板清單**（萬→K、「婆婆」字面未抽、tower_unit.gd:234 樓層同住戶名黐埋、全形「）」「（」「：」字面、story_vox.gd 笑聲偵測改 findn、whatsapp 三段砌句、internal_cmp 四條會顯示：閒著 Idle／等級 Level／陰間日常 Underworld Daily Life／怕 fears）。另補：tower.gd:216 開場 toast `LV.name + "（" + …` 都有全形「（」字面，同類處理。
14. **part 1、3、4 仍有 Living-World Patrol／Ghost in the Building／Haunted Floors**（例：part 3 game.gd:1255「陽間站崗中」＝On Living-World Patrol、game.gd:1256「樓裡有鬼出更中」、landmark.gd:28「樓裡有鬼」；part 1 bk_ui.gd:143「站崗／樓裡有鬼」＝Living-World Patrol, Haunted Floors；part 4 policy.gd）：D34 要各 part 自己改，唔係本 part 範圍，提醒統籌合併時掃一次。

## 要老闆拍板
無。（D34 已定陽間站崗／樓裡有鬼／回陽間；其餘跨 part 不一致屬統籌合併範圍。「傳說名氣」(Legend Fame) 同「傳說熱度」(Legend Buzz)：查過程式，前者係街道塔防 street.gd 嘅 hot 數值，後者係帶隊出更 scare_squad 嘅都市傳說熱度，兩樣嘢，譯者分開譯正確，唔使拍板。）

## 機械核對（改完後跑 check_p6.py）
- 條數 1359＝1359，0 漏、0 空。
- 佔位符（%s／%d／%.1f／%%、{x}、BBCode、<b>、\n、字面 \\n）0 錯，次序一致。
- CJK 殘留 0（只有 internal_cmp 8 條同 {主角} 系列照留）；非 ASCII 只有容許符號同原文本身符號。
- 82 條提示（英文比中文長、數字＋s 碎片冇前導空格）同改前一樣，屬正常。
- 禁用詞掃描（bro、queue、rubbish、takeaway、trolley、blessed、Noted、Got it、young man、grey、colour、centre、knocked up、Hell 單用、Michelin、Blackie、HDB 等）：0 命中（"Who the hell knows" 係比喻小寫 hell，style 容許）。改後 Living-World Patrol／Ghost in the Building／common ghost 殘留 0。
