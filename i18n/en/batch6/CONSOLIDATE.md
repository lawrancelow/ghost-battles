# 英文第六批（介面 ui p1–p6）跨 part 統一 — 統籌 2026-12-02

依據：BRIEF_CONSOLIDATE.md（連「審稿後補充」）、DECISIONS 1–36、glossary v6、style.md、review_p1–p6（必改／建議／交統籌）、notes_p1–p6，同 batch1／2、第三至五批現行譯文。全程冇用 Fable、冇 git commit、冇重跑譯者 build.py、冇郁 en/batch7/。

## 總結
- 共改 **119 處、117 條**：
  - 第六批 92 條：p1 21、p2 13、p3 11、p4 18、p5 12、p6 17。
  - 舊批 25 條：batch1 names_item 1（陽間站崗）、batch2 quest 1（帶隊主管）、第三批 4（story_p2 1、story_p3 2、story_pb 1）、第四批 chatter_p6 16（鬼力大寫）、第五批 3（data_p1 1、data_p2 2）。
- 審稿已改嘅必改（p1 20、p2 11、p3 14、p4 12、p5 18、p6 9）核對過仍然生效，冇被蓋走。
- **要老闆拍板：0 項**（全部按 DECISIONS 34–36 或統籌判斷）。
- 備份：`ui_p1..p6_before_consolidate.json`；工作檔 `work_p1..p6/_before_consolidate/`；舊批 `*_before_b6consolidate.json`（batch1 names_item、batch2 quest、batch3 story_p2/p3/pb、batch4 chatter_p6、batch5 data_p1/p2）；`en/glossary_before_b6consolidate.md`。
- 套用腳本：`batch6/consolidate_apply.py`（每次由備份重做，可重跑；改 json ＋ 同步改第六批工作檔，之後用「虛擬 build」逐條核對工作檔＝json）。改動機讀版：`batch6/_consol/changes.json`；掃描工具：`_consol/corpus.py`（全庫載入）、`scan.py`／`scan2.py`（同中文異譯，連 HTML／BBCode 去殼比對）、`g.py`（中英對照查詢）、`banned.py`（勿用詞）、`verify.py`（核對）。

## 核對結果（改完重跑）
- 每個改過嘅檔：條數同備份一樣、key 次序不變、0 空；改動條目佔位符（%s %d %.1f %% {x} \n）、HTML／BBCode 標籤同改前一致；第六批改動條目佔位符同中文原文次序一致（`_consol/verify.py`：BAD 0）。
- 譯者 check_p1..p6.py 重跑：errors 全部 0；warnings 同審稿交稿時一樣（p4 17、p5 49、p6 長度提示，全部屬拼接空格／長度，正常）。
- 工作檔同步：6 個 part 全部「work==json」（用 build.py 同一邏輯喺記憶體重建，唔寫檔），未同步 0 條 → 將來重跑 build.py 唔會蓋走統一改動。
- **亂葬崗 gycheck**（work_p4/gycheck.py）：28 碑文 × 46 碎片＝1288 對，**0 不符**，28 句英文碑文互不相同。依賴鎖「下一位＝Next, Please」（batch1）、「好評＝Reviews」（p6 main.gd:481）冇郁。
- 勿用詞全庫掃描（Living-World Patrol、Ghost in the Building、Haunted Floors、Hour of the Rat、Mobile Village、generic／common ghost、Lead Supervisor、Ghost Tide、Yin-Yang Border、Reputation、Fatty、Tamed、Forge、Feud、細楷 ghost power，加第五批勿用表）：殘留 0（Bryan 嘅 Bro、kopitiam 式保留詞屬容許）。

