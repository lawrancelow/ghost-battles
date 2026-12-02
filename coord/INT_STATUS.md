# 整合線狀態
## 17:55
**兩條整合分支**
- `int-prestall`（村子六線）HEAD 390a57b4：fix56 ca4df0a5、juice 844b0c6b、vil2 a37df076、kpi 88628d33、opening 3932109e、cgmotion c66eb6cf。之後各線無新提交。
- `int-all`（村子＋野外，之後加市集）HEAD b243d12f：再合 wild d602ab25（無衝突）。工作目錄 /home/claude/wt/int2。market、market-m2 等 READY 登記。
**int-prestall 測試（進行中，匯入 SCRIPT ERROR 0）**
| 測試 | 過／敗 |
|---|---|
| prestall_flow 走查 | 23/0 |
| p56_test | 58/0 |
| opening_test | 91/0 |
| rebuild_test | 48/0 |
| rebuild2_test | 219/0 |
| tavern_test | 46/0 |
| kpi_test | 61/0 |
| juice_test | 40/0 |
| cgmotion logic | 79/0 |
| 其餘（wide、flat、textfit、rv_clear、kpi 頭像、fogfix、paddyfix、onboard、qaudit）| 排著跑 |
**擋上線／要統籌知道**
1. 「待審」角標還有 8 張：cg_road、cg_office、cg_b2_soup、cg_exile、cg_note、cg_road_f、cg_joss_ruin、cg_tavern（男主）。其中 cg_road／cg_road_f／cg_note／cg_joss_ruin 還沒畫；cg_office／cg_exile／cg_tavern 等牌匾疊字接入；cg_b2_soup 沒有第二輪選用記錄。上線前要嘛接定稿圖、要嘛決定未定稿的幕不顯示插圖（不能帶「待審」字樣上線）。
2. wild 線已把王／煞融合消耗開了（fuse_k_on true），老闆只說「調高」、還沒看過數字。
3. gbslot 第 2 格曾被殘留 adb 行程佔住約 30 分鐘（已修）；整合線現在用 GB_PRIO=1 插隊佔 1 格連續跑，另一格留給各線短測試。
4. 合併風險（已試算）：market 只有 spr_manifest 衝突；market-m2 只有 kpi 頭像 .import 與 manifest（機械可解）。
## 18:15
- `int-all` HEAD d37e2cf5：已合 wild d602ab25、market c3690853（衝突只有 raid.tname 與 manifest，已解）。market-m2 未登記可合。
- int-prestall 追加結果：cgmotion wide 22/0、flat 80/0、textfit 22/0、kpi 頭像 6/0、fogfix 73/0；**rv_clear 3/1**（失敗項：`build.py --force` 重跑會把 stall_hook 塞回章節開場 stall_in_intro=1——是 opening 線的劇本生成腳本問題，不影響執行中的遊戲，但誰重跑 build.py 就會壞；轉 opening 線）。paddyfix、onboard、qaudit 還在跑。
- 章節鎖（靜態檢查）：市集新增內容只有第 1–2 章 8 樣副貨（market_goods_live.json 的 ci 只有 0、1）；45 個新攤（market_new_stalls.json）沒有併入；第 3–6 章只有原有攤位與原有美術 → 沒有未審內容外露。實機檢查待 int-all 測試鏈。
- **要統籌定**：market 線放進遊戲的街景橫幅有 mk_bn_cloth、mk_bn_acc（衣街、飾品街）——這兩條街老闆第四輪是「要改」，暖棕調色版他還沒確認；mk_bn_food／gate／lux／weapon 若用的是暖棕調色版，同樣未經確認。上線前要老闆點頭或改回不顯示。
## 18:32
- **`int-all` HEAD e581c496＝今晚上線候選**：村子六線＋wild d602ab25＋market c3690853＋market-m2 4b19bbc1＋cgmotion 3b4f8a81（全部無代碼衝突，只有 manifest 取聯集；清單內圖片檔全部存在）。等 opening 登記可合再合一次。
- int-prestall（村子）關鍵測試全過：flow 23/0、p56 58/0、opening 91/0、rebuild 48/0、rebuild2 219/0、tavern 46/0、kpi 61/0、juice 40/0、cgm 79/0＋wide 22/0＋flat 80/0、textfit 22/0、kpi 頭像 6/0、fogfix 73/0、paddyfix 28/0、onboard 115/0；rv_clear 3/1（opening 線修）；qaudit 跑緊。
- 接著：int-all 測試鏈（匯入→flow→post→market→m2→出擊／襲擾／魂魄回歸→村子各測試→截圖→textfit→加班平衡）→ 舊存檔升級 → 打包自檢。
## 18:20（整合線接手，上一任 18:10 因伺服器進程重啟中斷）
- int-prestall（村子六線，HEAD 390a57b4）測試鏈 A 全部跑完：qaudit 46/0（退出時有一次「corrupted double-linked list／Aborted」，發生在結果輸出之後，屬關閉時崩潰，待觀察是否重現）、onboard 115/0，其餘同 18:32 段；只有 rv_clear 3/1（等 opening 線）。
- int-all（HEAD e581c496，今晚上線候選）測試鏈 B 18:19 開始：截圖類先跑（opening→rebuild→kpi→市集介面→M2→野外），截圖即時存到 /home/claude/meeting/int/raw/，之後邏輯與長測試（market、m2、sortie、raid、soul、p56、rebuild2、juice、tavern、cgmotion、textfit、rv_clear、fogfix、paddyfix、加班平衡、onboard、qaudit）。結果在 /tmp/int_chainB.res。
- 之後：舊存檔升級（/tmp/inttools/upg_chain.sh，已改成對 int-all）→ 打包自檢。
- wt/int 有 26 個未追蹤的 cg_*.webp.import（匯入產生），處理中。
## 18:36
- **走查總覽第一版已出**：/home/claude/meeting/int/flow_overview.jpg（meeting-assets 已推）。全部是 int-all e581c496 的實機截圖：男主開場 6 幕、女主開場 6 幕、荒村重建與 KPI 8 格、市集食街 8 格、市集第二階段 8 格、野外第 1 章 8 格。注意：開場各幕仍帶「待審」角標（opening 線的定稿圖與 rv 清零還沒合進來），這版不能當上線版給老闆點頭，只能看整體；酒館、化寶爐沒有截到（沒有現成截圖腳本）。
- int-all 測試鏈 B（截圖段）：匯入 SCRIPT ERROR 0；opening 91/0、rebuild 48/0、market_ui_shots 1/0、m2_shots 16/0、post 99/0；**kpi 58/3**——三項都是市集加了甄好賣閘門造成的：①②測試寫死 6 個閘門／每位考核官 5 種場景，已改測試（村子六關照驗）；③甄好賣沒有「賄賂失敗」「被抓包」台詞，缺場景時不播、不出錯，已記 SPRINT_TODO（文案＋市集線補）。kpi_test 待重跑。
- **畫面問題（要市集線／野外線看）**：野外截圖 post/16_map_overview.png 裡，市集區有 4 個純黑方塊（3 個橫的在攤位下方、1 個直的在攤位旁），像是貼圖缺失或樣式沒套上；市集自己的截圖（mk/s01）沒有這個問題。出現條件：post_test 的存檔狀態（主公 5 級、市集攤位部分上鎖）＋地圖縮小顯示。這種黑塊不能上線，需要查。
## 18:48
- int-all 再合 fix56 0c8750ec（民宅成本 36；data.json 用 JSON 三方合併，只取 BUILDINGS 改動）與 vil2 6655acb2（木牌移位、主角換名）→ HEAD 86a61c99，已推。
- 舊 HEAD（e581c496）測試鏈 B 跑到一半的結果：flow 23/0、market 138/0、m2 141/0、sortie 45/0、raid 91/0、soul 75/0、soul2 74/0、rebuild2 219/0；**p56 56/2**（任務條缺棺材板短句沒出，任務條顯示成「砍倒 3 棵槐樹」——疑似和市集／野外合併後任務狀態有關；fix56 新提交已改測試，合併後重跑再判斷）。
- 新 HEAD 完整測試鏈 C 18:47 開始（結果 /tmp/int_chainC.res）：p56→kpi→flow→opening→rebuild→rebuild2→market→m2→post→sortie→raid→soul→soul2→juice→tavern→cgmotion×3→textfit→rv_clear→kpi 頭像→fogfix→paddyfix→onboard→加班平衡→qaudit。之後舊存檔升級、打包自檢。
- 未登記可合但已有新提交的分支（等接手人登記）：opening（4 個提交）、market（2）、market-m2（4）、wild（1）、cgmotion（2）。
## 19:02
- int-all HEAD 8412fd44（已推）：再合 wild f884381e（反撲與駐點卡的畫面修正）＋market-m2 9b34c43e（含 M1-8；市集開放第 1–3 章，第 4–6 章鎖）。只有 manifest 衝突，取聯集，清單內檔案齊。
- 上一個 HEAD（86a61c99）鏈 C 跑到一半：kpi 61/0（測試已對齊甄好賣）、flow 23/0、opening 91/0、rebuild 48/0、rebuild2 219/0、market 138/0、post 99/0、sortie 45/0、raid 91/0、soul 75/0、soul2 74/0；**p56 65/1**（任務條排版首輪高度未穩定就驗——同一段文字第二輪通過，判斷是測試時序，已改成等版面穩定再驗，待重跑確認）；**m2 140/1**（「熟客標記：未夠 5 次不顯示名」，之前 141/0，新 HEAD 重跑確認是否偶發）。
- 新 HEAD 鏈 C 19:01 重啟；跑完自動接鏈 D：p56 重跑→補丁 55 舊存檔升級→打包 /tmp/new57→打包版自檢＋一條龍→補丁 56 候選到 /tmp/patch_cand/。
- 仍未登記：opening（rv 清零與牌匾疊字——**這是唯一明確擋上線的項**）、cgmotion 新提交。
## 19:24
- **int-all HEAD efa34d35（已推）＝今晚上線候選**：再合 opening d9502509（全部劇情插圖定稿、**rv 清零＝0**、牌匾與便條疊字、對話框自動分頁、build.py 修正）。story_cg.gd 取 opening 版（寬框＋後備動態＋牌匾疊字都在），manifest 聯集。
- 上一個 HEAD（8412fd44）鏈 C 結果：p56 66/0（測試改為量版面時暫停遊戲計時；判斷原先失敗是測試與整合版頻繁 refresh 互相蓋字，不是任務條真的切字）、kpi 61/0、flow 23/0、opening 91/0、rebuild 48/0、rebuild2 219/0、market 143/0、m2 141/0（上次那 1 項沒重現）、post 99/0、sortie 45/0、raid 91/0、soul 75/0、soul2 74/0。
- 新 HEAD 鏈 C 19:24 重啟（含截圖與走查總覽重出）；跑完自動接鏈 D（舊存檔升級→打包→打包版自檢＋一條龍→補丁 56 候選）。
- 目前已含：fix56 0c8750ec、juice、vil2 6655acb2、kpi、opening d9502509、cgmotion 3b4f8a81、wild f884381e、market-m2 9b34c43e（含 M1-8）。
## 19:50（整合線第三任接手；第二任 19:27 中斷）
- int-all HEAD 更新：再合 cgmotion d77df186（B2 新角色表、龐總巡村分層、黃泉路／化寶爐廢墟後備動態；無衝突）。現含 fix56 0c8750ec、juice、vil2 6655acb2、kpi、opening d9502509、cgmotion d77df186、wild f884381e、market-m2 9b34c43e。kpi-cg 分支有 19:30 的 WIP（496c9107）但未登記，未合。
- **黑方塊根因找到並已修**（game/outpost/mv_bake.gd，屬既有效能代碼，不是市集／野外新代碼）：市集名牌烘成圖時，鏡頭拉遠到倍率 <約 0.7（實測 0.5、0.64 中，0.86 正常）烘出來整塊實心黑，還會蓋住旁邊的上鎖攤位；逐格畫正常。改成倍率 <0.8 一律逐格畫。回歸測試 tools/tests/mvbake_zoom_test.gd 已排隊，未跑。注意：這段烘圖代碼早於今天，線上版本拉遠鏡頭可能本來就有這個問題。
- 測試鏈改成兩段並行佔兩格：/tmp/int_c1.res（截圖段：p56、kpi、flow、opening、rebuild、rebuild2、post、市集截圖、M2 截圖、拼總覽、kpi 頭像、寬框）、/tmp/int_c2.res（邏輯與長測試：market、m2、sortie、raid、soul、soul2、juice、tavern、cgmotion、textfit、rv_clear、fogfix、paddyfix、onboard、加班平衡、qaudit）。之後舊存檔升級、打包自檢。
## 20:20（整合線第三任）
- **int-all HEAD 5810b852（已推）＝最終候選**：再合 market-m2 4e9ea096（市集開放到第 3 章、甄好賣頭像與賄賂失敗台詞）＋kpi-cg ab5801b4（奈河一杯、女主匾與男主一致、金匾 v3、KPI 場景接插圖、疊字跟動態、市集開張插圖接線）。衝突只有 .import／manifest／一行測試，已解；素材清單內檔案齊。
- 整合線自己修的三件：①拉遠鏡頭市集名牌變實心黑塊（mv_bake，倍率 <0.8 改逐格畫）；②甄好賣考核卡頭像原本是「?」佔位（後來市集線也做了，取市集版）；③**第一章開場清單殘留 stall_hook**（整合分支舊合併留下，各線分支都沒有；會令第一章一開場就播市集前奏）已拿掉，rv_build_check 回到 stall_in_intro=0。
- 上一輪（HEAD 9f5da72e）結果：p56 66/0、kpi 61/0、flow 23/0、opening 106/0、rebuild 48/0、rebuild2 219/0、post 100/0、market 143/0、m2 140/1（熟客標記偶發，測試已修）、sortie 45/0、raid 91/0、soul 75/0、soul2 74/0、juice 40/0、tavern 46/0、cgm 79/0、flat 115/0、wide 22/0、textfit 22/0、fogfix 73/0、paddyfix 28/0、onboard 115/0；rv_clear 3/1（就是上面③，已修）；kpi 頭像 6/3（就是②，已修）。加班平衡模擬跑了約 25 分鐘未完，數字波動很大（同一方案收入由 24 萬到 530 萬），沒有得到可用結論，已中止——**加班平衡未驗證**。
- 老闆 20:06 決定不保留舊存檔：升級數值測試取消；只留「舊狀態開機不崩」冒煙（補丁 55 源碼留一個存檔→新版開機）。
- **重新開始／刪檔入口**：①標題畫面「開始新遊戲」——有存檔時要連點兩次確認（提示「會刪掉現在的存檔。再點一次確定」）；②設定頁最底「重新開始（刪除存檔）」——再按一次確定刪檔。
- 現在只佔 1 格跑鏈 F（/tmp/int_f.res）：匯入→黑塊回歸→補截圖→kpi／kpi 頭像／kpi 插圖→opening→rv_clear strict→textfit→flow→p56→market→m2→post→市集截圖→rebuild→走查總覽→cgmotion×3→raid／sortie／soul／juice／tavern→舊狀態開機冒煙→onboard→qaudit→打包 /tmp/new57→打包版自檢＋一條龍→補丁候選 /tmp/patch_cand/。
- 要統籌確認：kpi-cg 把市集開張插圖女主版（cg_market_open_f）接進遊戲，意見表只見男主版 r7_open_m「選用」，女主版是否已過審請確認，否則要拿掉。
## 20:50（整合線第三任）
- **走查總覽已重出並推 meeting-assets**：/home/claude/meeting/int/flow_overview.jpg（最終候選實機：男女主開場各 6 幕無「待審」、荒村重建與 KPI、酒館／化寶爐／KPI 劇情插圖一行、市集食街、市集第二階段＋市集開張插圖、野外第 1 章；牌匾已是「加班是福」）。
- int-all HEAD b9bf0d48（已推）：再合 kpi-cg 367d9bda；玩家可見文字殘留的「大排檔」改「過勞鬼市集」（need 提示 2 句、劇本 3 句男女各一；build.py 同步）；新增 naming_test（大排檔／奈何一杯不得殘留）。**保留沒改的 9 處**：裝備與名鬼描述裡指陽間真正大排檔的字（大排檔鑊鏟／鍋鏟、大排檔炒了三十年的鍋、大排檔炒鍋師傅、大排檔師傅退休…）——這不是市集功能名，改成「過勞鬼市集鑊鏟」反而不通；要改請統籌定。「奈何一杯」全庫已無殘留。
- 鏈 F 到目前（HEAD 5810b852 起跑，中途合入上面兩筆）：匯入 SE 0；黑塊回歸 4/0；kpi 63/0；kpi 頭像 9/0；kpi 插圖 39/0；opening 106/0；rv_clear strict 5/0；textfit 22/0；flow 23/0；p56 66/0；market 143/0；m2 142/0；post 100/0；市集截圖、M2 截圖 16/0；rebuild 48/0；rebuild2 219/0；cgmotion 79/0、flat 115/0、wide 22/0；raid 91/0。還在跑：sortie、soul、juice、tavern、舊狀態開機冒煙、onboard、qaudit → 打包 → 打包版自檢＋一條龍 → 補丁候選。
## 21:32（整合線第三任）——候選包一號已出，全鏈通過
- **候選 commit：int-all b9bf0d48（已推 origin）**。內容：fix56 0c8750ec、juice、vil2 6655acb2、kpi、opening d9502509、cgmotion d77df186、wild f884381e、market-m2 4e9ea096、kpi-cg 367d9bda＋整合線修正（黑塊、stall_hook 殘留、改名殘留）。
- **鏈 F 全部結果（全部 SCRIPT ERROR 0）**：匯入 0 錯；黑塊回歸 4/0；kpi 63/0；kpi 頭像 9/0；kpi 插圖 39/0；opening 106/0；rv_clear strict 5/0（待審＝0）；textfit 22/0；flow 走查 23/0；p56 66/0；market 143/0；m2 142/0；post 100/0；市集截圖 1/0、M2 截圖 16/0；rebuild 48/0；rebuild2 219/0；cgmotion 79/0、flat 115/0、wide 22/0；raid 91/0；sortie 45/0；soul 75/0；soul2 74/0；juice 40/0；tavern 46/0；onboard 115/0；qaudit 主線通關 46/0；naming（大排檔／奈何一杯）1/0。
- **舊狀態開機冒煙**：補丁 55 源碼留下的存檔，用新版開機——舊版、新版都 0 腳本錯誤，進到村子畫面（截圖 /tmp/oldboot/after.png）。只驗開機不崩，沒驗數值。
- **打包版**：/tmp/new57（Android.pck／Linux.pck 各 201,995,456 bytes）；打包版自檢 34/34；一條龍跑完（338 秒）0 腳本錯誤。
- **補丁候選**：/tmp/patch_cand/p_0102_android_56.pck、p_0102_linux_56.pck，各 62,336,000 bytes（919 檔，<100MiB），md5 都是 3ea1e030e0754aef2461f067fab52b16；/tmp/patch_cand/version.json 已寫入 0.10.2 → 56。沒有動 wt/main。
- 上線前清單：rv 清零 ✓；新開局男女主走查 ✓（opening 106/0＋flow 23/0＋走查總覽）；爽感／流暢模式開關 ✓（juice 40/0、cgmotion 關閉動態退回靜態圖有測）；生氣值與 juice 接口——只有 rebuild2 的模擬監聽器與 juice_test 各自通過，**沒有專門的真接口聯動測試**；主角名字替換 ✓（opening、rebuild2 內）；文字出格 textfit 22/0（只涵蓋劇情對話框，市集介面三處文字重疊由市集線最後一筆修）；章節鎖：市集第 1–3 章開放、第 4–6 章新內容鎖（market_test 內鎖住）✓；重開入口見 20:20 段。
- **未驗證／已知**：加班平衡（交市集線短模擬）；甄好賣缺場景台詞已由市集線補；qaudit 之前見過一次關閉時崩潰，這輪沒重現。
- 等市集線最後一筆（origin/market-m2 現在是 2d008d42，尚未登記）：登記後合併，重跑 market、m2、kpi、textfit、naming、市集截圖、flow，重新打包＋打包版自檢＝最終包。之後停在等統籌指令，不推 main。
## 22:00（整合線第三任）——補丁 57 未做：等市集線登記
- 補丁 56 已由統籌上線（main d040e0a4，來源 int-all b9bf0d48，md5 3ea1e030e0754aef2461f067fab52b16）。
- 市集線最後一筆**到 21:58 仍未在 READY.md 登記**（origin/market-m2 停在 2d008d42，21:07 的「M5 零重疊修正」，之後沒有新提交，測試排隊也是空的——市集線可能已停）。照規矩未登記不合，所以 int-all 仍是 b9bf0d48，補丁 57 還沒打。
- 已試合併 origin/market-m2 2d008d42（沒有提交、已還原）：**0 衝突**。
- 登記後接手的人照這個做即可：
  1. `cd /home/claude/wt/int2 && git fetch origin && git merge --no-ff origin/market-m2`（.import／manifest 衝突：.import 取市集版，manifest 取聯集）→ push origin HEAD:int-all。
  2. 匯入一次，然後（每個都經 gbslot、只佔一格）重跑：market_test all、market_m2_test logic、kpi_test all、kpi_avatar_shots all、textfit_test all、naming_test all、market_ui_shots all、market_m2_shots all、prestall_flow_test all。
  3. `bash /tmp/inttools2/prep.sh <HEAD> /tmp/new57 0.10.2` → `bash /tmp/inttools2/st.sh`（打包版自檢 34/34＋一條龍）→ 把 /tmp/inttools2/mkpatch.sh 的 OUT 改成 /tmp/patch_cand57、先複製 wt/main/godot-update/version.json 進去，再 `NEW=/tmp/new57 bash mkpatch.sh /home/claude/wt/int2/godot/tools/devkit/base_0102 0.10.2 57`。
  4. 結果寫回本檔，停住等統籌；不推 main。

