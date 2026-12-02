# 程序組第二期 A 組報告：基建收尾（2026-12-02）

分支 `i18n`（worktree `/home/claude/wt/i18n`），由第一期 0104eec 開。commit：`7cbf53e`（主體）、`b55ea9e`（粵語原句重砌）、`d071f99`（開機畫面外語縮字、文字速度外語版面、設置說明斷行）。
**冇 push、冇上線、冇郁 keystore、冇郁 B/C/D 範圍嘅檔。**

---

## 一、做咗乜（對應 BRIEF 七項）

### 1. 語言包（補丁大小）
- **做法**：簡中／日／韓嘅字型（Noto CJK SC／JP／KR 子集）＋語言表 `data/i18n/<loc>.json.br`＋日韓 Dato' 金匾變體圖唔入補丁，做成每語一個 pck，同補丁放同一個更新目錄（`godot-update/`，同 version.json 一齊）。英文（拉丁字型 0.1 MB＋表 0.54 MB）、index（0.64 MB）、開機小字庫、泰文／天城文後備直接入補丁。繁中／粵語唔使下載。
- **遊戲端** `core/langpack.gd`（新檔，冇 class_name，DB 用 load()）：
  - 補丁入面 `res://data/i18n/packs.json`＝{packs: {loc: {file, md5, size}}}；已下載記喺 `user://lang/state.json`。md5 同 packs.json 一樣先掛（`load_resource_pack`），**補丁更新後語言包 md5 唔同＝自動重下**；內容冇變（md5 一樣）就唔使重下。舊版語言包下載新版後刪走。
  - 編輯器／底包已有檔（ResourceLoader 搵到）＝唔使下載（所以編輯器測試、web 版照舊）。
  - 下載畫面：目標語言寫（字型＝該語言開機小字庫），進度條＋MB＋百分比；30 秒冇數據當斷線；md5 校驗；失敗出「重試／取消」（開機自動下載時係「重試／先用繁體中文」）。
- **DB**：開機想用簡中／日／韓但語言包未有（或者版本唔對）→ 先用繁中開機（唔改設定），自動下載，好咗即時切換（第 4 項重砌）；失敗＝留喺繁中、可重試，下次開機會再試。設置撳語言：語言包未有就彈下載畫面，下載好先切、先記設定；失敗／取消＝留喺而家語言（揀緊英文時撳日文失敗唔會彈返繁中，呢點同 brief「退回繁中」略有唔同：開機時退繁中，遊戲中退「而家語言」，覺得較合理，請統籌確認）。
- **打包工具** `tools/i18n/mk_langpacks.py`（取代 mkpatch.sh 嗰步）：每平台 pck 同底包清單 diff → 抽走語言包檔（連 .godot/imported 入面嘅 fontdata／ctex，經 .import remap 對返）→ 每語打 `lang_0102_<loc>_<md5 前 8>.pck`（Android／Linux 內容一樣，共用一個檔）→ 寫 packs.json 加入補丁 → 打補丁 → version.json：`base[0.10.2][平台]`（同 mkpatch 一樣）＋頂層 `"lang"`（現用語言包清單；舊版 Boot／launch 唔睇呢欄）；冇再用嘅舊語言包自動刪。
- **實測大小**（7cbf53e 打包，對 0.10.2 底包）：

| | bytes | 備註 |
|---|---:|---|
| 補丁 90（android／linux 一樣） | **103,520,000** | 上限 104,857,600，尚餘 1,337,600；p89＝101,126,176，**+2.39 MB**（< p89+3MB） |
| 語言包 zh_Hans | 5,320,224 | 11 檔 |
| 語言包 ja | 5,652,640 | 13 檔（連金匾變體圖） |
| 語言包 ko | 2,813,280 | 13 檔 |

  輸出喺 `/tmp/A/patch/`（未上線）；version.json、langpack_report.json 抄咗去 `/home/claude/docs/qa/i18n2A/`。
- **本機模擬更新伺服器完整流程（打包版）**：`/tmp/A/sim/run_sim.sh`＋`/tmp/A/sim/t/sim.gd`，底包用 p89 打包 pck（0.10.2＋舊開機畫面／舊 DB），伺服器 `setup/liveupd/srv.py`（限速／404）。結果（log：`docs/qa/i18n2A/sim/sim_log.txt`，截圖 `docs/qa/i18n2A/sim/`）：