## 統籌清單（英）逐項
| 項目 | 結果 |
|---|---|
| "All" 同 "All\nItems" | 查 refs：main.gd:500 頂欄按鈕「全部\n資源」（AllResBtn，兩行）＝All⏎Items；store_view.gd:62 頁標題「全部資源」、p1 賣材料句「（全部資源）」、p2 教學「點頂欄「全部資源」」、第三批名片句，同一個掣 → 全部改 **All Items**。whatsapp／兵營／圖鑑 filter chip「全部」＝All 係另一個掣，照舊 |
| Living-World Sentry（batch1 都改） | batch1 names_item「陽間站崗」Living-World Patrol → Living-World Sentry；第六批審稿已改晒（p1／p3／p4／p5／p6）；全庫 Patrol 指站崗殘留 0。Patrol 只留畀巡陰／巡邏 |
| Back to the Living World（窄位 To the Living） | 標題／地標／按鈕全部 Back to the Living World；p6 sc_select.gd:86「出發，回陽間」Go: Back to… → Head Back to the Living World（同 p5 同一按鈕）；句子照用 the living world。冇遇到要縮 To the Living 嘅窄位 |
| Haunted Building | 全庫一致，舊譯殘留 0 |
| Ghost Power | 第六批已一致（窄位 GP 只喺 tower pill／juice／「建議鬼力」13px 限寬行）；第四批鬥嘴句 16 條細楷 ghost power → Ghost Power |
| 品級六階 | p3 已定 Common Soul／Spirit／Wraith／Ghost King／Nether Lord／Shadow Emperor＋Low/Mid/High；品＝tier（p2 審稿已改）。舊批冇品級名 |
| Confused／Charmed | 第六批已係；第三、五批 6 處「迷魂」charm → confusion／confused；glossary H4、J1 跟改 |
| 同音姓（英 Wong） | 冇郁，已交程序組（見下） |

## DECISIONS 36（英）逐項
| 項目 | 結果 |
|---|---|
| 「胖」＝龐總 | p1 審稿已改 Boss Pong；底本錯字交中文組 |
| Mae Nak 待機「摘芒果」 | p1 Reach for a Mango → **Reach for a Lime**；底本交中文組 |
| 亂葬崗依賴鎖 | Next, Please／Reviews 冇郁；gycheck 0 不符；寫入 glossary B／K1 |
| 鬼潮＝ghost wave | p3「迎戰鬼潮」Face the Ghost Tide → Face the Ghost Wave |
| 名聲＝Fame | p1 mk_fun_ui 兩條 Reputation → Fame |
| 移動村＝Moving Village | p2 8 條 Mobile Village → Moving Village（崗位「移動村開工」→ Moving Village Duty） |
| 雜鬼＝stray ghost | p1 5 條 generic ghost(s)、p3 3 條 common ghosts／Commons、p5 2 條 some random ghost → stray ghost；祭壇分頁「招雜鬼」＝Stray Ghosts |
| 帶隊主管＝Squad Leader | p6 3 條 Lead Supervisor(s)；batch2 任務「讓帶隊主管放 5 次技能」Team Lead → Squad Leader |
| 招降／收服＝Recruit | p1 Demon King Tamed、p2 subdue、p4 tamed／Tamed（4 條）、p6 win them over（3 條）→ recruit。tower.gd 鬼被道士收服＝subdued 係另一意思，照留；酒館「招」普通鬼改 Hire 避重字 |
| 陰陽交界 | 查證：**batch2 冇「陰陽交界」**，全庫只第六批有：Between Worlds 4 處（p1 地點名 landmark.gd／lb_run.gd、p3 三句）vs the Yin-Yang Border 2 處（p4 guide.gd 任務名同對白）→ 取全庫多數 **Between Worlds**（亦避開陰陽通關署＝Underworld Border Control）。p4 任務名改「Rescue Souls Between Worlds」、對白改「called "Between Worlds."」。日韓統籌亦係取多數 |
| 子時＝Witching Hour | p1 審稿已改 6 條；全庫 Hour of the Rat 0 |
| 壽包＝Longevity Buns | p5 審稿已改；p4 標籤 `<b>Buns</b>` → Longevity Buns、兩句 give them buns → longevity buns |
| 品級＝Tier | 已一致 |
| 三分／七分／十分 | p4 三分＝3 out of 10（已係）；p5 七分、十分（按鈕＋冼小姐回應句各 2 條）→ 7 out of 10／10 out of 10。Bryan 投籃浮字「三分！」＝Three!（籃球三分波）唔同嘢，照留 |