## 00:33（補丁 57 線）
- **57 候選就緒**：/tmp/patch_cand57/p_0102_{android,linux}_57.pck＋version.json（0.10.2 ver＝57），md5 1bcfc144441854299081529842867165，size 62,350,784（<100MiB，其他 base 不變）。來源 int-all 4e709f40（/tmp/new58：打包版自檢 34/34、一條龍 335 秒跑完 0 腳本錯誤；4e709f40 上全套測試見 i57_*）。未推 main。
- 留下的畫面問題（4e709f40 版）：市集過勞小卡偶爾壓到「做／收」圓掣或台名牌、可能壓到底部「出擊」掣；已在 int-all ec1f1407 修好（見下段，作補丁 58）。
- **58 候選就緒（待 57 上線後才可用）**：int-all ec1f1407（p57-wip＋統籌接手修正：市集牌避位由嚴到寬、過勞小卡搵唔到位唔壓「出擊」掣、小卡與字跟避位移）。測試：mks 10/0、m2s 46/0、market 143/0、m2 146/0、textfit 22/0、post 100/0、rebuild 48/0、flow 23/0；/tmp/new59 打包版自檢 34/34、一條龍 331 秒 0 腳本錯誤。/tmp/patch_cand58/（ver＝58，version.json 以 57 已上線為前提）。