| 情景 | 結果 |
|---|---|
| 1 舊玩家設定日文，底包舊開機畫面即場裝補丁 90（限速 1.5MB/秒）→ 新 DB 自動下載日文語言包 → 掛上 → 日文標題 | ✓（SE 0）。測試腳本一項「開機應該先繁中」判斷落空：語言包喺補丁下載期間已經並行落完，gdrun 開始時已經係日文——流程正確，係測試時序假設 |
| 2 再開：直接掛已下載語言包，唔再下載，日文 | ✓ |
| 3 語言包 md5 唔對（模擬補丁換咗語言包）→ 自動重下 → 日文 | ✓ |
| 4 伺服器冇語言包（404）→ 繁中開機＋「再試行／今は繁體中文で遊ぶ」→ 撳後者 → 繁中標題 | ✓ |
| 5 冇網時喺設置撳韓文 → 失敗、取消＝留繁中；網絡返嚟再撳 → 下載、切韓文、設定記低 ko | ✓ |
| 6 英文：入補丁，唔使下載 | ✓ |

### 2. 共用 key 拆開（一字多義）
- 新接口 `DB.K(id, 中文, 粵語="", alt="")`：繁中／粵語原樣回傳（同舊寫法逐字一樣，唔經 N）；外語查 `ctx.<id>`（女主先查 `ctx.<id>@f`）→ alt 嘅譯文 → 冇就出中文＋零寬字（顯示層唔會再譯成錯義，例如姓 Kwan）並記缺譯。內部比較照用中文。
- 登記表 `tools/i18n/ctx_keys.json`（id、中文、refs、說明、暫譯）；`build_tables.py` 收 `ctx.<id>` 入表，翻譯組用 key `ctx.<id>` 交正式譯文會蓋過暫譯。
- **已改（A 範圍）**：設置面板所有「關／開」開關（`ctx.toggle_off／on`，英文 Off／On，唔再係 Kwan）、文字速度「慢／中／快／即時」（`ctx.speed_*`，`prefs.gd speed_names()`；「快／慢」同技能圖示字共用、「中」係字典鍵）。
- **範圍外（已登記 ctx id，請統籌合併後叫對應組改用 `DB.K`，冇改佢哋嘅檔）**：

| ctx id | 中文 | 要改嘅位置 | 組 |
|---|---|---|---|
| toggle_off／toggle_on | 關／開 | ui/perf_mode.gd:22、game/outpost/mv_plus.gd:574、:586 | D |
| fear_tag／nofear_tag | 怕／不怕（顯示；內部照比中文） | ui/scare_select/sc_select.gd:69、game/rts/abil.gd:1379、rts_sim.gd:244 | D |
| 〃 | 〃 | native/scare.gd:884、rework.gd:249 | C |
| 〃 | 〃 | native/station.gd:150/151/361/560 | B |
| idle_tag／level_tag | 閒著／等級 | ui/main.gd:1140/1141/1177、ui/menus/menus.gd:247/260、game/garrison/gr_panel.gd:289、gr_scene.gd:1034 | D |
| 〃／daily_tag | 等級／陰間日常 | native/game.gd:1487、native/presence.gd:647、native/skits.gd:485/623；menus.gd:440（D） | C |
| scare_stat | 驚嚇（數值標籤，韓공포） | sc_select.gd:125、sc_run.gd:303（D）、native/scare_squad.gd:471（C） | D/C |

  其他共用 key 嘅正確拆法係整句模板，唔係 ctx（屬各組拼接清理）：「第」「第 」（patrol.gd:318、street.gd:2339、tower.gd:132/177）、「三分」（rivals.gd:127/416，冼小姐評分選項另開 ctx 或模板）、「趕走了！」「 冥幣」（station.gd:144/365/561、street.gd:3805）、「告急」（mv_war.gd:581/847）、「加持」站崗句（street.gd:3770 → `叫{name}加持`；roles.json SUB 小類照用現 key）、「好」（tavern.json 稀有度標籤 vs 隨機名用字）、技能／狀態圖示單字「分盾攻快慢手」（ab_icon.gd、chain_panel.gd、eq_ui.gd、rts_view.gd:861、st_street.gd:81／street.gd:741/3425「/分」＝每分鐘）——呢批圖示字建議 D 組開一個 `ab_icon` 專用顯示表（ctx id 可以照 `abicon_<key>` 登記）。