## 審稿「交統籌／跨 part」同其他跨 part 統一
- 孤魂：p1 用 stray soul(s)（同散魂 Stray Souls 撞）→ 跟全庫多數 **lost soul(s)**（batch1、batch2、第五批、p2 全部係 lost souls），p1 8 條。
- 畫大餅：p2 技能掣 Big Promises vs batch2 已審任務「Use Pie in the Sky 2 times on patrol」→ 掣改 **Pie in the Sky**（任務要引得返掣名；英文成語本身就係「畫大餅」）。58px 圓掣長度交程序組量。
- 冤家：p6 Feud／Feuds → Frenemies（同 p3、結局名）；p6「收服劇情・冤家」→ Recruitment Stories · Frenemies（同 p3）。
- 打造：p6 Forge（4 條）→ Craft（同 p4 裝備房同句）。
- 存在感不足：p4 標籤 Low Presence → **Presence Shortfall**（跟 glossary I3「存在感不足警告 Presence Shortfall Warning」、p6 同句）。
- 驚嚇值（KPI 計分句）：p4 Fright、p6 Scare value → **Scare Score**（指夜班結算 scare.gd:2061 嘅 Scare Score）；街道裝置屬性欄「驚嚇值」＝Scare 照留。
- 設備：p4 3 條 devices、p5 1 條 gear → prop(s)（同 p6 塔防；gear 留畀裝備）。
- 魔王：p3 overlords → Demon Kings。
- 鬼宅：p1 同句細楷 haunted house → Haunted House（建築名）。
- 主任＝Office Head（駐點）／Team Lead（職級）：同意 p2 審稿，保留兩套。
- 散魂＝Stray Souls：p2／p3 已一致。
- 魂魄作貨幣：p3「%s魂魄 +%d」souls → Souls（同 p2）。
- 審稿「建議」採納（見明細「建議」行）：p1 #1、2、3；p2 #3、4、5；p3 #1、2、3、4；p4 #1、2、4；p5 #7、8、9；p6 #1、9。
- 建議未採納：
  - p1 #4、5、6、7、9，p2 #1、2、8，p3 #5、6、7，p5 #1–5，p6 #8、10、12、13：屬程序組（量寬、整句模板、join、女主代名詞），列入下節。
  - p2 #6（陰兵句中大細楷）：介面標籤 Title Case、句中細楷混用屬可接受，唔逐條改。
  - p4 #3（Before the Ghost Festival）：phone.gd 時間標籤，原譯看得明，唔加長。p4 #5（{J} never worked as）：亂葬崗模板，屬依賴鎖範圍，等程序組定職業顯示表再執。
  - p5 #6（Not enough Yin）：HUD 短版保留。
  - p6 #11（Suggested Ghost Power）：查 tower.gd:2266 有 maxwidth (VW-56)/2、13px，全寫會爆，保留 GP。

## 交程序組（英文）
1. **亂葬崗（D34／D36，影響唯一解）**：同音姓（黃／王都係 Wong）要拆 key 或換拼法（建議亂葬崗專用 20 姓表，黃 Wong／王 Ong）；年齡 {d} 要專用表（twenties…eighties，唔好借 Two…Eight）；祭品 {off}、職業 {job} 要專用顯示表；graveyard.gd:648 全形「」、:681 `substr(0,1)+"家墳前"`、:777–779 `"・".join`＋`.replace("那座","")` 要英文模板；gy_panel.gd:231 同上。**改任何相關 key 必須重跑 batch6/work_p4/gycheck.py**。建議亂葬崗開獨立 context key，解除「下一位」「好評」依賴鎖。
2. 品級代碼：po_view.gd:256「%s品」、soul 相關「%s品・職級」用 PINS 原始中文字（凡／靈／煞／王），英文會出中文字 → 改用 `UP.pin_label()`／`pj_name()`。
3. 量寬：畫大餅（Pie in the Sky，pt_hud.gd:80 圓掣 58px）、頂欄 All⏎Items（49px）、汗／老（mk_fun_ui.gd:104–105）、ab_icon「鎖」Lock、scare「走」Run／「冰」ICE、#69 While You Were Away、派包子打發／下班回村按鈕。
4. 全形標點寫死：mk_fun_ui.gd:306 `_sn()`「：」、tower.gd:216「（」、tower 結算等 → 英文用 ": " ／ " ("。
5. 拼接改整句模板：各 part notes 列嘅清單（p1 47 條、p2 129 條碎片、p3 19 條、p4、p5、p6 334 條碎片）照交；另 p3 共用 key「嚇走」被 tower.gd:430 借用（"Scared 3rd Floor debt collector…"）要拆 key；sc_ops.gd「的手機／的電腦」改 `%s's Phone`；station.gd:365／561「趕走了！」拆 key；RNAME 冠詞；`"、".join` 英文用 ", "；p6「第 」＝#2 建議拆 `Tier {n}`。
6. 數字：views 萬→K 換算、kpi_ui.gd cn_num() 英文用阿拉伯數字。
7. 女主模式：p5 he/his／Young Master 等要換 she/her／Miss（D30）；p4 已改中性嘅兩句冇問題。
8. 照留中文（dict_key／internal_cmp／程式 ID）共 112 條（p1 35、p2 16、p3 21、p4 32、p6 8）：顯示層要映射；p6 internal_cmp 四條（閒著／等級／陰間日常／怕）會顯示，要處理。
9. Godot gs_panel.gd:30 名同句之間 pad_r 1，可能黐埋，實機睇。
10. 對白語言「中文」＝Mandarin（p6 #1279）：英文版會唔會顯示呢個切換，請確認。