## 02:15（補丁 59 線）——文字重疊＋新手指示合一
- **59 候選就緒**：/tmp/patch_cand59/p_0102_{android,linux}_59.pck＋version.json（從 wt/main 複製 58 版再改，0.10.2 ver＝59），md5 3d5be81a27b2277968f6dc2b9d6cb18a，size 62,369,952（919 檔，<100MiB）。來源 int-all a4940ab4；/tmp/new60 打包版自檢 34/34、一條龍 323 秒 0 腳本錯誤。未推 main，wt/main 沒動。
- **問題一（便條兩層字）**：根因＝劇本 cg_note 仲帶舊式 txt 疊字（大字自動斷行），同新便條疊字（cg_plaque.json style note）一齊畫。修：story_v2.json 兩處刪 txt、opening_build.py 唔再生成、story_cg.gd 有牌匾資料嘅插圖一律唔畫 txt（雙保險）。新測試 p59_plaque_test 59/0（7 張有疊字插圖 × 靜態／動態 × 直屏／細機／寬屏／冇對話框 × 連續 8 格：一層字、唔出匾、唔切）；p59_noteshot 4/0（男女主實機便條句只得一層）。
- **問題二（新手指示）**：根因＝兩套各講各：任務條／前往／箭頭跟荒村虛擬任務（清鬼宅雜物），教程說明／跳過跟舊主線 QUESTS[qi]（砍 3 棵槐樹）；金框指鬼宅本身；雜物堆係暗色橢圓睇唔到；撳雜物用 30px 圓圈，撳鬼宅腳都算清。修：教程改跟任務條同一個任務（OB.cur_q＝Quest.cur）；荒村步驟目標統一（rb.target：下一堆未清雜物／廢墟／棚架／缺木就指槐樹），任務條、前往、手指金框、箭頭同一點；教程出緊就唔畫村子箭頭；雜物堆用過審前景圖 fg_g/fg_r/fg_d/zp_woodpile、金邊發光＋呼吸光圈＋閃光＋剩幾下三粒點，撳中震、飄「+N」、清完塵煙；撳中範圍＝圖本身，全村排位唔疊、唔壓木牌、唔壓廢墟屋身（撳鬼宅本身唔再算）；缺料時說明＝任務條紅字（荒村要先清雜物就唔講缺料）；說明字 16、跳過掣 14 放第二行；說明框避開任務條實際高度、「X 重新開張！」橫幅、好評泡；目標出畫面自動移鏡頭；提示避讓唔壓出擊掣、唔再被主畫面避讓蓋走。
- 新測試 p59_flow_test（男 357/0、女 357/0）：新存檔荒村起，只撳手指指住嘅嘢，一路到「賣貨」；每步驗任務條＝教程任務、目標喺金框、得一個指示、說明唔出框唔遮目標唔疊任務條／橫幅、跳過後箭頭接手仍做得完、雜物佈局、撳鬼宅本身唔清。
- 回歸（全部 0 腳本錯誤）：rebuild 48/0、rebuild2 219/0、prestall_flow 23/0、onboard 男 119/0 女 119/0、opening 106/0、p56 66/0（測試前提補「先收標題畫面」）、kpi_cg 39/0、textfit 22/0、cgmotion 79/0、market 143/0、m2 146/0、kpi 63/0、post 99/0、naming 1/0、rv_clear strict 5/0、市集截圖 10/0、M2 截圖 46/0、qaudit 46/0。
- 會議圖（meeting-assets）：int/p59_note_fix.jpg、int/p59_clear_steps.jpg、int/p59_onboard_m.jpg、int/p59_onboard_f.jpg。
- 未做／已知：市集、野外、KPI 卡文字重疊只靠現有 market／mks／m2s／kpi 測試，冇新加；雜物堆排位為避開木牌同屋身，有幾堆會離建築較遠（約 1 個身位）。

## 06:16（統籌）——補丁 60 已上線（熱修）
- 老闆 05:34 回報：金框＋手指教程連標題畫面都出；05:36 要求換回舊教程，問答確認「只換教程，保留廢墟重建」。
- hotfix60 c5457985（基於 a4940ab4）：ui/onboard/tut.gd 加 OVERLAY=false 停用教程層（標題／手機／載入／自檢也不出），村子改回主線任務條＋發光雜物堆＋黃色箭頭（nv_village._pointer 已會指向下一堆）。新測試 tools/tests/hf60_test.gd 4/0。
- 線上 main 39326b0c，0.10.2 ver 60，md5 0c96ab896f81b483ed048c8e91103d02，62,370,560 bytes。
- **int-all 上的 p60 飄字避位 WIP（e7a31a02，未測完、未打包）還沒合 hotfix60**：接手的人先 merge origin/hotfix60 進 int-all，p59_flow_test 及 onboard_test 裡「教程層要顯示」的斷言改成教程層不顯示、改驗任務條＋箭頭指向。

## 08:45 補丁 61 上線（main 84770df8，hotfix60 8da4dee0，md5 daf11b84…）
- 序章 prologue_sys（陰司 KPI 系統介紹）改寫：第一個任務改為清鬼宅門口五堆雜物＋點法提示，冇再講斬槐樹。只改 data/story_v2.json＋新測試 kpi61_test（4/0）。
- 打包自檢 34/34、full 303s 0 錯；opening 106/0、hf60 4/0。
- int-all 合併 hotfix60 時記得帶埋 8da4dee0。

## 10:0x 補丁 62 上線（hotfix60 cf9da5e4，md5 b2005242…）
- 陳不辦 KPI 要民宅，民宅 unlockQuest 要主線第 18 個任務 → 卡死。kpi_data.wants_bld：輪到考核要嘅建築即解鎖（native bld_unlocked/bld_req、game_impl bldUnlocked）。
- 地盤掣閃：main._ob_nav_gray 同 ctl_ui._nav_gray 搶改 modulate → 新版出村時只由 ctl_ui 管。
- 測試 p61 7/0、kpi 63/0、rebuild2 219/0、打包自檢 34/34、full 306s 0 錯。
- 美術 r9_*（化寶爐爐火／包裹／鬼怪出框導航）已上審查表，等老闆揀；接入說明 meeting/art61/README.md。

## 10:4x 補丁 63 上線（hotfix60 b326818e，main 3e2ba39b，md5 818d1aba…）
- 老闆揀 r9：鬼怪導航 A（選中紅底版由平時版程序調色，姿勢一致；main._nav_ghost_ov 子節點畫，框高對齊其他四格、出框部分喺「鬼怪」字底下）；爐火 C（joss_fire，輕微跳動，名牌移到物品上面、物品升高）；一疊冥幣 A（joss_early）；冇專屬圖包裹 → joss_box（紙紮盒 B）。
- 測試：p63 9/0、hf60 4/0、p61 7/0、kpi 63/0、rebuild2 219/0、joss 76/0、uikit 36/0；打包自檢 34/34、full 322s 0 錯。截圖 docs/shots/p63/。
- int-all 合併 hotfix60 記得帶埋 8da4dee0、cf9da5e4、b326818e。

## 11:29 p64 分支已推 873fc9ae（origin/p64，基於 hotfix60 b326818e＝線上 63），待 pace 組合併打包
- A 任務箭頭：考核任務（kpi:*）以前冇箭頭 → 指未達標「要起／修」嘅建築（bld 指標如民宅；「修好建築 N 棟」→ 下一棟已解鎖後段建築，搭棚中＞清咗一半＞排頭），未清＝下一堆雜物、清晒＝廢墟；全部達標指考核牌門洞。任務 go 指住未開張荒村建築（bLevel/assign/craft 等）同樣先指雜物。考核「前往」：有目標時鏡頭去嗰點＋提示要做咩（唔開考核卡）。箭頭高度用 rb.last_kind（pile 44／zone 34／bld 78／鬼宅 128）。
- 雜物發光：非當前目標嘅雜物堆都有淡金描邊（alpha 0.16–0.24 慢呼吸、唔閃）＋提亮 1.2；當前目標照舊強光。
- C 5／6 級對白：荒村存檔改講「嚇人訓練班廢墟修得喇」／「化寶爐早修好；包裹冥幣跟主公等級加少少（JOSS_EARLY per_hero 6）」；舊存檔照原句（rb.level_unlock）。
- B 隨機回收雜物：game/rebuild/junk.gd 已寫好（3–6 分鐘一堆、最多 3、離線補到 3、避建築／名牌／樹田／任務雜物／路中線（地面圖光度>95）、回收槐木／糯米／棺材板／冥幣×(1+0.12×(等級−1)) 最多×3），但 **junk.ON=false 關住**：擺位空間少（開局約 45 個可放點）、雜草款太暗已剔走，未做完整驗收。
- 測試：p64 26/0（截圖 docs/shots/p64/）、kpi 63/0、rebuild2 219/0、opening 106/0、hf60 4/0、p61 7/0、rebuild 48/0。