### 3. 開機畫面 launch.gd 自帶細表
- 全部 23 句（檢查更新、下載更新（更新 %d）、MB/秒、約 %s、重試、先玩目前的版本、遊戲檔案有問題…）經 `_bt()` 查細表 `BOOT`；語言判斷同 DB 一樣（GB_LANG → ui/lang → 舊 dialogue_lang → 舊玩家／測試＝繁中 → 手機語言）。**繁中、粵語原句照出、字型照舊**（`_bt`、`_font` 直接返原值）。
- 細表由 `tools/i18n/build_boot.py` 由語言表生成（全部係翻譯組已有譯文；「　約 %s」日文用譯者嘅「残り約 %s」），唔係手寫。語言包下載畫面（langpack.gd）同一做法；嗰 6 句新句用 prog_extra.json 暫譯。
- 字型：開機畫面喺語言包之前，所以另做「開機小字庫」`fonts/i18n/boot/<loc>/`（只收兩個畫面用到嘅字＋ASCII，該語言地區字形，ja 212K／ko 116K／簡 160K），繁中字型做後備。外語長句自動縮字（最細 12）。
- 注意：launch.gd 改咗要下一次開機先生效（佢喺補丁載入前已經載入）；第一次裝補丁 90 嗰次開機畫面仍係舊版繁中（模擬情景 1 見到），之後先係外語。

### 4. 切語言即時刷新
- 外語時 N()／L()／Lf()／K() 交出去嘅字記低「譯文 → 原參數」（L() 繁中／粵語都記，輸出唔變）；切語言時行成棵樹，Label／Button／RichTextLabel（連 tooltip）嘅字如果係舊語言交出去嘅，就用同一組參數喺新語言再砌；粵語模式 L(粵語原句) 交出原句本身都識還原；切去粵語時 N(中文) 嘅字用 index 搵同 key 嘅粵語原文。之後通知翻譯／主題、`Main.refresh()`、全部 CanvasItem `queue_redraw()`（Ctx 直接畫字嘅畫面重畫）。
- 繁中↔粵語之間切換照舊唔重砌（同改造前行為一樣，避免郁到繁中粵語）。
- 標題畫面：聽 `DB.loc_changed` 重砌主掣、Logo 副題；設置面板：聽 `loc_changed` 重砌本頁（語言包下載完先切都會更新）。
- 記唔到嘅：拼接成嘅長句（各組改 Lf 之後就記得到）、DOM 卡（ui/dom_view，D 範圍）——要等該畫面自己刷新。

### 5. 女主版代名詞
- 機制已有（第一期 `key@f`，任何語言都收）；今期掃描：原句提到主角（阿福／少爺／{主角}／陳大福）、冇 fem.json 女主版、而家譯文用咗男性代名詞嘅句——**英 118、韓 15、簡中 100**，共 143 條列入 `new_templates_A.json`（kind＝fem，附而家譯文、key_f）交翻譯組逐句判斷（唔係指主角就唔使交）。簡中嗰 100 條繁中底本本身都寫「他」（女主模式繁中一樣係「他」）→ 標明先交中文組補 fem.json。「少爺→Miss／お嬢さま／아가씨／大小姐」第一期 `_rename_loc` 已換。

### 6. 圖上字
- **標題主掣**：外語用程序抹走字嘅同一塊「加班」黃牌木板 `assets/spr/btn_blank2.webp`（`tools/i18n/art_blank.py`，由 btn_cont2 inpaint＋借回蠟筆紋理）＋疊譯文（serif 900、米白字深啡描邊，長句縮字）；繁中粵語照用原圖。
- **Logo**：英文、韓文 Logo 下面疊遊戲名副題（跟語言表：Ghost Battles／과로귀 대작전；正式名 D29 未定，改表即跟）；日文、簡中睇得明漢字 Logo，唔疊。
- **Dato' 金匾**：story_cg.gd 屬 D 範圍，所以唔疊字，改做按語言換圖：`Spr.key_for()` 外語時有 `<key>@<loc>` 就用（core/spr_impl.gd）。`tools/i18n/art_dato.py` 抹走「拿督」（連雕刻陰影，逐行借木紋）、用 Noto Serif CJK Black 寫同款鎏金浮雕字，出 `cg_dato_plaque@en／ja／ko.webp`（英 Dato'、日 ダト、韓 다토＝glossary 定譯，暫入 prog_extra；簡中同繁中都係「拿督」唔使換）。截圖 `docs/qa/i18n2A/dato_*.png`。**美術組／老闆如要更靚可以直接換呢三張圖**。

