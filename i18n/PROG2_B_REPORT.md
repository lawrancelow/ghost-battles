# 程序組第二期 B 組報告：native 大檔多語言清理（2026-12-02）

分支 `i18n_b`（由 0104eec 開），worktree `/home/claude/wt/i18n_b`，commit **`65251d7`**。
（前一位同事做到一半被中斷、冇 commit；我接手睇清 diff、補完餘下部分、重跑全部驗證後一次 commit。）
**冇 push、冇上線、冇郁 keystore；冇改 C 組（station_foes.gd 等）、D 組（game/、ui/）、A 組（core、data/i18n、tools/i18n 原有檔）嘅檔。** 同 i18n_c／i18n_d／i18n（A 最新 d071f99）試合併：冇衝突。

---

## 一、做法

新增 `godot/native/tower_i18n.gd`（`const I18 = preload(...)`，唔係模塊、唔使入 ACTIVE），B 組五個檔共用：

| 函數 | 用途 | 繁中／粵語 | 外語（簡英日韓） |
|---|---|---|---|
| `F(模板, {k: 值})` | 整句模板（樓裡有鬼呢類粵語原句冇 T() 嘅位） | `fill()`＝原本拼法，逐字一樣 | 先查整句模板譯文再填值；值係中文（鬼名、物品、地名）就經 `N()` 譯；`[x]`＝已譯好原樣填。**模板未譯**：按 `{k}` 切開、字面碎片逐段查表（＝改前拼法，唔會比改前差） |
| `TT(粵, 中, {…}, frag)`（street／station_foes 式 `T()`） | 原本 `T(已代入數值嘅成句)` 或 `T(碎片)+值+T(碎片)` | 照原本經唔經 `T()` 嘅次序拼（frag＝true 先 T 模板後填值） | 同上 |
| `S(句)` | 之後會再拼／會截字嘅單句 | 原樣 | 即刻查表 |
| `join／sep／slash／gap／colon` | 「、」「／」join、全形空格、全形冒號 | 原字 | 英韓 `, `／` / `／兩個半形空格／`: ` |
| `big(v, 萬)` | 「1.5萬」 | 原樣 | 英日韓 `15.0K`；簡中 `1.5万` |
| **`floor_name(港式樓層名)`** | 樓層名（見第二節） | 原樣 | 按當地計法生成 |

- 改咗嘅檔：`native/street.gd`、`native/tower.gd`、`native/tower_unit.gd`、`native/tower_lift.gd`、`native/station.gd`（約 200 處拼接碎片改模板：飄字、toast、HUD、任務、結算、設備卡、派鬼卡、有名鬼卡、站崗面板／實況／log、入屋 HUD…）。
- `tower.gd crText`：原生 `TwRun.cr_text` 直接 `draw_string`（唔經 Ctx），外語喺度 `DB.tx()`；`wrapT` 外語先成句翻譯，英韓按空格斷行（唔喺字中間斷）。
- `street.gd posN()`：崗位內部名「牆位3／路位3」外語用模板顯示（內部名照留中文）；地圖資料格名（茶水間牆…）查表。
- 「、」join、全形冒號／空格、萬→K 全部按語言（B 組範圍內 grep：冇剩中文 `replace／begins_with／contains／find`、冇剩寫死 `"、".join`、冇 `draw_string`）。
- **新模板句冇自己譯**：201 條列入 `godot/tools/i18n/new_templates_B.json`（`key／zh_hant／yue／refs／note`；note 有參數說明＋「改前碎片譯文拼出嚟」四語參考，未審）。重生：`python3 /tmp/bwork/gen_nt.py`（要 `/tmp/bwork/ex_old`＝0104eec 抽字結果）。

## 二、接手後補完嘅部分

1. **港式樓層名表（D 組交嚟）**：`BLD.levels`＝地庫／地下／一樓…十樓／天台。日韓表「地下」「一樓」都譯 1階／1층（撞名，DECISIONS 33、韓 glossary §K-6、日 review_p4 都要求程序按語言生成）。`I18.floor_name()` 按位置生成：
   - 英：Basement／Ground Floor／1st Floor…10th Floor／Rooftop
   - 日：地下／**1階（＝地下）／2階（＝一樓）**…11階／屋上
   - 韓：지하／**1층／2층**…11층／옥상
   - 簡中：地库／地下／一楼…十楼／天台（大馬／港式寫法，冇撞名）
   - `tower.gd` 加 `fln(f)`，全部 11 處 `FLN[...]`（任務、飄字、對講機、收數佬、細地圖樓層字）同 `tower_unit.gd` 3 處改用；做參數時用 `[x]`（唔再經 N()）。unit 測試逐語言核對 13 層、冇撞名。
2. **tower_lift `u.msg`（D 組交嚟）**：`flash()` 外語先 `N()`（有 key 先譯；`I18.F` 出嚟嘅已譯句照用），因為 D 組 tw_run 直接畫 `u.msg` 唔經查表。
3. **station_foes.gd 還原**：前同事改咗，但 C 組 `a1c372c` 已改同一處（屬 C 範圍），為免合併衝突我還原咗，B 組冇郁。
4. **防止抽字工具誤標**：`extract.py` 會將 `x == "中文"` 標成 `internal_cmp`（之後 N() 唔譯）。`floor_no()`／`posN()` 嘅比較字面改用 `\u` 寫、獨立一行，重抽後核對：舊 key 冇一條新增 internal_cmp／dict_key 標記（前同事版本會令「牆位」「路位」被標 internal_cmp，已修）。
5. 自檢 `godot/tools/tests/b18_test.gd` 加 `unit` 模式；`shots` 收字改為「顯示層查表後」先判斷殘留（原本收飄字原文，會誤報）。