## 交中文組
- vfx_cat.gd:46 `"who": "胖"` 應係龐總（D36）。
- Mae Nak 待機「伸手摘芒果」底本改「摘青檸」（D36；英文已用 Reach for a Lime）。另第四批 chatter 有幾句長手鬼「摘芒果」（b4 p1／p2／p3／p5，例 chatter.af88dcebd5、efe2496136、be013fd054、bb1dfbdaf6、af2373a4c8、b365a4b8ba），英文照底本 mango；如中文組判斷都係 Mae Nak 梗要改青檸，改咗英文一齊跟。
- p3 #639 同 #727 突破說明（★3 有冇主技升級）矛盾；rb.gd:703–706 仲係（佔位）對白。
- 粵「唔好報串」應係「報差」（第五批已交，重提）。

## glossary
- `en/glossary.md` 升 v7：新增 **K. 第六批（介面）**（K1 老闆／統籌定案、K2 系統建築介面），已廢譯法列「勿用」；B 表「好評」「全部資源」、H4 同 J1「迷魂」跟改。

## 改動明細
| 檔 | key | 舊 | 新 | 理由 |
|---|---|---|---|---|
| batch1 names_item | `陽間站崗` | Living-World Patrol | Living-World Sentry | D34 陽間站崗＝Living-World Sentry（batch1 一齊改） |
| ui_p6 | `ui.27ebe56f45` | Go: Back to the Living World | Head Back to the Living World | D34；同 p5 同一按鈕「出發，回陽間」統一（p5 審稿版） |
| batch4 chatter_p6 | `chatter.e5761f3f65` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.38e4946d1f` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.12b5884be7` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.949c94aada` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.ccc27fc249` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.ece5c73963` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.e6b9e3c812` | Ghost power that thin | Ghost Power that thin | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.f0bd29cba3` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.684f77740e` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.f3367484be` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.bf7f592f93` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.1c385f4924` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.8d1030ade0` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.2a2f90aaa4` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.a4339cc564` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch4 chatter_p6 | `chatter.72c243f431` | ghost power | Ghost Power | D34 鬼力＝Ghost Power（系統詞大寫） |
| batch5 data_p1 | `data.51c28cd5b1` | Fear Aura and charm | Fear Aura and confusion | D34 迷魂＝Confused（迷惑先係 Charmed） |
| batch5 data_p2 | `data.f549045b28` | can't be scared or charmed | can't be scared or confused | D34 迷魂＝Confused |
| batch5 data_p2 | `data.d911c9e845` | can't be scared or charmed | can't be scared or confused | D34 迷魂＝Confused |
| batch3 story_p3 | `story.d69bbb808f` | immune to charm | immune to confusion | D34 迷魂＝Confused |
| batch3 story_p3 | `story.9e1742052a` | immune to charm | immune to confusion | D34 迷魂＝Confused |
| batch3 story_pb | `story.704ca013b9` | immune to charm | immune to confusion | D34 迷魂＝Confused |
| ui_p3 | `ui.f00f3ecb24` | Face the Ghost Tide | Face the Ghost Wave | D36 鬼潮＝ghost wave（同 p1／p2） |
| ui_p1 | `ui.c43e00ca5f` | Reputation: %s | Fame: %s | D36 名聲＝Fame（跟 batch1 Fame Level、p2） |
| ui_p1 | `ui.3a645070f2` | Reputation up: %s | Fame up: %s | D36 名聲＝Fame |
| ui_p2 | `ui.f573773323` | Mobile Village | Moving Village | D36 移動村＝Moving Village |
| ui_p2 | `ui.6f0f59b1c6` | Mobile Village | Moving Village | D36 移動村＝Moving Village |
| ui_p2 | `ui.174b4a1239` | Mobile Village | Moving Village | D36 移動村＝Moving Village |
| ui_p2 | `ui.a9dc4b2638` | Mobile Village | Moving Village | D36 移動村＝Moving Village |
| ui_p2 | `ui.df613313ee` | Mobile Village | Moving Village | D36 移動村＝Moving Village |
| ui_p2 | `ui.67d01015d2` | Mobile Village | Moving Village | D36 移動村＝Moving Village |
| ui_p2 | `ui.c060dad701` | Mobile Village | Moving Village | D36 移動村＝Moving Village |
| ui_p2 | `ui.92d3dd31b8` | Working the Mobile Village | Moving Village Duty | D36＋p2 審稿建議 5（崗位名做標籤） |
| ui_p1 | `ui.c5f7536513` | generic ghosts | stray ghosts | D36 雜鬼＝stray ghost |
| ui_p1 | `ui.65b111d361` | generic ghosts | stray ghosts | D36 雜鬼＝stray ghost |
| ui_p1 | `ui.8c2ca73310` | generic ghosts | stray ghosts | D36 雜鬼＝stray ghost |
| ui_p1 | `ui.ffa5c44cb8` | generic ghosts | stray ghosts | D36 雜鬼＝stray ghost |
| ui_p1 | `ui.1427943507` | generic ghost | stray ghost | D36 雜鬼＝stray ghost |
| ui_p3 | `ui.8eeb383ba0` | summon common ghosts | summon stray ghosts | D36 雜鬼＝stray ghost |
| ui_p3 | `ui.46c656fb33` | Common ghost slots | Stray ghost slots | D36 雜鬼＝stray ghost（同 p2／p4／p6 名額句） |
| ui_p3 | `ui.6d6a35b1e6` | Commons | Stray Ghosts | D36 雜鬼＝stray ghost（祭壇分頁「招雜鬼」；Breakthrough 同長，放得落） |
| ui_p5 | `ui.b8a488b69f` | (some random ghost) | (a stray ghost) | D36 雜鬼＝stray ghost |
| ui_p5 | `ui.362050ed9f` | (some random ghost) | (a stray ghost) | D36 雜鬼＝stray ghost |
| ui_p1 | `ui.ffa5c44cb8` | recruit stray souls | recruit lost souls | 孤魂＝lost soul（batch1／2／5、p2 全部；Stray Souls 係散魂） |
| ui_p1 | `ui.ccd6134f22` | No stray souls | No lost souls | 孤魂＝lost soul |
| ui_p1 | `ui.fd69039e1a` | Stray souls stole | Lost souls stole | 孤魂＝lost soul |
| ui_p1 | `ui.6820278dd0` | stray souls steal | lost souls steal | 孤魂＝lost soul |
| ui_p1 | `ui.b36356b81f` | Stray Soul | Lost Soul | 孤魂＝lost soul |
| ui_p1 | `ui.2349bd7fc0` | A stray soul | A lost soul | 孤魂＝lost soul |
| ui_p1 | `ui.b6aeed43c9` | Stray souls stole | Lost souls stole | 孤魂＝lost soul |
| ui_p1 | `ui.7c9aed25eb` | block stray souls | block lost souls | 孤魂＝lost soul |
| ui_p6 | `ui.ad62dea06f` | Lead Supervisor | Squad Leader | D36 帶隊主管＝Squad Leader（同 p4） |
| ui_p6 | `ui.f7fa873113` | Lead Supervisors | Squad Leaders | D36 帶隊主管＝Squad Leader |
| ui_p6 | `ui.e6b331c409` | Pick lead supervisors (up to 3). Supervisors don't | Pick Squad Leaders (up to 3). Leaders don't | D36 帶隊主管＝Squad Leader |
| batch2 quest | `quest.6a6ad8416e` | Team Lead | Squad Leader | D36 帶隊主管＝Squad Leader（Team Lead 係職級，避撞） |
| ui_p1 | `ui.1a3ee53e19` | Demon King Tamed | Demon King Recruited | D36 收服＝Recruit |
| ui_p2 | `ui.bc0234f007` | Recruit a regular ghost at the Tavern, or subdue a Famous Ghost | Hire a regular ghost at the Tavern, or recruit a Famous Ghost | D36 招降＝Recruit（酒館「招」改 Hire 避重字） |
| ui_p4 | `ui.7e55ed07c9` | %d/%d tamed. Untamed ghosts | %d/%d recruited. Unrecruited ghosts | D36 收服＝Recruit |
| ui_p4 | `ui.8129ebcdbe` | Tamed | Recruited | D36 收服＝Recruit |
| ui_p4 | `ui.f4a8fbcf9f` | Beat one to tame it. | Beat one to recruit it. | D36 收服＝Recruit |
| ui_p4 | `ui.eb046e3e75` | Beat Them to Tame Them | Beat Them to Recruit Them | D36 收服＝Recruit |
| ui_p4 | `ui.eb046e3e75` | Tamed ghosts can be fought again | Recruited ghosts can be fought again | D36 收服＝Recruit |
| ui_p6 | `ui.db4cba6a10` | Beat them to win them over. | Beat them to recruit them. | D36 收服＝Recruit |
| ui_p6 | `ui.b7a9483cb9` | Beat them to win them over. | Beat them to recruit them. | D36 收服＝Recruit |
| ui_p6 | `ui.7d9b16e024` | Wild Ghosts About · Win to Recruit | Wild Ghosts Sighted · Beat Them to Recruit Them | 同 p4 同句（野鬼出沒＝Wild Ghosts Sighted） |
| ui_p4 | `ui.0288337cd8` | "the Yin-Yang Border." | "Between Worlds." | D36 陰陽交界統一 Between Worlds（全庫 4:2） |
| ui_p4 | `ui.098626ba6a` | Rescue Souls at the Yin-Yang Border | Rescue Souls Between Worlds | D36 陰陽交界＝Between Worlds |
| ui_p4 | `ui.96905e4cae` | <b>Buns</b> | <b>Longevity Buns</b> | D36 壽包＝Longevity Buns |
| ui_p4 | `ui.a4fd143445` | give them buns | give them longevity buns | D36 壽包 |
| ui_p4 | `ui.9edf3ecef7` | give them buns | give them longevity buns | D36 壽包 |
| ui_p5 | `ui.0ab286a0dc` | Seven | 7 out of 10 | D36 七分＝7 out of 10（跟 p4 三分） |
| ui_p5 | `ui.f9ebb5500f` | Seven. Standard. | 7 out of 10. Standard. | D36 |
| ui_p5 | `ui.9dcb6ec62c` | Ten | 10 out of 10 | D36 十分＝10 out of 10 |
| ui_p5 | `ui.3517d99add` | Ten? Very suspicious. | 10 out of 10? Very suspicious. | D36 |
| ui_p1 | `ui.016c36c105` | Reach for a Mango | Reach for a Lime | D36／D5／D18 Mae Nak 待機用青檸（中文底本交中文組改） |
| ui_p1 | `ui.5cd0f50fef` | All | All Items | 全部資源：頁標題同頂欄按鈕（All⏎Items）一致 |
| ui_p1 | `ui.f44b215ecc` | (All) | (All Items) | 同上 |
| ui_p2 | `ui.c73530c563` | tap "All" in the top bar | tap "All Items" in the top bar | 教學引用按鈕名要同按鈕一致 |
| batch3 story_p2 | `story.ae73e3b53d` | Tap "All" in the top bar | Tap "All Items" in the top bar | 同上（第三批同句） |
| ui_p2 | `ui.dc04d7bab5` | Big Promises | Pie in the Sky | 第二批任務「Use Pie in the Sky 2 times」引用呢個技能掣，要同名（畫大餅＝pie in the sky 英文原生成語） |
| ui_p3 | `ui.6dbd63736e` | wild bosses, overlords and | wild bosses, Demon Kings and | 魔王＝Demon King（p1／p2／b5p1） |
| ui_p6 | `ui.811c5822f7` | Feud: %s (%s) | Frenemies: %s (%s) | 冤家＝Frenemies（同 p3 同句、結局名） |
| ui_p6 | `ui.65ad8f32ce` | Recruitment Scenes · Feuds | Recruitment Stories · Frenemies | 同 p3 同句 |
| ui_p6 | `ui.935f99034b` | Forge | Craft | 打造＝Craft（同 p4 裝備房同句） |
| ui_p6 | `ui.7463b7b898` | Forge one below. | Craft some below. | 同 p4 同句 |
| ui_p6 | `ui.934186a245` | Forged with | Crafted with | 同 p4 同句 |
| ui_p6 | `ui.49af5bcacf` | Forged | Crafted | 打造＝Craft |
| ui_p4 | `ui.40dc7644f3` | Low Presence | Presence Shortfall | 存在感不足＝Presence Shortfall（跟 glossary I3「存在感不足警告 Presence Shortfall Warning」、p6 同句） |
| ui_p4 | `ui.1c792dcd56` | scoring any Fright earns 5 | any Scare Score earns 5 | KPI 句「驚嚇值」指夜班結算 Scare Score（p5 scare.gd:2061） |
| ui_p6 | `ui.d4fb9cbb51` | 5 pts for any Scare value | 5 pts for any Scare Score | 同上 |
| ui_p4 | `ui.a3e105c7ab` | they can boost devices too | they can boost props too | 設備＝prop（p6 塔防全部 prop） |
| ui_p4 | `ui.c05ca3f8ee` | can boost devices | can boost props | 設備＝prop |
| ui_p4 | `ui.fba33ec20d` | shut down your devices | shut down your props | 設備＝prop |
| ui_p5 | `ui.a63eafcac5` | a different type of gear! | a different type of prop! | 設備＝prop（gear 係裝備） |
| ui_p1 | `ui.f25d2eb110` | the haunted house's level | the Haunted House's level | p1 建議 1（建築名 Haunted House，同句同 batch1／2） |
| ui_p1 | `ui.dadc6ac4db` | Loves pulling faces itself | They love pulling faces themselves | p1 建議 2 |
| ui_p1 | `ui.7dd060f33c` | Fork Back-Scratch | Trident Back-Scratch | p1 建議 3（描述講明係鋼叉） |
| ui_p2 | `ui.791fb5cc05` | on duty personally. | on duty in person. | p2 建議 3 |
| ui_p2 | `ui.5698fa8a04` | Leader %s Souls +%d (%s)%s | Leader %s: Souls +%d (%s)%s | p2 建議 4（避免 Leader X 似名） |
| ui_p3 | `ui.6ac02348c9` | %s souls +%d | %s Souls +%d | p2 建議 7：魂魄作貨幣名大寫 Souls |
| ui_p3 | `ui.7ed9efbb27` | Repel Evil Ghosts | Intercept Evil Ghosts | p3 建議 1（同行動標籤「迎擊」Intercept） |
| ui_p3 | `ui.1f14370221` | United against a common foe: | United Front: | p3 建議 2（同仇敵愾＝United Front） |
| ui_p3 | `ui.108bdd23c8` | United front | United Front | p3 建議 2 |
| ui_p3 | `ui.c7dd505030` | on campaigns | in battle | p3 建議 3 |
| ui_p3 | `ui.cca5164e14` | Thinks a Ji is coming for it | Thinks the ghost of a ghost is coming for it | p3 建議 4（聻＝The Ghost of a Dead Ghost，G3） |
| ui_p4 | `ui.c97f384c54` | Bets are placed, hands off~ | No more bets~ | p4 建議 1 |
| ui_p4 | `ui.df6731e1f2` | on Patrol | on Night Watch | p4 建議 2（避同夜班巡陰 Night Patrol 混） |
| ui_p4 | `ui.8e0426476f` | on Patrol | on Night Watch | p4 建議 2 |
| ui_p4 | `ui.6c06f88d6f` | In human words, please. | Say it like a human, please. | p4 建議 4 |
| ui_p5 | `ui.2d13fcb623` | (Only one laughing) | (The only one laughing) | p5 建議 7 |
| ui_p5 | `ui.0acb27bea2` | Yin and yang are separate. Begone! | The living and the dead don't mix. Begone! | p5 建議 8 |
| ui_p5 | `ui.b2530887fb` | Foul creature, go back quietly! | Back where you belong, foul creature! | p5 建議 8 |
| ui_p5 | `ui.b1cde161b8` | Foul creature, go back quietly! | Back where you belong, foul creature! | p5 建議 8（普通話版同步） |
| ui_p5 | `ui.2d2f2f18c9` | Places I pass by usually get a few layoffs on the way. | I usually lay off a few people while I'm at it. | p5 建議 9 |
| ui_p6 | `ui.7a0739c8ab` | Compass guard nerve -1 | Compass Guard: nerve -1 | p6 建議 1（窄位保留短版，大寫） |
| ui_p6 | `ui.99412dc6e5` | the Group Chairman | the Chairman | p6 建議 9（H1 主席＝the Chairman） |
| ui_p6 | `ui.32a03020da` | the Group Chairman | the Chairman | p6 建議 9 |