### 收尾（d071f99）
- `ui/launch.gd`：開機畫面狀態字外語時按畫面闊度縮字（19 → 最細 12；縮到 12 仍超出會出界，暫時冇見到咁長嘅句）；繁中粵語唔郁。
- `ui/settings/settings_panel.gd`：外語「文字速度」四粒掣原本放標題右邊用闊度 0，但 fit_text 外語會開 clip_text，掣冇最小闊度 → 壓扁成四條幼線（前同事 14:37 截圖見到）。改為外語時同「解析度」一樣：標題下面一行、四粒掣平均分滿（每粒約 80px）；繁中粵語照舊放右邊、闊 50，版面不變。另外語設置說明改 WORD_SMART 斷行（英文之前喺字中間斷 "afterea ch"），繁中粵語照舊 ARBITRARY。
- `i18n_a2_test.gd` 加檢查：外語有 SpeedSeg、每粒掣 ≥ 60px；繁中冇 SpeedSeg。

### 7. 字型
- 鬼母語原句泰文、天城文：Noto Sans Thai／Devanagari（SIL OFL 1.1，原檔＋OFL.txt 放 `tools/i18n/fonts_src/`），只收遊戲用到嘅字（泰 24、天城 19），保留排版特性，五個角色各一份（合共約 30 KB），做**外語字型**後備（Ctx._loc_file）。**繁中／粵語字型冇加後備**（第一期證實加後備會郁行高），繁中粵語照舊靠手機系統字型。
- 第一期提嘅符號 ✕✦▸⏱▾⚑：唔喺 Noto CJK，未處理（繁中都係靠系統字型，同舊版一樣）。

## 二、交翻譯組：`godot/tools/i18n/new_templates_A.json`
- ctx 12 條（6 條設置用、有暫譯請覆核；6 條範圍外位置用，部份有譯者已定譯）
- boot 6 條（語言包下載畫面，暫譯）、image 1 條（拿督）
- fem 143 條（見第 5 項）
- 重生：`python3 tools/i18n/mk_new_templates_A.py`。

## 三、測試結果

**繁中、粵語不變**
- textdump（全部底本句 × 繁中／粵語 × 男主／女主／自改名，N／L／Lf）：同第一期基準（`/tmp/dump_base.txt`，改造前 aa7e270）共同 211,434 個 key **逐字一樣，0 差異**；新多嘅 24 行係新加句。
- glyphs（用第一期 index 揀字，五個字型角色＋主題字型＋Ctx.fillText 共 10 版）：同改造前 `/tmp/gl_base` **逐點一樣**。
- cmp 截圖（繁中、粵語 × 標題／設置／村莊／對白／劇情回顧／名冊／商店／寶箱／圖鑑）：同第一期一樣，差異只喺會郁嘅位（主角待機、霧、螢火）同第一期已知嘅設置語言列；`/tmp/A/cmp_new/`。

**A 組自檢** `tools/tests/i18n_a2_test.gd`（截圖 `/home/claude/docs/qa/i18n2A/`）：**ok=137 bad=0，SCRIPT ERROR 0**（d071f99，編輯器）
- 內容：K() 四語＋繁粵原字、未登記 fallback 唔會譯成姓、切語言重砌（en→ja→粵→ko→繁中，N/L/Lf/K 四種）、金匾六語圖鍵、編輯器唔使下載、開機細表、開機小字庫四語零缺字、泰文／天城文後備、繁中字型後備冇變、標題主掣／副題六語＋開住即時切換、設置開關／文字速度五語＋開住切語言重砌、語言包下載畫面（進度／失敗）、開機畫面五語。

