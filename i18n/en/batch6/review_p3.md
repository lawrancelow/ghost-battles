# 英文第六批（介面 ui）part 3 獨立審稿 — 2026-12-02

範圍：`batch6/in_3.json` 1191 條（rebuild、rts 全套、scare、settings、sortie、soul 全套、station、tavern、tower、village、yinbing、zone、native/battle、bonds、chatter、daily_*、game、ghoststreet）。
做法：逐條對照中文、粵語、refs 程式上下文（拼接、replace、字典鍵、按鈕寬度），再用腳本掃 DECISIONS 1–34、glossary 勿用詞、跨 part 用詞。
備份：`ui_p3_before_review.json`；工作檔備份 `work_p3/chunks_before_review/`。改動已同步寫入 `work_p3/chunks/c04、c06、c07、c08、c09、c10、c12.py`，重跑 `build.py` 結果同 ui_p3.json 一致。

**總評**：審 1191 條；必改 14 條（已改入）；建議 7 條（未改）；要老闆拍板 0 項。整體質素高：系統腔、阿福 deadpan、小紙用字都對，換梗（《夜加班》、Workday Seven、medical certificate）自然；必改主要係 12-02 第 34 條（陽間站崗、樓裡有鬼）定案喺翻譯之後先落，譯文仲用舊名。

## 一、必改（已改入 ui_p3.json）

| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 759 | ui.a8e72c4e32（station/st_street.gd:78） | 陽間街・站崗 | Living-World Street · Patrol | Living-World Street · Sentry | D34：陽間站崗＝Living-World Sentry（避開 Night Patrol） |
| 885 | ui.59e047532f（zone/landmark.gd:51） | 親，陽間任務一律由塔樓出發：站崗、返夜班，全部有得計。 | ...: patrols, night shifts, every bit of it counts~ | ...: sentry duty, night shifts, every bit of it counts~ | D34 同上 |
| 886 | ui.7929cafe22（zone/landmark.gd:51） | 親，陽間任務一律從塔樓出發：站崗、上夜班，全都算數。 | ...: patrols, night shifts, all of it counts~ | ...: sentry duty, night shifts, all of it counts~ | D34 同上 |
| 1025 | ui.9ebd9fa149（native/game.gd:1255） | 陽間站崗中 | On Living-World Patrol | On Living-World Sentry | D34 同上 |
| 859 | ui.367641ccfe（zone/landmark.gd:28） | 樓裡有鬼 | Ghost in the Building | Haunted Building | D34：樓裡有鬼（玩法名）＝Haunted Building |
| 1026 | ui.6e8f88342c（native/game.gd:1256） | 樓裡有鬼出更中 | On shift: Ghost in the Building | On shift: Haunted Building | D34 同上 |
| 762 | ui.d03a3524ed（station/st_street.gd:90） | 紅字＝鬼力不足，先回村升級 | ...not enough ghost power... | ...not enough Ghost Power... | D34：鬼力＝Ghost Power（專名大寫，同 #477、#494 一致） |
| 1036 | ui.ef5b63abb5（native/game.gd:1331） | ……普通包子送去移動村「嘆氣蒸籠」先蒸得成壽包…… | ...the traveling village's "Sighing Steamer"... | ...the Moving Village's "Sighing Steamer"... | 移動村係專名；part 1、part 6 都用 Moving Village，細楷 traveling village 又易同 Traveling Bench（隨村台）混 |
| 583 | ui.7209b8718e（soul/soul_data.gd:689） | 祭壇（招魂台） | Altar (Summoning Platform) | Summoning Altar | batch1 建築「招魂台」已定 Summoning Altar（I1 建築名表亦列）；新造 Summoning Platform 會同 batch1 分家，寫成 Altar (Summoning Altar) 又重複。Summoning Altar 一個名已包住「祭壇＋招魂台」，其他句短稱 the Altar 照用 |
| 784 | ui.b4a4f7d1bb（tower/tw_draw.gd:124） | 破鎮宅 %s/%s | House guardian %s/%s | Break Guardian %s/%s | 漏咗「破」：呢個係破鎮宅進度（paid/cost），唔係鎮宅本身；鎮宅＝house guardian 跟 J1 |
| 404 | ui.7c208450b1（scare/sc_ops.gd:68） | 的手機 | 's Phone | · Phone | 程式寫死 `L(name) + " " + L("的手機")`，舊譯會出 "Ah Ken 's Phone"（撇號前有空格）。改成 "Ah Ken · Phone" 喺現行拼接下通順；程序組如果改用整句模板 `"%s的手機"`，新 key 再譯 "%s's Phone" |
| 402 | ui.79432dfab4（scare/sc_ops.gd:149） | 的電腦 | 's Computer | · Computer | 同上（"Ah Ken · Computer"） |
| 602 | ui.62310e25c4（soul/soul_fx.gd:382） | 試用期三個月，沒有勞工假。 | Three-month probation. No Labor Day off. | Three-month probation. No public holidays. | 港式「勞工假」＝法定假日（全年十幾日），唔係淨係五一勞動節；譯成 Labor Day 縮窄咗意思，梗（試用期連法定假都冇）都弱咗 |
| 666 | ui.57348c1af4（soul/soul_ui.gd:223） | 試用期三個月，沒有勞工假。——阿福 | Three-month probation, no Labor Day off. —Ah Fook | Three-month probation, no public holidays. —Ah Fook | 同上，兩處入職通知書文字要一致 |