## 12:0x 補丁 64 上線（hotfix60 c3121e4e＝pace ed8171f3＋合併 p64 873fc9ae；main 0e726b35；md5 4005e3f5…）
- 節奏：升級獎勵對白排隊（game/pace/pace.gd：得閒＋相隔 45 秒，唔丟）；考核官休息期 3 分鐘（kpi_data.rest_left／rest_txt：第一位由任務條第一次轉考核計，之後由上一位達標 at 計；已開始／舊存檔／甄好賣唔計；GB_TEST 下預設關，KG.rest_force 開）；休息期任務條「「X」開完會約 N 分鐘後到／要：…」兩行、箭頭同前往指考核要修嘅建築、wants_bld 休息期已解鎖；到村只出提示；達標牛頭馬面一句「返地府開季度會」；荒村開局冥街夜市未開唔出棟篤笑提示。
- p64 內容照 873fc9ae（junk.ON=false 仍關）。
- 測試：pace2 20/0、p64 26/0、kpi 63/0、hf60 4/0、p61 7/0、p63 9/0、rebuild 48/0、rebuild2 219/0、opening 106/0、onboard 70/1（預期：教程 overlay 停用）；打包自檢 34/34、full 370s 0 錯。
- 方案文件 meeting/pace/plan.md、project claude/HC_GhostBattles_Pacing_Plan_20261129.md；審查表 r10_*（版本 1795922403-207f）。
- int-all 合併 hotfix60 記得帶埋 c3121e4e。

## 13:10 p64b 已準備好（origin/p64b fba11190，基於 hotfix60 b9038199＝navg；未打包）
- 隨機回收雜物 junk.ON=true：避路面（以畫面為準，路邊都唔放）、建築／名牌／擺設／燈柱／公告板／地標／區牌／門洞／資源田；只出爛木堆／碎石堆＋腳底淡金光暈；已攻佔資源區都可以放。
- 考核箭頭：全部達標指考核官頭頂（之前指門洞偏咗）；材料未夠指出產資源田名牌。
- 驗收（編輯器版）：tools/tests/p64flow_test.gd 新檔一條龍到市集開張，男 351/0、女 349/0，截圖 docs/qa/p64b/{M,F}/；p64 26/0、p64b 16/0、kpi 63/0、rebuild2 219/0、rebuild 48/0、opening 106/0、hf60 4/0、p61 7/0。
- 排隊：/tmp/new65（navg）仲喺度、線上仲係 64 → p64b 排喺 navg 65 之後打包（打包版要再跑 p64flow 先上線）。

## 14:3x 補丁 65 上線（統籌；hotfix60 d0e45b25＝urg 含 p64b、navg；main 刪 64；md5 2a52d96f…）
- 冥幣頂欄加字；化寶爐前期 90 秒一件（離線儲 5）；考核官等新區發展做齊再隔 60 秒到；派人名單「派遣」掣；等待期講明到咗先計 20 分鐘；隨機回收雜物開；鬼怪出框圖示重做；提示排隊唔疊；飄字錯開。
- 驗收：打包自檢 34/34、full 349s 0 錯；p64flow 男 338/0 女 304/0；urg 21/0；p63 9/0；urg_flow 男 ok 8 但 issues=4（A 前往、m_strip、m_paper、named_working）→ p66 跟進。
## 14:4x p66 進度（程序組）
- 開工：查 urg_flow 4 個 issue＋升 3 級「市集開放了」對白矛盾。
- 14:5x p66：根因找到——破篾棚／紙寮要資源田 Lv3，但資源田上限＝鬼宅等級，遊戲冇指路（_mat_target 只指已顯示嘅出產建築）；任務條喺考核官到咗未開始時被轉去指民宅，考核開唔到；升 3 級備註亂講市集開放。已改 kpi_data.mat_step、main._kpi_go、ob.note_txt，測試跟玩家途徑升鬼宅。跑緊 urg_flow。
- 15:0x p66：女主一條龍搵到真 bug：包子鋪廢墟撳範圍遮住旁邊槐樹（箭頭指棵樹但撳落去變「雜物未清」），改 rb.tap 撳中樹／稻田優先。
- 15:1x p66：urg_flow 女主重跑（測試撳廢墟撞正升級對白要重撳），男主跑緊。
- 15:2x p66：鬼宅升級（解竹篾／竹紙）指路已驗：前往帶去鬼宅＋講清楚（M_073）。測試加：有對白先睇完、差好多料就等崗位產出。男女主重跑緊。
- 15:3x p66：發展期加「起好加工廠」（何大睡要竹篾→先起破篾棚；錢不漏要竹紙→先起紙寮），考核官要等準備好先到，任務條／前往一步步帶（升鬼宅→升資源田→起加工廠）；避免考核官到咗先發現做唔切。男女主重跑。
- 15:3x p66：wip 已推 origin/urg-wip；bb5e5ce8 打包緊（prep），男女主 urg_flow 重跑（q_uM4／q_uF7）。
- 15:5x p66：打包版自檢 34/34、SE 0；full 跑緊；男女主 urg_flow 已過咗何大睡加工廠指路（升鬼宅）冇 issue，繼續跑。
- 15:59 p66：一條龍發現升鬼宅到 Lv3 先開到竹篾，要等成個鐘 → 第一張圖加工廠改要資源田 Lv2（b425eab5）。重新打包＋男女主重跑，16:00 期限做唔到，預計 16:20 上線。

## 16:2x 補丁 66 上線（hotfix60 b425eab5，md5 ea4fda44…）
- 竹篾／竹紙「玩家途徑拎唔到」根因：加工廠（破篾棚／紙寮）要資源田 Lv3，資源田上限＝鬼宅等級，遊戲冇指路；考核官到咗先發現，20 分鐘做唔切。改：kpi_data.mat_step／_step_for 一路追（出產→資源田→鬼宅）、前往帶鏡頭＋講清楚；發展期加「建好加工廠」先叫考核官嚟；第一張圖加工廠改要資源田 Lv2。
- 「撳任務條後 A 考核冇開始」：考核官到咗未開始時前往被轉去指民宅 → 而家撳任務條即開始考核（播巡查、計時），開始後先指路。
- 升 3 級備註「市集開放了」：考核存檔市集未開唔顯示（ob.note_txt）。
- 包子鋪廢墟撳範圍遮住旁邊槐樹：rb.tap 撳中樹／稻田優先。
- 驗收：打包自檢 34/34、full 522s 0 錯；urg_flow 男女主已過陳不辦／何大睡／錢不漏（冇補料），名鬼開工（Dato' 冥）仍有 1 項待查，跟進中。
- 16:3x p67：66 一條龍男女主都去到市集甄好賣；剩名鬼開工（冇指路＋測試唔識招）同糯婆壽包 30/30 浮點當未達標 → 已修（d2e36602），男女主重跑。

