# 英文第六批（介面 ui）part 2 獨立審稿 — 2026-12-02

範圍：`batch6/in_2.json` 1217 條（market／militia／minis／offer／onboard／outpost／patrol／post／quest／raid／rebuild）。
做法：逐條對照 zh／yue／refs 程式上下文（拼接、replace、按鈕寬度）睇晒 1217 條；對照 DECISIONS 1–34、glossary v6（A–J）、style v4 §9 自稱表、batch1／batch2、第三至五批已審定譯文，同埋 batch6 其他 part 同詞譯法。
備份：`ui_p2_before_review.json`、`work_p2/_before_review/*.tsv`。必改已同步寫入 `work_p2/chunks/*.tsv`（重跑 build.py 結果同 ui_p2.json 完全一致，已驗）。

## 總評
必改 11 條（已改入）、建議 8 條（未改）、拍板 0 項（全部按 DECISIONS／glossary 處理；跨 part 對齊事項交統籌合併時處理）。
整體質素高：意思準、語氣啱角色（系統 dear~、阿福 deadpan、小紙 Young Master、長輩 Young one、Bryan 冇亂用 Bro），DECISIONS 34（鬼力 Ghost Power、回陽間句子用 living world）、glossary 詞（Hell Money、Paper Mansion、Coffin-Bearer Ghost、Wandering Soul troops、IOU Ledger、Joss Furnace、Sticky Rice Paddy 等）全部跟足；碎片空格、佔位符次序處理細心。錯處集中喺「拼接後英文文法」同「按鈕名引用」幾處。

## 必改（已改入 ui_p2.json＋chunks）
| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 406 | ui（ctl_ui.gd:366） | 「地盤」之後開放 | Unlocks after "Turf" | "Turf" unlocks later | 錯譯：「之後開放」＝遲啲先開，唔係「喺地盤之後解鎖」（toast 係撳未開放嘅地盤分頁時出） |
| 298 | chain_bld.gd:248 | 「開墾」之後才能派鬼自動採… | After "Clearing" it, … | After you tap "Clear Land", … | 引號內要同按鈕名一致（#308 開墾＝Clear Land），否則玩家搵唔到掣 |
| 1155 | raid_view.gd:125 | 陰兵守不住！%s快到%s… | %s is almost at %s | %s are almost at %s | %s＝foe_name()＝餓鬼／惡鬼（evil ghosts，複數），拼出 "evil ghosts is" 文法錯 |
| 1156 | raid_view.gd:126 | %s圍住了%s！… | %s has surrounded %s! | %s have surrounded %s! | 同上 |
| 1166 | raid_view.gd:348 | 陰兵守不住！%s衝向%s… | %s is charging %s | %s are charging %s | 同上 |
| 646 | mv_scene.gd:2064 | 升 %d 級 | +%d Levels | +%d Lv | n＝1 時變 "+1 Levels"；按鈕用 Lv 縮寫同全庫一致，兼慳位 |
| 541 | mv_plus.gd:460 | 招牌菜%s | Signature Dish %s | %s Signature Dish | %s＝銅牌／銀牌／金牌（Bronze…），原譯拼出 "Signature Dish Bronze" 唔通 |
| 1037 | po_data.gd:355 | %s反撲 | %s Counterattack | %sCounterattack | %s 係 "X Field Office" replace 走 "Field Office" 後剩低 "X "（自帶尾空格），原譯會變雙空格；gang 空時亦避免前導雙空格 |
| 582 | mv_plus.gd:654 | 夥計：%s | Crew: %s | Staff: %s | 同 batch1「夥計打瞌睡 Staff Dozing Off」、同檔 p1「夥計 Staff」（mv_plus.gd:440）統一 |
| 1074 | po_view.gd:256 | （%s品：請假 %s） | (%s grade: …) | (%s tier: …) | 品級跟 p3「品級 Tier」、D34 品級六階（Low/Mid/High tier）用 tier |
| 11 | mk_ops_ui.gd:368 | 沒人管：兩攤停工 15 秒 | 2 stalls stalled 15 s | 2 stalls shut down 15 s | "stalls stalled" 重字唔自然 |