## 三、驗證（全部經 gbslot）

| 測試 | 結果 |
|---|---|
| **繁中／粵語逐字不變**：`b18_test dump`（固定劇本行樓裡有鬼組屋＋老店屋 3,800 格×2、入屋、故事／結算面板、陽間街地圖／地盤／起設備卡／升級卡／加持卡／有名鬼卡／放人入場、站崗 entry／panel HTML），改前（/tmp/b_base＝0104eec）vs 改後 | 每語約 17,460 行、680 句不同字：**繁中、粵語字句集合完全一樣**（粵語連次數都一樣；繁中只差陽間街「下一組 24／25 秒」實時計時數字，係時間差唔係字） |
| 改動 hunk 漢字集合檢查（chk_diff.py） | 183 hunks，0 處新舊字面漢字唔同 |
| `b18_test unit` | **57/0**：繁中粵語模板拼法＝改前、樓層名原樣、join／標點／萬原樣；四語樓層名逐層核對＋冇撞名、模板查表、萬→K、英韓分隔符 |
| 原生 vs 轉譯版對照 xc（tower、station、street_s3／t4a／t4c／t4r／t4t／t5／crui／devfx） | 全部 bad=0（tower 1380、station 416、street_s3 1425、t4a 3246、t4c 906、devfx 803…），SE 0 |
| xc street_t4q／t4s | 測試腳本本身 `J.G.S.ghosts[1]` 越界（存檔得一隻鬼）；**改前 0104eec 一樣報錯**，同本分支無關 |
| 一條龍 flow 男主（GB_BQ，編輯器版） | **ok=8 bad=0 issues=0 fills=0 SE 0 截圖 156** |
| 一條龍 flow 女主（OB_FEM） | **ok=8 bad=0 issues=0 fills=0 SE 0 截圖 156** |
| i18n_test unit（第一期） | 120/0 |
| `b18_test shots`（六語同一次開機切換，樓裡有鬼 5 畫面＋陽間街 7 畫面＋站崗面板） | 繁中、粵語缺譯 0；SE 0；英、韓畫面殘留漢字各 12 句（見下，冇一句係 B 組程式未接） |

英韓殘留 12 句分類：
- **等翻譯組譯 new_templates_B**（模板未譯，碎片拼唔齊）：站崗說明段「派鬼到陽間…連續 {h} 小時…」「站崗的鬼不能同時…KPI <b>{n}</b> 點。」（改前呢兩段都係成段中文，冇退步）。
- **語言表問題（交翻譯組／A 組）**：「天花姐」「隱身」英韓表照留中文（dict_key／internal_cmp）；「範圍」index 對去一條 story key，譯文照留「範圍」→ 陽間街設備卡「範圍: 100/225」。
- **範圍外**：web/shell.html 戰鬥提示「符滿了就點…」、SVG 圖示字「壽」、「主公」（patches.js）、「好評 0/30」（C 組 game.gd）；英文畫面見到「阳间地盘·站岗」、韓文見到「この世の縄張り・見張り番」＝切語言後舊 DOM 未重砌（A 組第 4 項）。

截圖：`/home/claude/docs/qa/i18n/b/<loc>_{t1title,t2play,t3unit,t4story,t5over,s1map…s7play,st1panel}.png`、`report_shots.json`；一條龍 `/home/claude/docs/qa/i18n/b/flow/`；dump `/tmp/b18/{base,new2}/`；log `/tmp/edt/bfin_*`、`/tmp/edt/bunit`。

## 四、交翻譯組／統籌

1. `new_templates_B.json` 201 條（tower 75、street 65、station 43、tower_unit 27、tower_lift 3）。注意：
   - `{floor}`＝程式生成樓層名（日 2階＝一樓，韓 2층＝一樓），韓文樓層名後面要留空格（notes_p6 已提）。
   - `{f}`＝𨋢掣代號 B／G／1、2…（同𨋢面板掣一樣），日韓唔好寫成「G階」。
   - 樓裡有鬼嘅模板中文係粵語原句（`zh_hant` 欄就係粵語，`yue` 空）。
2. **重抽語言表要注意**：B 組檔改成模板後，`extract.py` 重抽會少咗 296 條舊碎片 key（全部只喺 B 組檔用，四語都有譯）。而模板未譯之前，外語靠呢啲碎片拼（`I18._pieces`）。如果 build_tables 重抽後先交模板譯文，中間會出中文。建議：翻譯組交 new_templates_B 之前，build_tables 保留呢批舊 key（清單連四語譯文：`godot/tools/i18n/old_fragments_B.json`），或者等模板譯好先重抽。
3. 故事碎片內文「地庫：…」「二樓：…」係譯者照字面譯；日韓如要同新樓層名（2階＝一樓）一致，要翻譯組改（程式唔郁故事句）。

## 五、範圍外發現（冇改）

1. **A 組**：`趕走了！`（station.gd 飄字＋toast「，趕走了！」）、`加持`（street.gd 設備卡）屬共用 key，A 組已出 `DB.K()`；合併後可喺 B 檔改用 K()（我冇搶先改，免同 A 嘅 key 命名衝突）。切語言後陽間街入口等舊 DOM 未重砌（見上）。
2. **翻譯組**：英韓「天花姐」「隱身」照留中文；「範圍」index 對錯 key。
3. **C 組**：station_foes.gd 已由 C 改（碎片 `I.t()`）；「名鬼被封印 {n} 秒」可考慮改整句模板（前同事寫咗 `TT()` 版本，我冇保留，存檔喺 `/tmp/bwork/station_foes_B_unused.gd` 供參考）。
4. **測試**：xc_l3 street_t4q／t4s 喺依家嘅測試存檔下越界（改前一樣），要補返多隻鬼先跑得。