## 17:0x 補丁 67 上線（hotfix60 d2e36602＋測試 commit，md5 01ec5586…）
- 名鬼指標（Dato' 冥／龐總）：前往指路 kpi_data.fn_step（有閒住名鬼→資源田撳「派遣」；唔夠→陰間酒館招）。
- 考核指標浮點：cur >= need-0.001（女主糯婆壽包 30/30 都話未達標）。
- 驗收：打包自檢 34/34、full 432s 0 錯；urg_flow 男女主由新檔去到市集甄好賣考核，陳不辦／何大睡／錢不漏／Dato' 冥 全部冇補料；龐總「名鬼排班」補料 1 係測試派鬼踢走名鬼（已改測試，重跑緊 q_uM7／q_uF10）。
- 17:1x 程序組：⚠️ 67 喺 17:03 已推 wt/main 上線（統籌 17:06「67 先唔好上線」訊息到之前）。最新 origin/urg＝4e3e8cd6（d2e36602＋測試）。66/67 新加嘅每幀開銷：nv_village 畫箭頭每幀叫 V.questTarget → kpi_data.map_target → dev_make_step（dev_waiting→dev_prog 兩次＋_step_for）／_mat_target→mat_step（progress()＋CB.new_blds×outs 迴圈＋多次 load()）；dev_prog 新加「make」迴圈（每個考核料掃 CB.new_blds）。建議：map_target 結果快取 0.5 秒。
- 17:4x 統籌：66／67 卡頓根因＝考核發展期每幀叫 dev_prog 263 次（bldUnlocked/active_gate/rest_left），perf 分支 cd84edc9 加每幀快取；實測 207→135ms（64＝151ms）。打包 68 緊。
## 18:0x 補丁 68 上線（hotfix60 cd84edc9，md5 8cc41a01…）：修 66/67 卡頓（kpi 每幀快取）。自檢 34/34、full 348s 0 錯；urg_flow 男（快取開）0 issue 去到糯婆後發展期；kpi 62/1（Bryan 第二次搶功仍播劇情，66/67 遺留待查）；pace2 19/2（測試未跟 66 加工廠前置，待改）。女主 urg_flow 跑緊。
## 18:5x 補丁 69 上線（hotfix60 b9b9fa97）：自由經營期（任務條唔列清單唔數唔提下一位、唔畫箭頭，前往先提示）。自檢 34/34、full 0 錯；kpi 63/0；urg 23/0；urg_flow 男去到甄好賣，剩 1 項待查：糯婆 m_bao（壽包）測試搵唔到出產建築補 3。
- 19:2x p70：側邊任務掣（qx_impl._mk_btn：左上 fab＋卷軸圖示＋「任務」、金光呼吸、紅點數字）、主線條收埋（main.quest_side）、面板主線／自由經營／交考核；未測。
- 19:4x p70：p70_test 12/0（截圖 docs/shots/p70/），commit 推 origin/p70；跑回歸＋一條龍中。
- 19:5x p70：糯婆 m_bao 根因＝包子鋪係舊建築（old=bun），mat_step／測試只搵 new_blds → 遊戲冇指路、測試搵唔到；加 kpi_data._old_step（修好包子鋪→派鬼→等），測試改用親手包／派鬼。
- 19:1x p70：打包 70（5df1940b）自檢跑緊；回歸 kpi 63/0、urg 23/0、p64 26/0、p63 9/0、p61 7/0、hf60 4/0；一條龍男跑緊、女排隊。
- 19:3x p70：打包版自檢 34/34、full 458s 0 錯；rebuild 48/0。等一條龍。
- 19:5x p70：重新打包 92709384（任務掣 0.1 秒更新）自檢跑緊；上一輪一條龍男 0 錯（fills 0）、女 0 錯（龐總 self_sufficient 測試補 1，待查）；最終男女一條龍跑緊。
## 20:2x 補丁 70 上線（hotfix60 75cecdb0，md5 38a3b2dc…）：主線任務條收埋→左上側邊「任務」掣（fab 紅框＋卷軸＋「任務」字、金光慢呼吸、紅點數字）、任務面板（目前主線／自由經營／交考核＋前往）、新任務只出一行提示；糯婆普通包子指路（kpi_data._old_step）。自檢 34/34、full 0 錯；一條龍男女 0 issue 0 補料。報告 docs/qa/p70/report.md。
- 20:21 p71 開工（棟篤笑提示、巡陰目標、中文字串、toast 讓位、main.gd:926）
- 20:26 p71 改好＋p71_test 10/0（gate_on 真閘），推 hotfix60；跑回歸＋一條龍
- 20:57 p71 打包自檢 34/34、full 437s 0 錯；urg_flow 男女到甄好賣 0 錯，各 1 待查（龐總 self_sufficient：滿載下逾期被 Bryan 搶一成差 1，測試時序）；回歸跑緊
## 21:08 補丁 71 上線（hotfix60 9bbde3bd，md5 a3c8850a…）：棟篤笑／巡陰目標／中文提示／面板通知讓位／main.gd 釋放錯誤。報告 docs/qa/p71/report.md
- 21:2x p72 fork：出村門提示牌移低＋提示改撳門先出（p72_test 2/0）；pace2 測試跟返 66 加工廠條件
- 21:22 p72 回歸：p71/p70/kpi/urg/pace2/p64/p63/hf60/rebuild2 全過；opening、urg_flow 男跑緊
- 21:4x p72：加親手做（7 間加工廠）、考核指路先叫親手做；p72_test 7/0；urg_flow 男（親手做前）0 issue 0 補料；跑緊一條龍男＋回歸，打包同步
- 21:5x p72 fork：已用 9ffc82c1 打咗一版包（/tmp/new72）跑緊自檢；等統籌 [p72 joss] commit，到咗即重新 prep 打包 72（舊包作廢）
- 21:5x 統籌 [p72 joss] commit：化寶爐祭品模式 3→1 分鐘、每件附冥幣、儲 5 件（joss72 4/0）— p72 打包要包含
- 06:3x 統籌：72 打包中（88d3fead）；73 commit 好（頂欄 4 格＋全部資源、好評/戰力分開、主公→村長、箱子→衣箱；p73 10/0）跑回歸
## 06:57 補丁 72（06:38，88d3fead）、73（14ea8c1a）上線：親手做、化寶爐 3→1 分鐘附冥幣；頂欄 4 格＋全部資源、好評/戰力分開、主公→村長、箱子→衣箱。自檢 34/34、full 0 錯。
## 08:57 補丁 74 上線（09b7a7ad）：紙紮輝收貨（倉庫總覽賣材料：一級1/二級3/三級6/四級10）、化寶爐舊存檔 next 即跟新間隔。自檢 34/34、full 0 錯。joss_test 1 項舊期望（舊 CD）待改。
- 09:16 美術組：開始畫輝哥（ChatGPT），找參考圖
- 09:19 美術組：輝哥立繪第 1 輪已送 ChatGPT（免費帳號 369be60b，參考陳不辦/錢不漏/何大睡畫風）；表情差分、動態、CG 排隊中
- 09:20 統籌：p75 劇情 hui_meet(_f) commit，等美術組輝哥立繪／表情／CG 接入後打包
- 09:26 美術組：輝哥立繪 2 款＋表情 6 款（胸像＋圓頭像）完成去背；CG 男主版 ChatGPT 生成中
09:35 美術組 art74：女主版CG分層完成、動態規格+預覽GIF完成；接著審查表 r11_hui_*
09:38 美術組 art74 完成：審查表 r11_hui_* 10 項已發佈(1796002693-d611)，README 已寫，commit 42bb22c
09:40 美術組 art74：cut_hui_* 去淡白描邊完成，審查表預覽已更新(1796002816-14ba)；README 已寫算盤＋眼睛分件步驟；commit 82b2cc3；停低等統籌通知老闆揀款
- 10:10 美術 art74：輝哥出框頭像（384×440，圓框圓心 192,248 R64，頭頂／頭側出框）7 張 cut_hui_*_s.png 完成（舊版存 *_s_v1.png）
- 10:12 統籌：輝哥 B 立繪＋6 表情頭像已接入 hui_meet（6de…），等美術組 CG(B款)、出框頭像、撥珠分件
美術 art74：B 款分件 parts/b/（body、abacus、bead＋5 粒 bead_b1–b5、eye_open、eye_squint）＋ rig.json（撥珠 1.5–3 秒、瞇眼 4–7 秒、眨眼）＋ rig_preview.gif 完成；分件疊回與原立繪逐像素對齊（平均差 <0.01）
美術 art74：男主相遇 CG v2 完成（Gemini 換 B 款輝哥＋白底隔離做遮罩）→ raw/cg_hui_meet_v2.png、cg_layers/cg_hui_meet/hui.png（新 px 929,263,1409,981），阿福／小紙層不動；舊層備份 cg_layers/_v1/
美術 art74：女主相遇 CG v2 完成 → raw/cg_hui_meet_f_v2.png、cg_layers/cg_hui_meet_f/hui.png（兩版原圖右半一樣，沿用男主版新輝哥層；阿福女／小紙層不動）；cg_layers_hui.json 已更新輝哥層位置
美術 art74：意見表重新發佈（r11_hui_avatar 換新出框頭像預覽；新增 r11_hui_cg_v2_m、r11_hui_cg_v2_f、r11_hui_rig），版本 1796005440-d3dd；README 已補 v2 說明
美術 art74：已 commit c5b6494（meeting-assets）。Chrome 擴充斷線，Gemini／參考頁兩個分頁（2255111、2255112）未能關閉
## 10:50 補丁 75 上線（5b873edb）：紙紮輝 hui_meet(_f)＋B 立繪＋6 表情出框頭像＋相遇 CG（分層）。自檢 34/34、full 0 錯；joss 76/0、p74 6/0、p75 6/0、kpi 63/0、p73、p72、urg 全過。未做：舞台立繪撥珠／瞇眼 rig（parts/b 已備）。
11:09 [文案組] 名鬼登場插曲方案 開工：讀名鬼/區域資料
11-30 11:09 i18n 第一階段開工：worktree wt/i18n（branch i18n，基於 origin/hotfix60）盤點中
- 11:10 [翻譯組-日文] 開工：style/glossary/試譯5場（prologue_sys, joss_reopen(_f), hui_meet(_f)）
- 11:11 [翻譯-英] 開工：style/glossary/pilot（5 場）→ /home/claude/i18n/en/
- 11:12 [翻譯組-韓文] 階段1 style.md 完成（/home/claude/i18n/ko/style.md）
- 11:13 简中小组 第一阶段：style.md、glossary.md、试译 5 场（pilot/）完成，自检通过；待独立审稿（review/TODO_independent_review.md）。
- 11:13 [翻譯組-韓文] 階段2 glossary.md 完成（/home/claude/i18n/ko/glossary.md，8 項待審）
- 11:13 [翻譯-英] style.md + glossary.md 完成（考核官名／小紙 Paige 屬提案待老闆定）
- 11:13 [翻譯組-日文] style.md + glossary.md 初版完成（/home/claude/i18n/ja/）
11-30 11:14 i18n 盤點＋抽字工具初版完成（/home/claude/i18n/tools/extract.py → source/strings_*.json）
- 11:14 [翻譯-英] pilot 5 場完成 → i18n/en/pilot/；待審清單 i18n/en/review/TO_REVIEW.md（等獨立審稿 agent）。發現 hui_meet_f #19 繁中欄缺
- 11:15 [翻譯組-日文] 試譯5場110句完成＋自檢；待獨立審稿清單 /home/claude/i18n/ja/pilot/README.md（10項，翻譯者不自審）
11:15 [文案組] 名鬼資料／區域／觸發鈎子已核對（chain_field.do_act、joss.collect、junk.hit、store_view.sell、main.gd 開箱、village.gd craftBun、offer_jobs scareNight、po_view 派遣、daily_plaza.night、patrol lm/kings）；民俗 WebSearch 核對完，開始寫 plan.md
- 11:15 [翻譯組-韓文] 階段3+4 試譯5場完成（i18n/ko/pilot/）＋自檢；待獨立審稿清單 i18n/ko/review/TODO_for_reviewer.md（9 術語＋5 梗＋3 小改）
11-30 11:16 i18n 第一階段完成：ARCH.md（六語：简中/繁中/粵語/英/日/韓，粵語係正式選項）、2.3 萬句 26.5 萬字、branch i18n 9cbd14e8；未上線
- 11:17 [简中-独立审稿] 第1轮完成：/home/claude/i18n/zh_hans/review/review_r1.md — 译文 8/10，文本问题 13 条（误译2/不自然6/笑点3/一致性2）+技术4条；P0：游戏字体为 Noto CJK TC 子集，缺“ ”及 162 个简体字，须换 SC 字体后才能进游戏
- 11:19 简中小组 按审稿 r1 改完：必改 10 处（共 14 行）＋#7 缩短，glossary 补“认证商家”、培训班标待定，style 补点击规则、去福报；记录 review/fix_r1.md，待 r2 快速核对。
- 11:20 [简中-独立审稿] 第2轮快速核对完成：/home/claude/i18n/zh_hans/review/review_r2.md — 19 项全部通过、0 退回；C3 定为“咦……”；最终 9/10，文本定稿；进游戏前还要等简体字体（SC）
- 11-30 11:20 p76 程序組：名冊招式小動畫停做（已 stash），轉做鬼加入出場片段系統
- 11-30 11:2x 统筹：简中试译 r2 审稿 9/10 全过，C3 改“咦……”；5 场定稿，等简体字体＋“吓人培训班”定案
11:20 [文案組] 收到 11:19 補充：加「加入片段」一章（119 隻：n30 56＋pg 5＋nw 28＋nw2 30），開寫 join 資料
- 11:21 [英文-獨立審稿] 第1輪完成：/home/claude/i18n/en/review/review_r1.md — 譯文 7/10，有條件通過；P0 10 條（死而後已第二拍邏輯、青煙≠green、女版#4增譯、a few hundred 令學霸算錯、junk撞glossary、系統迴避句、全部資源按鈕放不下、em dash、考核官命名）；命名：中文姓＋英文雙關有 Sum Ting Wong 式辱華風險，建議改「綽號＋姓」（Pending Chan／Watertight Chin 等）；技術：字體缺彎引號及 ō é
- 11:23 [審稿-日文] 日文試譯5場110句獨立審稿 r1 完成 → i18n/ja/review/review_r1.md；評分7.5/10，必改6項（M1 輝讀音フェイ→ファイ、M2 輝哥方言改現代關西腔、M3 女主敬語統一、M4 學霸紙條、M5 阿媽紙條一句、M6 奥さま重複），改完即可進遊戲，r2 只複核改動行
- 11:23 [審稿-韓文] R1 完成 → i18n/ko/review/review_r1.md：7.5/10，有條件通過（14 條必改：소지로→소지 화로、호평→별점、hui_f#4 男角講「어머」、hui#23 主謂語、joss#7「당신」等）；TODO 9 項已全部拍板；hui_meet_f #19 zh map 缺條目，交程序組
- 11:24 [翻譯-英] r1 改稿完成：P0×10＋P1×10 全改、P2 採 8／不採 1；考核官改「綽號＋姓」待老闆拍板；記錄 i18n/en/review/fix_r1.md，等 r2
- 11:25 [翻譯組-日文] r1 修正完成：M1–M6 全改＋可選兩項（生涯現役／♪減至 6/19）＋小修，共改 41 句；style v0.2、glossary v0.2（人名規則、何 寝太郎／銭 守／甄 売増標待老闆拍板、鬼宅UI「屋敷」）；記錄 /home/claude/i18n/ja/review/fix_r1.md；待審稿 r2 覆核
- 11:25 [英文-獨立審稿] r2 快速核對完成：/home/claude/i18n/en/review/review_r2.md — 逐行 diff v1 備份 vs pilot v2，fix_r1 記錄與實改完全一致（31 行，P0 10／P1 10／P2 9 全部通過，無退回）；"...A B." 接受；評分 8.5/10，文字可進遊戲；待：程序組量 All 按鈕寬、老闆拍板考核官名／商店名／sticky rice、文案組回女版#4
- 11:25 [翻譯組-韓文] R1 審稿修正完成：14 條必改全改＋術語定稿（별점、소지 화로、저승군、황 대표님、전짠돌、견잘팔、우두 집배원）＋死而後已鎖定（終章1264行）；記錄 i18n/ko/review/fix_r1.md，待 R2
- 11-30 统筹：英文试译 r2 8.5/10 全过；prologue #3 尾 ~→!；定稿，等按钮宽度/老板命名拍板
11:26 [文案組] 加入片段 119 隻寫完（join_src.py／join_draft.json，141 scene 含女主版），已併入 plan.md 第八章
- 11:27 [審稿-韓文] R2 快速核對完成 → i18n/ko/review/review_r2.md：14 條必改＋建議項逐行確認已改進 pilot，無退回；死而後已序章/終章（ch6_boss #5）一致；9/10 通過可進遊戲。提醒：終章句已漂到第 1266 行（改用場景鍵定位）、ch3_intro2 #4「人生態度」應加入鎖定表、<br> 匯入時要轉 \n
11:27 [文案組] 審查表 r12 加 148 項（插曲 28＋方言選項 1＋加入片段 119）已發布 ver 1796009252-5fce
- 11:27 [審稿-日文] r2 快速複核完成 → i18n/ja/review/review_r2.md；41 行改動逐字核對全部屬實，41 通過／0 退回；評分 8.5/10，5 場可進遊戲；保留 4 項判定：供え物不改、木材米不改、HUD 建議用桃まん（圖示是壽桃包）、陳 検討讀チン；小瑕疵：style.md §2 例句未更新
- 11:27 [翻譯組-韓文] R2 後文檔小項完成：glossary 鎖定句改場景鍵定位（ch6_boss #5）、加 인생 태도（ch3_intro2 #4）、刪 prologue_sys #1 舊譯註
11:27 [文案組] project_write 喺 fork 用唔到 local_path（117KB 太大唔適合內文傳），交統籌主線用 local_path=/home/claude/meeting/ghost_intro/plan.md 寫 claude/HC_GhostBattles_GhostIntro_Plan_20261130.md
- 11:28 [翻譯組-日文] r2 通過（8.5/10）收尾：style §2 系統例句換成新譯；glossary 加兩項建議：陳 検討的陳讀「チン」、壽包譯「桃まん」（均待老闆拍板）。不再送審。
- 11-30 11:33 p76 程序組：加入片段系統＋椰子砸死鬼樣板（用文案組草稿）完成，p76 測試男女 21/21；截圖 /home/claude/docs/shots/p76/；跑回歸中
- 11:39 [p76 收尾] 6 個測試 diff 只係主公→村長標籤，已 commit；開始回歸
- 11:39 [p76 收尾] 回歸跑緊（16 項）、prep 23589b69→/tmp/new76
- 11-30 11:4x 統籌：老闆 11:38「全部通過」→ 審查表 151 項（r12 插曲 28＋方言選項＋加入片段 119＋輝哥頭像出框＋相遇 CG v2 男女）記錄為選用（feedback/zz_bulk_20261130）；方言＝不加。椰子鬼片段照現樣上線 76（程序組收尾中）。
- 11:40 [i18n s2] 合併 origin/hotfix60 入 i18n
- 11:48 [p76 收尾] prep 完（Linux/Android.pck 205MB），回歸前 10 項全 0 錯，跑 selftest
- 11:53 老闆審查表提交：r13 四項全選用（衣街、飾品街橫幅照現用、其餘四街調色 OK、孟婆男主 OK）；r9_money A＋B 都選用（化寶爐「一疊冥幣」兩款都要出）；r8_goods5 要改＝全部紙紮做；r9_parcel_a/b 要改＝換紙衣箱、紙衣袋款（上網找）。美術組已開工。
- 11-30 11:5x [美術組 r14] 開工：第5章商品紙紮重畫、紙衣箱/紙衣袋包裹、確認冥幣B款
- 11-30 [民俗核查 r1] factcheck_r1.md 完：122 隻（民俗 94＋原創 28），民俗 正確 70／要改 15／存疑 9；嚴重 3 處（Kapre「大煙」＝鴉片、Dullahan「Dia duit」宗教字眼、Hantu Bonceng 係 2011 電影唔係傳統民俗）；原檔未改。
- 11-30 12:0x [美術組 r14] 第5章商品16樣紙紮版（ChatGPT Plus e3d5ff2f）、紙衣箱＋衣包（Gemini 369be60b）已出圖切好：art_pending/r14/cut_ch5、cut_parcel；冥幣B款圖檔在 meeting/art61/cut_money_b.png
- 11-30 12:01 [美術組 r14] 審查表發佈 1796011300-f7c6：新增 r14_goods5、r14_parcel；移除舊 r8_goods5、r9_parcel_a/b。程序組待辦：冥幣 A/B 兩款輪流（B 圖 meeting/art61/cut_money_b.png）、通用包裹換 r14/cut_parcel/yixiang.png＋yibao.png（等老闆選用）
- 11-30 文案組：按民俗核查 r1 改稿完成——對白／演出梗 22 處（13 隻：Kapre、Dullahan、Aswang、Mae Nak、垢嘗、無臉鬼、河童、窮奇、塗壁、Jenglot、狐妖、聶小倩、牛鬼）、plan 出處 10 處（Galah 標網上流傳說法＋galah＝長竿、Toyol、Jerangkung 保守寫法、餓鬼王去中元、推磨鬼註本作改寫、資料來源刪 The Sun）；join_draft.json／join_chapter.md／plan.md 腳本核對一致（141 scene、0 漏、0 同場重句）；審查表源碼 r12 同步 18 項（未重新發布）；遊戲 lore/trait 修正寫入 ghost_intro/n30_lore_fix.json（13 key，待下個補丁套用）；改動清單 fix_r1_changes.md 待 r2 核查
- 11-30 [民俗核查 r2] factcheck_r2.md 完：r1 共 24 項，通過 18、退回 4（Kapre title 仲係「樹頂食大煙」；Mae Nak 喺 mv_story、chain、outpost、skills2、market_ops 仲有 5 處「檸檬」；聶小倩 title「骨灰想返鄉」；Vetala 新 trait 冇 zh 對照）；fix 套用說明退回（ng_src.py、ng_src2.py 係生成源，要先改源再 build、再重跑 jsgen）；劇本三檔 0 差異、0 舊字殘留。
- 12:15 [p76 收尾] selftest 34/34、full 418s SE 0；abform 69/2（陣型隨機，p76 無改戰鬥）待重跑核實
- 12:15 [p76 收尾] 打包版新檔驗收跑緊（p76 片段 男/女＋urg_flow 一條龍 男/女）→ docs/qa/p76/
- 12:17 [i18n s2] 六語切換＋語言表查詢（N/自動翻譯/fillText）＋按語言字型（fonts/l10n，主包唔帶、揀語言先下載）＋偽語言 +60% 已寫好；粵語/繁中 文字管線全量比對與改前逐字相同；跑外語截圖中
- 12:31 [p76 收尾] 回歸：mil 58/0；abform 69/2（兩次同數，戰鬥陣型）、onboard 70/1（guard 教程手指）——喺 75 基線 /tmp/wt75 重跑核實係咪舊問題
- 12:48 [p76 收尾] 回歸齊：p76 21/0×2、roster 8/0、p73 10/0、p74 6/0、p75 6/0×2、kpi 63/0、joss 76/0、urg 23/0、mil 58/0、rts 67/0、econ 25/0；abform 69/2、onboard 70/1 喺 75 基線一模一樣（舊問題，非 p76）。打包 urg_flow 男/女一條龍跑緊
- 13:17 [i18n s2] 完成：commit 77e9bd4b 推 origin/i18n（唔上線）；四語截圖 0 缺字、粵語/繁中管線零差異；報告 /home/claude/docs/qa/i18n_s2/report.md
- 13:37 [p76] 上線 ✓ live ver 76 md5 cd3e26999c6b62c7d24ca7564ed13b5a（main 4dadb6cc，hotfix60 5bc4b5ce）；報告 docs/qa/p76/report.md
- 13:5x [p77] 民俗修正已套（n30_lore_fix 13 key＋r2 補充：Kapre 雪茄、Mae Nak 青檸 5 處、聶小倩朽骨想遷葬、Vetala zh、餓鬼王去喉細如針、Tikbalang 改反轉衫）；源碼＋json＋jsgen 同步
- 14:2x [p77] 冥幣 A/B 輪流、輝哥分件動畫（ui/hui_rig.gd）、加入片段第一批 25 隻（24 隻播；推磨鬼冇戰鬥骨架照舊唔播）、竹篙鬼插曲 gi_galah(_f)＋荒村伏筆；p77 測試 83/0
- 14:3x [p77] 老闆補竹篙鬼設定 → 竹篙鬼插曲／加入片段關咗放 78；77 其餘（民俗修正、冥幣 A/B、輝哥動作、加入片段 23 隻、氣泡跟語言）重新打包 495bca34
- 14:3x [p77] 老闆補竹篙鬼設定 → 竹篙鬼插曲／加入片段關咗放 78；77 其餘（民俗修正、冥幣 A/B、輝哥動作、加入片段 23 隻、氣泡跟語言）重新打包 495bca34
- 11-30 14:3x [美術組 r15] 通用包裹照老闆參考圖重畫（衣箱＋紅藍衣袋，ChatGPT），封條／豎框留白待程序疊正確字體；art_pending/r15/cut/、README 有疊字位置
- 11-30 14:24 [美術組 r15] 審查表發佈 1796019859-c162：r14_parcel 換成 r15_parcel（衣箱＋紅藍衣袋）。待程序：封條／豎框疊正確字體（位置見 art_pending/r15/README.md），最右豎框原句要統籌核實
- 11-30 14:31 [美術組 r16] 包裹按老闆 14:28 改：衣箱 4:3 長方、衣袋封條跨袋口封住；art_pending/r16/cut/（yixiang、yidai_red、yidai_blue）；審查表 r15_parcel→r16_parcel 發佈 1796020271-981c；封條豎框仍留白待疊字
- 14:5x [p77b 美術+程序] 化寶爐通用包裹換衣箱/紅衣袋/藍衣袋輪流（commit 見 git log），p77b 6/0 0 SE；截圖 docs/shots/p77b/；通知 77 一齊打包。箱子三色衣箱（綠/藍/紫）做緊→審查表 r17_chest_*，等老闆審後入 78
- 14:4x [p77] 併入 d49b0229（衣箱／紅衣袋／藍衣袋）重新打包；修打包版 urg_flow 驗收腳本（漏 qaudit_test）
- 15:0x [p78 美術+程序] 箱子換衣箱造型：綠／藍／紫（程式按黃底換色，封條、金門環、金鑰匙保留），perf 43122878；p78chest 7/0 0 SE；截圖 docs/shots/p78/chest_panel.png；審查表發佈 r17_chest_g/b/p/panel（r16 包裹已記選用並移走）。等老闆審後隨 78 上線。
- 11-30 15:0x [p79 村長破紙] 紙＋Yuji Boku 毛筆字烘焙 assets/ui/kit/cunzhang_paper.webp，main.gd 接入；跑截圖中
- 11-30 15:04 [p79 村長破紙] commit f2bdfe51（perf，獨立 commit，未打包）；p79cz 男女 4/0；截圖 docs/shots/p79/；審查表 r18_cunzhang 已發佈 1796022234-fdef（表內待審：r18＋r17 三色衣箱 4 項）
- 15:2x [p77 收尾] /tmp/new77 核對＝d49b0229（menus/main/joss/manifest/story md5 同；冇 chest_yx、cunzhang）；跑打包版 selftest
- 11-30 15:2x [美術組 r19] 等級區公告欄設計稿：ChatGPT Plus（e3d5ff2f）已送出 5 款一張圖，生成中
- 11-30 15:3x [美術組 r19] 公告欄 5 款完成（art_pending/r19/，總覽 r19_sheet.jpg）；審查表加 r19_board_a～e、移除 r18_cunzhang，發佈；待老闆揀
- 11-30 15:3x [p78] 開工：worktree /home/claude/wt/p78（branch p78，由 d49b0229）；公告欄 A＋竹篙鬼重做；唔帶三色衣箱、唔帶 f2bdfe51 破紙
- 15:3x [p77 收尾] 打包版 selftest 34/34 SE 0；full＋回歸（p77 男女、p77b、joss、p63）跑緊；打包版一條龍男女（12:5x 開嗰兩條仲行緊，已到發展期 B）
- 15:4x [p77 收尾] 回歸 p77 男女 78/0、p77b 6/0、joss 76/0、p63 9/0；打包版 selftest 34/34、full 688s SE 0；一條龍 女 ok=8 bad=0 issues=0（到市集）、男 到市集段 0 SE 0 issue（3000s 時限截斷）→ 上線
- 15:46 [p77] 上線 ✓ live ver 77 md5 71c6b1b07c1fa0cec5058a7e29cd675f（main 75ba918f，hotfix60 d49b0229；冇三色衣箱／村長破紙）
- 15:5x [i18n s3prep] 已合 hotfix60 d49b0229（77）入 i18n，無衝突
- 11-30 [英文組 batch1] 名稱類完成：鬼名稱號 307＋物品技能地點 1642（i18n/en/batch1/names_ghost.json、names_item.json、notes.md），條數核對一致、0 非 ASCII、同中文同英文；待獨立審稿
- 11-30 15:5x [美術組 r21 自訂造型] 開工：盤點主角素材
- 11-30 [翻譯組-日文 batch1] 名稱第一批完成：names_ghost 307、names_item 1642 條（0 漏、0 空、glossary 一致），i18n/ja/batch1/；notes.md 列難點 10 項；待獨立審稿
- 11-30 15:5x [翻譯組-簡中] batch1（names_ghost 307、names_item 1642、ui 6779＝8728 條）完成 → i18n/zh_hans/batch1/；OpenCC 照用 7487、規則改 103、粵語原句重寫 963、殘留粵語／港台詞人工改 175；「」0、殘留繁體 0、glossary 不一致 0；待獨立審稿
- 11-30 15:5x [翻譯組-韓文] 大批第一批完成：names_ghost 307＋names_item 1642＝1949 條 → i18n/ko/batch1/（names_ghost.json、names_item.json、notes.md）；腳本核 0 漏 0 空 0 殘漢字、同詞一致；新詞建議入 glossary 見 notes；待獨立審稿
- 11-30 16:0x [美術組 r20] 盤點完：TODO_20261130.md（遊戲內實缺圖只有第 3 章 Tehlah 紙紮電動轎商品圖示；5 隻巡邏鬼 pg_* 冇戰鬥骨架屬程序；第 4–6 章市集美術已過審待程序接入）。Tehlah 圖示 Gemini 生成＋去底 art_pending/r20/mvi_c3_tehlah.png（160×160），審查表 r20_tehlah 發佈；r17 三色衣箱老闆已全部選用（07:26），已從表移走
- 11-30 16:2x [清理組] 移除 12 個已 push、乾淨嘅舊 worktree（分支保留）＋/tmp/edt 舊記錄＋live76.pck＋pycache；磁碟 2.2G→13G；清單見 /home/claude/CLEANUP_20261130.md（保留清單附理由）
- 11-30 16:2x [p78 收尾] p78galah 男女 15/0、p78lv 男女 13/0；cherry-pick 三色衣箱→39370648；跑回歸
- 11-30 16:4x [p78 收尾] 回歸 p77 男女 80/0、p77b 6/0、p78chest 7/0、joss 76/0、p63 9/0；prep 39370648→/tmp/new78
- 11-30 16:3x [p78 收尾] 打包版 selftest 34/34、full 314s SE 0；pck 有 chest_yx/lv_board、冇 cunzhang_paper/tehlah；跑打包版一條龍男女
- 11-30 16:5x [p78 收尾] 打包版一條龍 男 ok=8 bad=0 issues=0、女 ok=8 bad=0 issues=0（到市集）；mk78 完成；上線中
- 11-30 16:5x [p78] 上線 ✓ live ver 78 md5 c3092d7d616cc08d0483fcfca4ee036a（main d5913173，hotfix60＝p78 39370648）；報告 docs/qa/p78/report.md；/tmp/new78 已刪。本對話最後一版，收工。
- 11-30 17:4x [p79] Chrome 擴充連唔到（老闆用手機），ChatGPT 生成做唔到→保底：刪紗籠方塊（commit 見 p78 分支），p78galah 男女 15/0；截圖 docs/shots/p78/*galah*；未打包、未上線，等統籌
- 11-30 18:1x [p79] 上線 ✓ live ver 79 md5 064c99aac39e28bf67baa4554bee7f3e（main b537754e，hotfix60＝p78 6281fd6d）：竹篙鬼腳換老闆 ChatGPT 圖（插曲／伏筆／加入片段）；打包版 selftest 34/34 SE 0；開發版 p78galah 15/0；截圖 docs/shots/p78/m_galah_1_feet.png、m_galah_2_tall_neck.png
- 11-30 19:1x [美術組 galah_ks08] 內置瀏覽器 ChatGPT 係免費版、輸入框有老闆未送出草稿、冇上傳工具，冇生成；提示詞寫好 /home/claude/meeting/art_pending/galah_ks08/PROMPTS.md（參考圖 ref_KS08.jpg），交老闆自己生成
- 11-30 20:0x [p81] 上線 ✓ live ver 81 md5 fe6749fad8a1c68fc6862c7dd92f54e7（main 7f24ef96，hotfix60＝p78 ab2a1ced）：竹篙鬼換 KS08 紗籠版（ChatGPT 生成：竹腳見腳／伏筆／加入片段，紗籠全身＋頭像），插曲背景換夜晚竹林 bg_bamboo；之前 p80（褲版，main 64b2d3c1，md5 249e9e5e…）已被 81 取代；打包版 selftest 34/34 SE 0；開發版 p78galah 15/0；截圖 docs/shots/p81/，對比圖 meeting/art_pending/galah_ks08/compare_galah_ks08.png
- 2026-11-30 20:25 p82 上線：竹篙鬼正常高度≈阿福1.45倍、長腳等比例（大髀唔再拉瘦）、伏筆腳加粗；md5 8676ac4a990e6b42578a2959530946a8；main 0904efc4；p78=hotfix60=1c5d6a7f
- 2026-11-30 20:42 p83 上線：竹篙鬼紗籠圖／竹腳圖由原圖重新去底，再按老闆塗色標記清走頭髮縫灰塊、右手臂與衫之間白縫；冇跑測試（老闆指示）；md5 9bfc4af960457b9d273809535ff1f91d；main 3cad9eeb；p78=hotfix60=911647d1
- 12-01 [p84] 上線 ✓ live ver 84 md5 947d240985f700be90ef12cd48aa6816（main 5c3d554，hotfix60＝p78＝629275c）：加入片段 119 隻（冇骨架立繪整身演出）＋名鬼插曲 27 隻；打包版 selftest 34/34、full SE 0、一條龍男女 8/0；回歸 p76 21/0、p78galah 男女 15/0、joss 76/0
- 12-01 [p85] 開發：市集 4–6 章 26 台、派遣掣、zh_fill 2706 句、全部資源改版（A＋C）；market_test 144/0、p85mk 截圖 45/0、p85store 6/0、p74 6/0；第一次驗收被環境重啟打斷，重跑中（9e2e2fd）

## 2026-12-01 11:10 補丁 85 已上線（main 18dca71；源 553a11d＝hotfix60＝p78）
- 倉庫總覽改「全部資源」（老闆揀 A＋C）
- 建造／升級要時間（老闆 12-01）：撳「建造」即刻變「建造中」、升級變「升級中」，面板＋地圖（竹棚／進度條）都有；起 10 秒、升到 Lv L 要 5+4(L−1) 秒、鬼宅 ×1.5；離線照計。模組 game/build/bq.gd、bq_bar.gd；測試 p85bq_test.gd（32 項）。GB_TEST 預設秒起，GB_BQ=1 用真時間。
- 驗收：男女一條龍 0 錯（男主用 GB_BQ 真時間）、打包自檢 34 項、回歸 8 項全過。village_test 1 項、p56 6 項係舊有失敗（底包一樣），唔關事。

## 2026-12-01 12:4x 補丁 86 已上線（main 44cb8bc；源 286df7b＝hotfix60＝p78）
- 五隻巡邏鬼（推磨鬼、被賣鬼、聻、前女友鬼、二房東）戰鬥網格骨架：data/nat/patrol_ghosts.json "RIG"（漂浮走法、鬼尾、手），native/patrol_ghosts.gd rigs()（n30_rigs.run 之後登記）。加入片段照用 p84 立繪整身演出（core MeshAnim 要 Spr 清單，巡邏鬼圖唔喺清單，唔郁）。
- 測試 p85pg_test.gd（12 項＋3 倍解像度截圖：setup/ed56big.sh）。驗收：男女一條龍 0 錯（男主 GB_BQ 真建造時間）、打包自檢 34 項、full SE 0、回歸 4 項全過。
- 第 3 章 Tehlah 紙紮電動轎圖示（art/r20/mvi_c3_tehlah.png）仍喺審查表 r20_tehlah 等老闆揀；揀咗先上架 st_c3_tehlah。

## 2026-12-01 16:34 補丁 87 已上線（main f54bdc7；源 6f187b3＝hotfix60＝p78）
- 真 BGM 37 首（老闆 BGM 驗收清單通過，Mac ~/Desktop/BGM_Studio/outputs/approved）：core/bgm.gd＋data/bgm.json，assets/bgm/*.ogg（loudnorm −18 LUFS、vorbis q1，共 28MB）。村莊按章歌單（播完交叉淡入、唔重複），戰鬥 15 首、關卡 boss 打王 2 首、回陽間嚇人 3 首（jsgen/scare.gd 改 setMode scare；jsgen/battle.gd boss 關 setMode boss）；劇情／辦公室照舊合成。設置→支援加 MiniMax-Music3 註明。測試 p87bgm_test.gd（13 項）。
- 第 3 章 Tehlah 紙紮電動轎上架；長臂凍檸茶→長臂凍青檸茶；Mae Nak 凍茶圖示／攤位果片改青檸綠（只改色），商品改凍青檸茶。
- 驗收：男女一條龍 0 錯（男主 GB_BQ）、自檢 34、full SE 0、回歸 bgm／market／bq／joss 全過。
- ⚠ 補丁大小 101,139,840 bytes（上限 100MiB＝104,857,600），下個補丁可能超：要考慮出新底包。
- 英日韓第二批翻譯＋獨立審稿已完成（i18n/*/batch2/quest.json、review_b2.md），審稿拍板項未整理入清單。
- 清單待老闆：v87 驗收 3 項、d_skin3 皮膚 v3。

