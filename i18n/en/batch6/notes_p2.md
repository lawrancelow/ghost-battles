# 英文第六批（介面 ui）part 2 譯者筆記 — 2026-12-02

範圍：`batch6/in_2.json` 1217 條（market/mk_ops_ui、militia、minis、offer、onboard、outpost/*、patrol、post、quest、raid、rebuild）。
輸出：`en/batch6/ui_p2.json`（1217 條）；工作檔 `en/batch6/work_p2/`（chunks/*.tsv 按序號、build.py 合併、dump.py／g.py 查字）；核對腳本 `en/batch6/check_p2.py`。
全程冇用 Fable、冇 git commit、冇郁其他 part。

## 核對結果
- 條數 1217＝1217；0 漏 0 空。
- 佔位符（%s/%d/%.1f/%.2f/%%）逐條同序一致；[b]/[color]/<b> 標籤一致；\n 數目一致。
- CJK 殘留：只有 16 條 dict_key（照留中文，見下）。
- 非 ASCII：只用 — ·，以及原文本身已有嘅符號（★ ▼ ▲ ■）。→ 一律寫 ->，× 一律寫 x，° 寫 degrees，− 寫 -（跟 style §6、第五批做法）。

## 新定介面詞（glossary 未有，由我定，請統籌補入 glossary／同其他 part 對齊）
| 中文 | 英文 | 備註 |
|---|---|---|
| 名聲（市集） | Fame | 跟 batch1「名聲等級 Fame Level」 |
| 影響力 | Influence | 第四批 CONSOLIDATE 建議 |
| 移動村 | Mobile Village | 專名大寫 |
| 營地／後院 | Camp／Backyard | 專名大寫 |
| 台／生產台 | station | 「開新檔」New Stall Open |
| 出擊（按鈕） | Sortie | 出擊兵力＝Sortie Power |
| 親手做／派人（按鈕） | Make by Hand／Assign | onboarding 教學句引用按鈕名，按鈕所在 part 請跟 |
| 開墾 | Clear Land（狀態 Not cleared） | |
| 生產鏈／原料／半成品／頂級貨 | Production Chain／Raw Materials／Semi-Finished／Top-Tier Goods | 一級原料＝Tier 1 Raw Material（G1） |
| 店員／夥計 | Clerk／Crew | 櫃檯＝Counter；巡邏＝Patrol；巡邏鬼＝Patrol Ghost |
| 主貨／副貨；智能補貨 | Main／Side goods；Smart Restock | |
| 招牌菜；大單；領班 | Signature Dish；Big order；Foreman | 銅／銀／金牌＝Bronze／Silver／Gold |
| 夜潮／陰潮入夜 | night rush／Yin Tide at Night | |
| 走數鬼／賴帳鬼 | Dine-and-Dasher | |
| 義勇軍 | Militia（tag）／militia volunteer | 跟 b2 volunteer militia |
| 遊魂兵 | Wandering Soul troops | J2 |
| 鬼潮；鬼力；新手保護 | ghost wave；Ghost Power；Newbie protection | |
| 駐點辦事處；主任；反撲 | Field Office；Office Head；Counterattack | 主任唔用 Chief（撞 Village Chief）、唔用 Manager（撞職級） |
| 魂魄（貨幣）；散魂 | Souls；Stray Souls | **散魂同 part 3 soul_ui.gd 分頁名要對齊**（我暫定 Stray Souls） |
| 巡陰：部門／地頭／地頭王／秘境／暗路／殘頁／地標 | Department／Turf／Turf Boss／Hidden Realm／Secret Path／Lost Pages／Landmark | 地頭王跟 b5 turf boss |
| 大王／小王／守寶鬼／釘子戶 | Big Boss／Little Boss／Treasure Guardian／Holdout | |
| 撤離點；陰間地鐵站／電話亭／茶水間 | Exit Point；Underworld Subway Station／Phone Booth／Pantry | 茶水間＝Pantry（b1） |
| 扣押室；通宵加班房；實習鬼 | Detention Room；All-Nighter Overtime Room；intern ghost | |
| 區域總監／部門主管 | Regional Director／Department Head | |
| 過勞（巡陰數值）；執念（貨幣） | Burnout；Obsession | |
| 畫大餅（技能鍵） | Big Promises | 「畫大餅」＝空口承諾，三句台詞都係假承諾＋（應該）（我估）（未批） |
| 收編 | Recruit | b5 |
| 燒貨單；冥牌坊・貨倉 | Burn Order；Ghostique · Stockroom | b3 |
| 靚姨／林師傅／阿Ken 媽／紙紮舖老闆 | Auntie Leng／Master Lam／Ah Ken's Mom／Paper Shop Owner | 粵拼 |
| 村史館 | Village Museum | |
| 自由經營；交考核；全勤 | Free Play；Submit Inspection；Perfect Attendance | |
| 亂葬崗・第 N 夜；送他們安息；規矩；收場 | Mass Graves · Night N；Lay Them to Rest；Rules；Wrap Up | 亂葬崗＝Mass Graves（b1） |
| 惡鬼嘍囉（軍團敵兵名） | Evil Ghost Minion | |

## 換梗／難處理
- 嗶——！（巡邏鬼追賊）＝TWEEEET—!（哨子聲）。
- 「乖～」（捉到）＝Behave~（避開 Good boy 性別）。
- 嘻嘻（含 Pontianak 用）＝Hee hee，同 glossary Hee hee hee 一致。
- 紅中＝the Red Dragon（麻將通行英文）；杯底「孟」字＝The name "Meng"（字型唔顯示中文，改寫名字）；「落魄村」三個字＝It says "Rockbottom Village"。
- 倀鬼類「好」照常；阿福吹冷氣句、紙紮舖老闆「下面叫我買」保留雙關（they told me to, from down there）。
- 雜鬼名額＝stray ghost slots（b5）。

## 內部鍵（dict_key，照留中文，16 條）
#134 靚姨、#135 林師傅（offer_jobs.gd:163 SPK 表）；#1102–#1115 窰工鬼、收據鬼、擺渡鬼、割膠鬼、漁夫鬼、苦力鬼、宵夜檔老闆、售票員鬼、客棧掌櫃鬼、榴槤鬼、婆婆鬼、伯伯鬼、總部員工鬼、投胎辦職員（qx_impl.gd:26 SPK 表）。顯示名由程序組映射。

## 拼接碎片（concat_fragment 129 條）
全部照碎片譯，並按程序拼法調好空格（例：「　未開放」＝" · Not open yet"、「家墳前」＝" family grave"、「 入部門」＝" joins the department"、「實習」＝"Intern "、「夜冷村」＝"Bargain Bin Village "、「媽媽燒來的禮物：」＝"A gift Mom burned for you: "、「材料和冥幣全部保留。」尾加空格）。佔位符次序全部同原句一致（有幾句英文要改句式先保到次序，例 #1153 "From the %s, a band of %s..."、#1084、#1073）。

## 建議改整句模板（交程序組）
A. **先 % 後 L()／T()，查表一定失敗**（字串已格式化先查，英文永遠唔會出）：
- minis/gy_panel.gd:191 `L("亂葬崗・第 %d 夜" % _night())`、:198 `L("送他們安息（差 %d）" % unplaced)` → 改 `L("…%d…") % n`。
- outpost/mv_bridge.gd:115、:118（`T("…%s…" % nm, …)`）、:234、:235、:242、:244（`T("…%d…" % n, …)`）→ 同上。
- patrol/pt_run.gd:1150、:1160、:1211、:1247、:446/447、:771、:780；offer/offer_jobs.gd:139、:157/158、:186、:193、:194、:200、:201、:205、:213、:90（`"…%s…" % x` 放入 T([...]) 陣列）→ 改成先查表再 %。
B. **完全冇包 L()／T() 嘅寫死中文**（英文版會直接顯示中文）：patrol/pt_hud.gd（:80、:81、:190、:211、:218–223、:264–272、:293–303、:420、:424）、patrol/pt_run.gd（:417–418、:437–439、:458、:575–587、:619–657、:770、:793、:944、:1081–1160、:1199–1221、:1229、:1246、:1281–1394、:1824、:1908、:2019–2034）、outpost/mv_scene_stub.gd（:109–149）、outpost/mv_motion.gd 語氣詞（:290–854）、onboard/ob.gd:57–94 任務 text／note、quest/qx_impl.gd:201–608 多處、militia/ml_data.gd:411 敵兵名「惡鬼嘍囉」。
C. **拼接語序／內容唔通**：
- minis/gy_panel.gd:231 `name.substr(0,1) + "家墳前"`：英文會變「C family grave」。建議模板 `L("%s family grave")`，傳完整姓（或英文直接用 "The %s family grave"）。
- native/scare.gd:760 `name + "冷卻中"`：同 mv_scene.gd:1842 共用同一 key（獨立句「Cooling down」）。建議 scare 另開模板 `"%s is cooling down"`。
- patrol/pt_run.gd:1394 `CN[ci + 1]` 係中文數字，英文要改阿拉伯數字（"Zone %s"）。
- patrol/pt_run.gd:439 `"%s箱" % ("紫"/"藍")`：顏色字要另外查表（Purple／Blue）。
- outpost/chain_bld.gd:241–242 `["力","智","武"][i]` 要經 L()（Strength／Intelligence／Might，J1）。
- patrol/pt_run.gd:1155 `g.q`（品級字）要經查表。
- outpost/mv_bridge.gd:216 `.replace("營地建造","建造")…`、onboard/ob.gd:94 `.replace("；出村門外的過勞鬼市集開放了","")`：對已翻譯字串做中文 replace 會失效。我已將英文碎片寫成可對應嘅子串（#283＝#282 句尾；#424 含 " (Camp Joss Furnace)"；#418/419 以 "Build at Camp" 開頭），但建議改成按 key 判斷，唔好靠字串 replace。
- onboard/ob.gd:269 `begins_with("第一夜")` 判斷劇本標題：請用 id 判斷，唔好用顯示文字。
D. **女主模式**：offer_jobs.gd:157/158、:213 同 militia/ml_data.gd:438 小紙台詞寫死「少爺」→ 英文 Young Master；女主版要換 Miss（D30）。outpost/ctl_ui.gd:161 已用 DB.N()，英文句冇用代名詞。
E. work_anim.gd 工具「刃口」說明（#784–#859，含「原圖…轉 90°」）似美術／程式備註，照譯；請確認唔顯示，如唔顯示可唔抽。market/mk_ops_ui.gd:573–590、mk_ui.gd:15–19 版面自檢訊息同 ghost_intro.gd:55–64（冇 Main／標題／載入…）屬除錯字串，照譯。

## 要拍板／對齊
1. 散魂 Stray Souls：要同 part 3（soul_ui.gd 分頁「散魂」）統一。
2. 主任＝Office Head（避開 Chief／Manager），如統籌有更好叫法請一齊改。
3. 「全部資源」頂欄按鈕跟 glossary 暫用 "All"（#208 教學句引用）——程序組量寬後如改，教學句要同步。