**回歸**（打包版用最終 d071f99 重新匯出 `/tmp/A/newF`（prep.sh，0.10.2）；編輯器版＝d071f99）：

| 測試 | 結果 |
|---|---|
| 打包版一條龍 男主（GB_BQ=1） | ok=8 bad=0 issues=0，SE 0，截圖 157 |
| 打包版一條龍 女主（OB_FEM=1） | ok=8 bad=0 issues=0，SE 0，截圖 151 |
| 打包版自檢 34 項（繁中）＋ full_run | 34 項全 OK，SE 0；full done 325 秒，SE 0 |
| 打包版自檢 34 項（日文開機 GB_LANG=ja） | 34 項全 OK，SE 0 |
| i18n_test unit／shots | ok=120／26，bad 0 |
| settings_test logic／ui | ok=16／32，bad 0 |
| market_test／joss_test | ok=144／76，bad 0 |
| p87bgm_test／p85bq_test（ed56） | ok=13／32，bad 0 |
| i18n_test cmp（繁中、粵語 10 個畫面，`/tmp/A/cmp_fin/`）同 cmp_new 比 | 設置兩頁只差面板外背景動畫（y≈946–964）；標題、村莊、對白差異全部係會郁嘅位（主角待機、霧、螢火）；商店 0 差異。繁中粵語版面不變 |

（前同事打包版一條龍男女主用 7cbf53e 都過咗：ok=8 bad=0。）
語言包模擬更新流程冇重跑：收尾只改開機畫面外語縮字同設置版面，冇郁 langpack.gd／DB／打包工具；補丁大小只多幾 KB（d071f99 Linux.pck 比 7cbf53e 大 1,216 bytes），離上限仍有約 1.3 MB。**正式出補丁時請統籌用最終 commit 重跑 `prep.sh → mk_langpacks.py`**（`/tmp/A/patch/` 係 7cbf53e 版）。

## 四、檔案
- 新：`core/langpack.gd`、`tools/i18n/{mk_langpacks.py,build_boot.py,ctx_keys.json,art_blank.py,art_dato.py,mk_new_templates_A.py,new_templates_A.json,fonts_src/}`、`tools/tests/i18n_a2_test.gd`、`assets/spr/btn_blank2.webp`、`assets/spr/cg_dato_plaque@{en,ja,ko}.webp`、`fonts/i18n/{boot,thai,deva}/`
- 改：`core/db_impl.gd`（K、語言包、重砌）、`core/ctx.gd`（泰／天城後備）、`core/spr_impl.gd`（按語言換圖）、`ui/launch.gd`、`ui/settings/settings_panel.gd`、`game/settings/prefs.gd`、`ui/title/title_view.gd`、`tools/i18n/{build_tables.py,build_fonts.py,prog_extra.json}`、語言表／字型重建、`assets/spr_manifest.json`（加三個金匾變體鍵）
- 重建次序：`build_tables.py → build_boot.py → build_fonts.py → art_dato.py → mk_new_templates_A.py`；出補丁：`prep.sh` 之後用 `mk_langpacks.py`（唔好再用 mkpatch.sh，否則語言包檔會入補丁、超上限）。

## 五、交統籌／其他組
1. 上線時 version.json 同目錄要一齊放三個 `lang_0102_*.pck`（同補丁一齊推）；GitHub Pages 單檔都 < 6 MB。
2. 範圍外 ctx 改位見第 2 項表；B/C/D 改完 Lf 模板後要重跑 `build_tables.py → build_boot.py → build_fonts.py`（字表變咗要重出語言包字型）。
3. `ghost-battles/i18n/tools/extract.py`（專案外副本）冇改；用專案內 `tools/i18n/extract.py`。
4. 語言包下載畫面失敗時標題仍寫「下載語言包」，下一行寫失敗原因——如要分開標題可以再改。
5. 開機畫面第一次（舊 launch.gd）仍係繁中，屬熱更新限制。
6. 設置分頁掣日文「ストーリー」截尾成「ストー…」（分頁掣窄，fit_text 縮到 70% 仍放唔落）；可以考慮日文用短譯（例如「物語」）——屬翻譯組／統籌決定，冇改。