## 補丁 88（2026-12-01 21:29 上架）
- 源碼 4762622：市集攤位圖 78 張（第 3–6 章，含 Tehlah）換成用戶 PS 清理好的版本（先自動清一輪 3efb628，再由用戶 PS 修）。
- 驗收：男女新存檔流程 0 錯誤；自檢 34 + full 通過；回歸 bgm 13/13、market 144/144、bq 32/32、joss 76/76。
- 補丁大小 101,125,952 bytes（上限 104,857,600），下一個大補丁要考慮新底包。
- 注意：/tmp/run88.sh 用 sed 87→88 會把測試檔名改壞（p88bgm_test.gd 不存在），以後複製 run 腳本要只改輸出檔名。

## 2026-12-02 05:50 翻譯（老闆：專注翻譯；皮膚做好直接上架；摳圖翻篇）
- 第二批 7 項拍板全照建議 → DECISIONS 11–17。清單已清空。
- 跨批同步 en/ja/ko 三個 agent（BRIEF_SYNC.md；日文含女主版招募對白 quest_f.json）。
- 第三批＝劇情 story 3878＋女主版 fem 357＝4235 條、8.6 萬字；分 4 part（batch3/in_1..4.json）；en/ja/ko/zh_hans 各 4 個譯者 agent（BRIEF_TR.md）。譯完逐份派另一個 agent 審（BRIEF_REVIEW.md）。