## 二、建議（未改，交統籌／譯者酌情）

1. #322「迎擊惡鬼」Repel Evil Ghosts 同 #363 行動標籤「迎擊」Intercept 係同一個 raid 行動，兩個動詞唔一致；建議統一用 Intercept Evil Ghosts（或兩個都用 Repel）。#340「擊退惡鬼」Evil Ghosts Repelled 屬結果，可保留。
2. #998「同仇敵愾：A＋B…」譯 United against a common foe，但結局名 #1009 係 United Front、#1000 寫 United front（細楷 f）。建議三處統一 United Front（#998 → "United Front: <b>%s + %s</b>, ..."；#1000 → "United Front %s + %s: ..."）。
3. #1072 紙紮按摩椅效果「出征時我方血量 +5%」譯 "on campaigns"，同其他宵夜效果 "Next battle"、全 part 出擊＝Sortie 唔同字；建議 "Your side's HP +5% in battle"。
4. #284（abil.gd SYS why，未見顯示位）「以為聻來了」譯 "Thinks a Ji is coming for it"，英文玩家唔知 Ji 係乜；G3 聻＝The Ghost of a Dead Ghost，建議 "Thinks the ghost of a ghost is coming for it"。
5. #244 ab_icon 一字圖示「鎖」譯 "Lock"（四個字母），其他圖示全部單字母／符號；圓圈只容一字，建議改 "L"，或者等程序組改用貼圖（譯者筆記第 3 點）。
6. #576「%s品・職級：%s」：`pin(k)` 回傳嘅係品級代碼單字（凡／靈／煞／王，soul2.gd:94、soul_data.gd:92），英文會出 "凡 tier · Rank: ..."。程序組要改用 `UP.pin_label()`（soul_up.gd:52）或 `pj_name()` 先會顯示 Common Soul 等英文品名。屬程式問題，譯文唔使改。
7. #1176、#1182、#1189 `<b>Paige</b>Once it's burned…` 呢類 gs-line 冇空格：web/style.css:492 有 margin-right:6px，但 Godot 版 gs_panel.gd:30 只係 pad_r 1，請程序組實機睇下名同句之間有冇黐埋，黐埋就喺 `</b>` 後加空格。

## 三、要老闆拍板
無。第 34 條已定嘅（陽間站崗、樓裡有鬼、鬼力、品級六階、迷魂 Confused／迷惑 Charmed）全部照定案；譯者筆記「要拍板」三項（品級英文名、迷魂／迷惑、4 條 ID 字串照留中文）前兩項已由 D34 定，第三項屬程序組工作，唔使交老闆。

## 四、交統籌／其他組（跨 part、跨批）
1. **batch1 名要跟 D34 改**：`en/batch1/names_item.json`「陽間站崗」仲係 Living-World Patrol，要改 Living-World Sentry（我冇動 batch1，屬統籌同步）。part 5 筆記仲寫「站崗＝Patrol、陽間地盤・站崗＝Living-World Turf · Patrol」，part 6 都係 Patrol，請各 part 審稿一齊改。
2. **移動村跨 part 唔一致**：part 1、part 6＝Moving Village；part 2＝Mobile Village；我 part 已改 Moving Village。建議 glossary 補「移動村＝Moving Village」，part 2 跟改。
3. **陰陽交界跨 part 唔一致**：part 1、part 3＝Between Worlds；part 4＝the Yin-Yang Border（連任務名 Rescue Souls at the Yin-Yang Border）。要統一一個，請統籌定。
4. **招降**：我 part 全部 Recruit（祭壇分頁、名鬼招降）；part 2 有一句 "subdue a Famous Ghost at the Altar"。建議統一 Recruit。
5. **glossary 要更新**：H4／J1「迷魂 charm」要跟 D34 改「迷魂 Confused／confusion、迷惑 Charmed」；補第六批新詞（品級六階、職業、魂魄系統、據點圈名等，見譯者 notes_p3「新定譯名」）同 移動村＝Moving Village、祭壇＝Altar（建築全名 Summoning Altar）。
6. **中文組**：#639 同 #727 突破說明矛盾（★3 有冇主技升級）；rb.gd:703–706 仲係（佔位）對白（譯者已列）。
7. **程序組**：譯者 notes_p3 列嘅 19 條整句模板建議同 4 條照留中文 ID（出擊·、王座·、分區·存檔鍵、第一章比較、不怕／打卡 internal_cmp）我逐條睇過程式，判斷正確，照交。另加上面建議第 6、7 點。
8. **亂葬崗碑文 gycheck**：part 3 冇亂葬崗碑文／關鍵詞（gyard 內容喺 part 4，`work_p4/gycheck.py`），本 part 唔適用。

## 五、核對結果（改完後重跑）
- `python3 check_p3.py`：entries 1191／translated 1191，errors 0，warnings 0；key 次序同輸入一致。
- 0 漏、0 空；%s／%d／%.1f／%02d／%%、\n、BBCode、HTML 標籤逐條一致（check_p3 驗）。
- 改動前後 diff：恰好 14 條，全部係上表必改。
- 照留中文 21 條（dict_key 15＋internal_cmp 2＋程式 ID 4），全部有程式理由，維持。
- 勿用詞掃描（queue、rubbish、takeaway、英式拼寫、blessed、Noted、Young man、非 Bryan 用 Bro）：0。