## 建議（未改，供統籌／程序組參考）
1. #882 畫大餅＝Big Promises：圓掣只有 58px，英文太長。如程序組量寬放唔落，可改 **Pep Talk**（三句台詞嘅（應該）（我估）（未批）已經保住「空口承諾」笑點）。
2. #1061 派包子打發＝"Buy Them Off with Buns (%d longevity buns)"：按鈕偏長，可縮 "Buy Off with Buns (%d)"。#924 下班回村＝"Clock Out, Back to Village" 亦可縮 "Clock Out"。
3. #989 總監親自當值＝"The Director is on duty personally." → "The Director is on duty in person." 較順。
4. #1040 領隊%s魂魄 +%d（%s）＝"Leader %s Souls +%d" 似「Leader X」係名，可改 "Leader %s: Souls +%d (%s)%s"。
5. #690 移動村開工（崗位名）＝"Working the Mobile Village" → "Mobile Village Duty" 做崗位名較似標籤。
6. 陰兵大小寫：#95／#104／#408 用 "Ghost Troops"（句中大寫），#210／#280／#1164 用 "ghost troops"；glossary B 表係細楷（短版 Troops）。標籤可 Title Case，句中建議統一細楷。
7. 魂魄大小寫：p2 "Souls"，p3 同句型「%s魂魄 +%d」＝"souls"，合併時統一（建議作貨幣名大寫 Souls）。
8. #130／#131「陽間燒下來」＝"The living world also burned down…"：全庫既定用 "burn down (to you)"，保留；如想更清楚可加 "to you"。

## 跨 part 對齊（交統籌合併，唔使老闆）
- **鬼潮**：p2 全部（約 12 條）＝ghost wave；p3 zone_battle.gd:672「迎戰鬼潮」＝Face the Ghost Tide。建議統一 **ghost wave**（「陰潮入夜」已用 Yin Tide、「夜潮」night rush，避免三個 tide 撞）。
- **名聲**：p2＝Fame（跟 batch1「名聲等級 Fame Level」）；p1 mk_fun_ui「名聲：%s」＝Reputation → 建議 p1 改 Fame。
- **主任**：p2 駐點主任＝Office Head（譯者刻意避開 p3 職級「主任＝Team Lead」），同意保留兩套。
- **陽間站崗**：p5「陽間地盤・站崗」＝Living-World Turf · Patrol，同 D34（Living-World Sentry）唔一致（唔係本 part，提醒）。
- 散魂＝Stray Souls 已同 p3 一致；出擊＝Sortie、派人＝Assign、全部資源＝All、親手做＝Make by Hand 同 p1／p3／p6 一致。

## 交程序組（補充譯者 notes C／D 冇寫嘅）
- po_view.gd:256「%s品」嘅 pin 係 soul_data.PINS 原始中文字（凡／靈／煞／王），連 cd_text(pin) 都未經查表，英文會顯示中文字；要按 D34 品級名映射（Common Soul／Spirit／Wraith／Ghost King）。
- raid foe_name()（餓鬼／惡鬼）英文係複數，已改動詞；如程序組將來改成單數名詞要同步。
- gy_panel.gd:231「姓首字＋家墳前」：英文 substr(0,1) 只得字母；加上 D34 同音姓（黃／王都係 Wong），「Wong family grave」會兩座墳同名，影響亂葬崗唯一解——要按 D34 拆 key／換拼法後先用模板 "%s family grave"。
- 譯者 notes A–E（先 % 後 L()、未包 L()、中文 replace／begins_with、女主「少爺」）全部確認屬實，已列入 ARCH_TODO_prog.md 第 19 條範圍。

## 核對結果（改後）
- check_p2.py：1217＝1217，錯誤 0、警告 0；0 漏 0 空；佔位符（%s/%d/%.1f/%.2f/%%）逐條同序一致；[b]/[color]/<b> 標籤、\n 數目一致；CJK 殘留只有 16 條 dict_key（照留，正確）。
- 非 ASCII：只有 — · 同原文已有嘅 ★ ▼ ▲ ■。
- build.py 由 chunks 重建結果同 ui_p2.json 完全一致。
- 亂葬崗 gycheck（work_p4/gycheck.py）重跑：28 碑文 × 46 碎片＝1288 對，0 不符，英文碑文互不相同（本 part 只有亂葬崗介面字，冇碑文碎片，包含關係不受影響）。