## 2026-12-02 翻譯進度（統籌）
- 第一、二批：四語跨批同步完成（DECISIONS 1–17）；日文女主版招募對白 quest_f.json。
- 第三批 劇情＋女主版 4235 條＋補譯 3b 943 條：四語譯、審、跨 part 統一完成。
- 第四批 閒聊 6008 條：四語譯、審、統一完成。
- 第五批 資料說明 3080 條：四語譯、審、統一完成。
- 第六批 介面 6588 條（簡中增量 602）：四語譯完，審稿進行中。
- DECISIONS 共 34 條（大部分統籌裁定，冇新增要老闆拍板）；程序組事項全部記入 i18n/ARCH_TODO_prog.md。
- 未做：程序接入（i18n 分支語言表合併、拼接碎片改整句模板、dict_key 顯示表、L()/T() 包裝）；遊戲正式名英日韓（第 29 條待老闆定）。
- 12-02 09:xx 第六批四語審稿＋跨 part 統一完成（en 117、ja 67、ko 65 條統一改動，亂葬崗 gycheck 三語 0 不符）；第七批 84 條四語譯審完並併入 batch1/batch2（names_item 1711、names_ghost 318、quest 784）。DECISIONS 至 37 條。程序組事項見各語言 batch6/CONSOLIDATE.md 及 ARCH_TODO_prog.md；中文組：vfx_cat「胖」→龐、Mae Nak 摘芒果→青檸（待機）、第四批 7 句芒果對白待定、rb.gd 佔位對白、突破說明矛盾。
- 12-02 08:28 老闆：背景音樂整體細聲唔好壓過音效 → [p89] Music 音軌 ×0.45（源 wt/int aa7e270），驗收中。

## 補丁 89（2026-12-02 09:1x 上架）
- 源 aa7e270（＝hotfix60＝p78）：老闆「所有背景音樂細聲啲，唔好壓過音效」→ prefs.gd MUSIC_TRIM 0.45（Music 音軌 ≈ −7dB，真 BGM＋合成氛圍都減；滑桿照用，舊存檔自動生效）。
- 驗收：男女一條龍 8/0、自檢 34、full SE 0、回歸 bgm 13/13、market 144/144、bq 32/32、joss 76/76、settings 16/16。
- main c6bd427；md5 bab03de1841264f7dccf88c5ca79a493；大小 101,126,176（上限 104,857,600）。

## 2026-12-02 12:2x 多語言接入
- 第一期完成（wt/i18n 分支 i18n：cba7dff、0104eec）：語言表 brotli、DB.loc 六語、N/L/Lf 查表、TranslationServer／Ctx／DOM 顯示層、Noto SC/JP/KR 子集、設置「語言」六掣、i18n_test；繁中粵語 243,660 行逐字節不變；回歸全過。報告 i18n/PROG1_REPORT.md。
- 補丁大小：全部入補丁會 115MB 超限 → 統籌定「語言包按需下載」，唔出新底包（唔使老闆重裝 APK）。
- 第二期四組並行：A 基建收尾（語言包、共用 key、launch、圖上字）wt/i18n；B native 大檔 wt/i18n_b；C native 其餘＋亂葬崗公平 wt/i18n_c；D game/ui wt/i18n_d。brief：i18n/BRIEF_PROG2.md。新模板句由翻譯組另譯審。

## 補丁 90（2026-12-02 14:3x 上架）
- 源 eeafbb4（＝hotfix60＝p78）：頭七大遊行美術組 GhostBattles_NoFeet.zip — 12 隻死因鬼無腳版（腰上逐像素同原圖、尺寸不變）；data/n30_rigs_def.json 12 隻 legs→tail（冇 loco 嘅車禍／榴槤／夜死改 float，蛇毒 snake 掛 body）。測試 tools/tests/p90nf_test.gd（3 組 30/0，截圖 docs/shots/p90/nf/）。
- 驗收：男女一條龍 8/0、自檢 34、full SE 0、回歸 bgm 13、market 144、bq 32、joss 76、settings 16 全過（nf90 重跑因排隊被跳過，同碼已喺開發版跑過 30/0）。
- md5 1193856f4c0ffc7cc8184b4cb4e201e9；101,872,000 bytes。

## 2026-12-02 16:xx 多語言版合併（老闆：完成手上工作後打包上傳，之後全組暫停，老闆親測）
- wt/i18n 分支 i18n＝e579a92：A(d071f99)＋B(65251d7)＋C(a1c372c)＋D(efc55ee)＋p84(p90 eeafbb4) 合併零衝突；第八批 dictkey＋模板（tpl_main／tpl_fem_f）入表；build_tables 保留 B 組 old_fragments_B（新 201 條 B 模板未譯，外語用舊碎片）；覆蓋 98.9%；字型子集重出 10.65MB。
- 發佈：prep.sh（SRCREPO=wt/i18n）→ mk_langpacks.py（唔好用 mkpatch.sh）。
- 未做（老闆測完再定）：B 組 201 新模板翻譯、ARCH_TODO_prog 剩餘小項、中文組確認事項。

## 補丁 91（2026-12-02 18:4x 上架）多語言版
- 源 i18n dc4a756（＝hotfix60＝p78）：A/B/C/D 合併＋p89/p90＋第八批譯文；語言包四個（en 1.64MB、ko 2.87、zh_Hans 5.85、ja 6.11）按需下載，英文同 index 都改入語言包（補丁 104,478,080，上限餘 0.38MB——下個補丁一定要出新底包 0.10.3 或者再減）。
- 驗收：打包版男女一條龍 8/0、自檢 34、full SE 0；編輯版回歸 bgm 13、market 144、bq 32、joss 76、settings 16、p90nf 10、i18n unit 289/0、shots 26/0；英文語言包模擬（剝走英文檔嘅底包→伺服器下載→掛上→英文標題）通過。
- main 5981501；md5 32ab3eb18133c31bb193b0dd41e068f2。
- 老闆指示：上傳後全組暫停，老闆親測。未做：B 組 201 新模板翻譯、ARCH_TODO_prog 餘項、中文組確認事項、新底包。
