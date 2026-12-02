# 程序組第一期報告：多語言基建接入（2026-12-02）

分支 `i18n`（由 p89 aa7e270 開），worktree `/home/claude/wt/i18n`。兩個 commit：`cba7dff`（基建）、`0104eec`（村莊招牌重烘＋自檢補強）。**冇 push、冇上線、冇郁 wt/int、wt/main、keystore。**

---

## 一、做咗乜

| # | 項目 | 做法 | 位置 |
|---|---|---|---|
| 1 | 建表工具 | `build_tables.py`：即場用 extract.py 重抽現行遊戲文字做底本（同 `source/` 逐 key 一樣，23,486 條），讀四語 batch1–7（跳過 `*_before_*`、work、_src、notes、review、flagged）。batch1 文字 key 經 index 對返 key；`story_rekey` 覆蓋舊 key；日文 `quest_f.json` 入 `key@f`；簡中 `ui.json`（文字 key）＋`ui_delta`。驗 printf 佔位符（%s／%d 次序數量唔同就唔收，免格式化報錯）、多出嘅 `{x}` 唔收。輸出 brotli 壓縮表＋報告（覆蓋率、缺譯、問題、孤兒譯文、各語言用字表）。可重跑，約 3 秒。 | `godot/tools/i18n/build_tables.py`、`prog_extra.json`、`report/`；可讀版表 `tools/i18n/tables/`（唔入 git、唔入包） |
| 2 | 語言代碼 | `DB.loc`＝`zh_Hans／zh_Hant／yue／en／ja／ko`；**`DB.lang` 照舊只得 "zh"／"yue"**（外語時＝"zh"），155 處現有邏輯一行都唔使改。設定存 `ui/lang`，同時寫返舊 `ui/dialogue_lang`（舊版本讀得返）。開機次序：`GB_LANG` 環境變數 → `ui/lang` → 舊 `dialogue_lang`（zh＝繁中）→ 有存檔／設定嘅舊玩家＝繁中（唔會因手機語言突然變）→ 自動測試（GB_TEST）＝繁中 → 第一次開按 `OS.get_locale()`（zh_CN／SG／Hans＝簡中；zh_TW／HK／MO／淨 zh＝繁中；ja、ko、en；其他＝英文），並記低。舊接口 `DB.set_lang("zh"/"yue")` 照用。 | `core/db_impl.gd` |
| 3 | 查表出口 | `DB.N()`／`DB.L()`／`DB.Lf()`：外語先照舊得出繁中句 → index 查 key → 取譯文 → 按語言換主角名（`HERO_LOC`：Ah Fook／阿福／아복／阿福…；自改名用玩家寫法；女主換稱呼 Young Master→Miss、坊ちゃま→お嬢さま、도련님→아가씨、少爷→大小姐）。女主：先 `key@f`，再查女主版中文句（fem.json）嘅譯文，再退男主譯文。查唔到退回繁中（同中文模式一樣換名、女主版），記入 `DB.miss`。繁中／粵語行 `_n_zh()`（原 N() 一字未改）。顯示層 `DB.tx()`：① TranslationServer 掛自家 Translation（`core/i18n_tr.gd`），所有 Label／Button／RichTextLabel 顯示時自動查完整句；② `Ctx.fillText／strokeText／measureText`；③ DOM 文字節點（dom_view）。三者只喺外語／偽語言先開，繁中粵語唔裝。`internal_cmp`／`dict_key`（184 條）只喺顯示層換，N()/L() 唔換，免得程式比較壞咗。 | `core/db_impl.gd`、`core/i18n_tr.gd`、`core/ctx.gd`、`ui/dom_view.gd` |
| 4 | 整句模板 `Lf(template, {args})` | 沿用現有 `DB.Lf`：先 L() 查成句模板（語序由譯文決定）→ 再填 `{名}`，參數值經 N()（名字類會一齊翻譯）。測試咗英日韓簡：自訂模板 `"測試模板：還差 {n} 個{thing}"` → `"<鬼名譯文> need 3 more"`；未登記模板退回繁中。第二期改碎片直接用。 | `core/db_impl.gd` |
| 5 | 字型 | Noto Sans/Serif CJK **SC／JP／KR** 子集（SIL OFL 1.1，可商用），五個角色同現有一樣（sans_r／sans_b／sans_k／serif_b／serif_k），按該語言語言表用字＋ASCII＋常用標點 pyftsubset，WOFF2（Godot 4.3 直接匯入，比 OTF 細約 30%）。英文主字型＝Noto CJK 日本地區版拉丁＋標點子集（“”‘’ 係比例寬），缺字退繁中。**日文主字型係 JP 版，唔借 TC**。角色字型改成 `FontVariation`，換語言只換 base_font，已開嘅介面即時跟；預設主題字型第一次切外語先換。設置面板六個語言名用專用字型（角色字型＋語言名小字庫後備）。 | `fonts/i18n/`、`tools/i18n/build_fonts.py`、`core/ctx.gd` |
| 6 | 設置面板 | 「對白語言：中文／粵語」改「語言」，3×2 六粒掣：简体中文／繁體中文／粵語／English／日本語／한국어（各用本身語言，`AUTO_TRANSLATE_MODE_DISABLED`），撳即時切換＋重砌本頁，唔使重開。切換時通知全部 Control（翻譯＋主題）、`Main.refresh()`、村莊招牌重烘。外語字長自動縮字（`UIKit.fit`：頁籤 70%、掣 70%、標題 80%，再長截尾「…」；繁中粵語完全還原）。 | `ui/settings/settings_panel.gd`、`ui/fit_text.gd`、`ui/ui_kit.gd`、`ui/title/title_view.gd`、`ui/nv_village.gd` |
| 7 | 自檢 | `tools/tests/i18n_test.gd`：unit／shots／pseudo／fresh／cmp／textdump／glyphs／bench（見第五節） | |
| 8 | 粵語、繁中不變 | 逐句、逐點、截圖三重對比，全部回歸通過（見第五節） | |

另：`export_presets.cfg` include_filter 加 `data/i18n/*.br`（6 處）；`tools/i18n/extract.py`（專案內副本）跳過 `data/i18n/`（唔好將語言表當底本）——`ghost-battles/i18n/tools/extract.py` 原本嗰份冇改，下次重抽請用專案內副本或者同樣加呢行。

## 二、覆蓋率（遊戲查得到嘅 23,486 條）

| 語言 | 有譯 | 缺 | 覆蓋 | 女主版 key@f | 唔收（問題） | 孤兒譯文 |
|---|---:|---:|---:|---:|---|---:|
| 簡中 zh_Hans | 23,484 | 2 | 99.99% | 0 | 1（`{少爺}` 譯咗做 `{少爷}`，佔位符要保留繁體） | 331 |
| 英 en | 23,485 | 1 | 100.00% | 0 | 0 | 317 |
| 日 ja | 23,485 | 1 | 100.00% | 126 | 0 | 323 |
| 韓 ko | 23,485 | 1 | 100.00% | 0 | 0 | 317 |

- 四語共同缺：`image.5bf6a3ef86`「拿督」（金匾字雕喺圖上，交美術）。
- 女主版中文句（fem 357 條）四語都有譯；但逐句 `key@f` 只有日文 quest_f 126 條，其他語言女主模式用「女主版中文句譯文 → 男主譯文＋換稱呼」，代名詞（he/his）未換。
- 孤兒譯文：batch3 283 條（重抽前舊 key，已由 story_rekey 補返）、batch2 30–36 條、batch1 文字 key 3–18 條（例如舊名「長臂凍檸茶」）。清單：`report/problems_<loc>.json`。
- 程序組新加介面字「語言」暫譯（语言／Language／言語／언어），記喺 `prog_extra.json`，請翻譯組下批覆核。
- 實機巡查（shots／fresh）見到嘅「缺譯／未接」幾乎全部係拼接碎片同格式化字（`戰力 320`、`好評 0/30`、`新手保護 20:00`、`<b>主線</b><span>…`、`綠箱 ×0`、程式先截字再顯示嘅 `補丁紙衫攤…`）——語言表有譯，係程式未改模板，屬第二期。英文開機巡 10 個畫面記到 158 條（`docs/qa/i18n/fresh/report_fresh_en.json`）。

## 三、字型（全部 Noto CJK，SIL OFL 1.1）

| 檔 | 大小 | 字數 |
|---|---:|---:|
| `fonts/i18n/zh_Hans/` 五個 | 4.81 MB（sans 約 0.84 MB×3、serif 1.16＋1.11 MB） | 3,079 |
| `fonts/i18n/ja/` 五個 | 4.72 MB | 2,571 |
| `fonts/i18n/ko/` 五個 | 1.89 MB | 2,123 |
| `fonts/i18n/latin/` 五個（英文主字型） | 0.10 MB | 253 |
| `fonts/i18n/langnames/` 五個（語言名） | 0.04 MB | 20 |
| **字型合共** | **11.55 MB** | |
| 語言表 `data/i18n/*.json.br`（簡 0.49、英 0.54、日 0.56、韓 0.56、index 0.64） | **2.79 MB**（未壓縮 9.8 MB） | |

- 匯入後 `.fontdata` 大小同 woff2 差唔多（i18n 字型＋表入包實測 14.39 MB）。
- 繁中字型冇郁（同一個 otf、同一個後備 emoji）。注意：**唔可以喺繁中字型加後備字型**——試過加語言名後備，`Font.draw_string` 行高跟住變，Ctx 畫字郁咗半粒像素（逐點對比捉到，已改用設置面板專用字型）。
- 全部譯文用字對字型鏈逐字查：四語都齊，只差以下（繁中本身都冇，靠手機系統字型）：鬼母語原句嘅泰文／天城文（ขอนั่ง…、मैं आ गई…）、符號 ✕✦▸⏱▾⚑、英文表「坦」（dict_key 照留中文）。

## 四、補丁大小估計

- 打包版 pck：239,398,640 → 253,821,360（+14.4 MB）。
- 對 0.10.2 底包 diff：**1,416 檔、115.4 MB**（p89＝101.1 MB），**超出 100 MiB（104,857,600）約 10.6 MB，現有補丁方式推唔上**。
- 建議（交統籌／老闆揀）：
  1. **出新底包 0.10.3**（同 0.10.2 做法一樣，補丁歸零）：最簡單，多語言跟底包。
  2. 語言包按需下載：開機只帶 index；揀咗語言先落該語言（簡 5.3 MB、日 5.3 MB、韓 2.4 MB、英 0.6 MB），要擴 launch.gd 下載流程。
  3. 再縮：sans_k／serif_k 用 sans_b／serif_b＋`variation_embolden` 代替，省約 4.6 MB（黑體會略差），單靠呢招都唔夠。

## 五、測試結果

**粵語、繁中不變（三重對比，改造前＝aa7e270 原版）**
- 文字層：全部底本句（繁中 23,486＋粵語原文＋LANG_ZH 粵語原句）× 繁中／粵語 × 男主預設／女主預設／自改名，跑 N()、L()、Lf()：**243,660 行，同改造前逐字節一樣**（`textdump`）。
- 字形層：五個字型角色＋預設主題字型（Label）＋ Ctx.fillText，10 版靜態字：**逐點一樣**（`glyphs`，`docs/qa/i18n/glyph/`）。
- 畫面：繁中、粵語 × 標題／設置（聲音、劇情）／村莊／對白／劇情回顧，改造前跑兩次（量雜訊）＋改造後（兩輪）：差異只喺會郁嘅位（主角待機、螢火、箭咀、標題霧），同「改造前 vs 改造前」一樣；字嘅位置一粒像素都冇變。唯一真差異＝設置「劇情」頁語言列（第 6 項要求嘅改動）。`docs/qa/i18n/cmp/`（`pixel_diff.txt`；`diff_*.png` 三格：原圖｜原版兩次之差｜原版 vs 新版之差；`top_zh_5storylog.png`：劇情回顧頁唯一差異係任務紅點閃動）。
- 效能（繁中）：N()+L() 8 萬次 193–233 ms（原版 170–208 ms，每次多約 0.3 µs，多咗一層函數）；Ctx 量字無分別。

**回歸（最後一輪：0104eec 匯出 pck／wt/i18n 編輯器版；全部同 p89 一樣過）**

| 測試 | 結果 | p89 |
|---|---|---|
| 一條龍 flow 女主（OB_FEM） | ok=8 bad=0、SE 0、截圖 156 | ok=8 bad=0 |
| 一條龍 flow 男主（GB_BQ） | ok=8 bad=0、SE 0、截圖 156 | ok=8 bad=0 |
| 打包版自檢 st.sh | 34/34、full_run 完成 304 秒、SE 0 | 34/34、287 秒 |
| p87bgm | 13/0 | 13/0 |
| market | 144/0 | 144/0 |
| p85bq | 32/0 | 32/0 |
| joss | 76/0 | 76/0 |
| settings logic／ui | 16/0、32/0 | 16/0（ui 冇跑） |
| i18n unit／shots／pseudo | 120/0、26/0、偽語言爆框 61 處 | — |
| textdump／glyphs（同原版比） | 243,660 行一樣／10 版逐點一樣 | — |

第一輪（cba7dff）都係全過：男女一條龍 flow f／m 各 ok=8 bad=0、SE 0；打包版自檢 34/34＋full_run 完成 SE 0；p87bgm 13/0、market 144/0、p85bq 32/0、joss 76/0、settings logic 16/0、settings ui 32/0（同 p89 數一樣）。
- 外語開機打包版自檢：`GB_LANG=en`、`GB_LANG=ja` 都係 34/34、SE 0。

**i18n_test**
- unit 120/0：語言代碼、15 個系統語言對應、4 種舊設定遷移、四語表載入／冇空白譯文、N()／L(粵語原句)／tx()／Label 自動翻譯、主角換名（預設唔換、自改名、女主預設）、日文 key@f、女主版句、printf 模板先查表後格式化、Lf 模板語序＋參數翻譯、切返繁中／粵語 4,000 句逐句同切換前一樣、字型換返原 otf、偽語言加長＋還原、存設定兩個 key。
- shots 26/0：六種語言**同一次開機即時切換**，每種 10 個畫面；繁中／粵語 0 缺譯；四語方格缺字（比繁中多出嘅）0、空白字 0；「缺譯／未接」簡 157、英 142、日 182、韓 142（全部係拼接／格式化字，見第二節）；比繁中多出嘅爆框 英 19、日 7、簡 1、韓 1。
- pseudo：繁中底每句加長 60%（⟦…⟧ 包住），爆框清單 `docs/qa/i18n/pseudo/report_pseudo.json`。
- fresh（`GB_LANG=en` 開機）：見第二節。

## 六、截圖路徑
- 六語：`/home/claude/docs/qa/i18n/shots/<loc>_{1title,2set0,2set2,3village,4dialog,5storylog,6roster,7store,8chest,9codex}.png`＋`report_shots.json`（缺譯、爆框、方格）
- 偽語言：`/home/claude/docs/qa/i18n/pseudo/`；英文開機：`/home/claude/docs/qa/i18n/fresh/`
- 前後對比：`/home/claude/docs/qa/i18n/cmp/{base1,base2}/`（原版兩次）、`new3`（第一輪）、`new4`（最後一輪）；字形：`/home/claude/docs/qa/i18n/glyph/{base,new}/`
- 一條龍：`/home/claude/docs/qa/i18n/flow/`

## 七、第二期清單建議（按優先）

1. **P0 共用 key 拆開**：設置開關「關／開」而家英文顯示「Kwan」（譯咗做姓關）、日文「関」——同一句「關」兩個意思。翻譯組已列：好、關、第、分/快/慢/盾/手/攻、三分、趕走了！、冥幣、告急、怕/閒著/等級/陰間日常。做法：介面用獨立 key（例如 `DB.K("ui.toggle_off", "關")`）或者整句模板。
2. **拼接碎片改 `Lf` 模板**（904 處＋實機見到嘅：頂欄 `戰力 %d`、`好評 %d/%d`、任務欄 HTML、`新手保護 mm:ss`、`收入×2`、`義勇軍 %d/%d`、箱數、每分鐘產量、`村長 %d 級開放`、`中央村（起點）`）；程式先截字後顯示嘅（`補丁紙衫攤…`）改成先翻譯後截。
3. **直接畫字未接表**（`draw_string` 唔經 Ctx，約 100 處）：lb_run 15、pt_run 13、tw_draw 8、soul_fx 8、rts_view 8、whatsapp 7、st_hud 6、joss_ui 5、zone_battle 4、tw_run 4、pt_hud 4、nv_village 3（浮字、氣泡）、zone_taunt 3 等；逐個改用 `DB.tx()` 或 `Lf`。
4. **版面**（爆框清單 `report_shots.json`／`report_pseudo.json`）：英文頂欄「Settings」出畫面、設置頁籤、Master Volume／Sound Effects、標題「Web版のセーブを読み込む」縮到 75% 仍截尾、テキスト速度、劇情回顧章節名、跳過掣、名冊裝備格；**英文名冊頁（Ghost Roster）成頁撐闊出畫面**（富文字拼接＋長英文，見 `shots/en_6roster.png`）；之後逐畫面套 `UIKit.fit` 或者要短譯（max_w）。
5. **圖內字**：標題「開始新遊戲／繼續遊戲」主掣字畫喺圖上（btn_new2／btn_cont2）、遊戲名 Logo（D29 正式名未定）、Dato' 金匾——要多語版圖或改疊字。
6. **即時切換未刷新位**：由 N() 砌好再塞入 Label 嘅字（例如任務欄、部分 DOM 卡）切語言後要等下次刷新先變；村莊招牌已處理。其他模塊（原生 JS 視圖、Recorder 烘圖）要接 `DB.loc_changed` 或 `LANG.on`。
7. **開機畫面 launch.gd**（只可以用引擎類）：「下載更新中…」等仍係繁中，要自帶細表。
8. 程式對已翻譯文字做 replace／比較（ob.gd:94、mv_bridge.gd:216、main.gd:808、ghoststreet.gd:194、rts.gd:580、landmark.gd:174、story_vox.gd:27、rivals.gd deco、sc_run.gd:284 次序 bug）→ 改用 key。
9. 女主：英韓簡逐句 `key@f`（代名詞 he→she）；kpi_ui.gd:32 `{少爺}` 寫死繁體替換值；簡中 `ui.2d3b9e03f8` 譯文要保留 `{少爺}`。
10. dict_key／internal_cmp 顯示名映射（184 條只喺顯示層換）、韓文助詞（josa）函數、萬→K、「、」「，」join 按語言、全形括號／冒號、樓層名按語言生成、亂葬崗同音姓（英 Wong×2、韓 양×2）拆 key 後重跑 gycheck。
11. 字型補：Noto Sans Thai／Devanagari（OFL）做後備（鬼母語原句）；符號 ✕✦▸⏱▾⚑ 入子集。
12. 補丁超上限（第四節）要先拍板底包／分包方案先可以上線。

## 八、注意事項
- 外語模式下 `DB.lang`＝"zh"，即係所有「中文模式」分支照行；所以新寫嘅程式只要照舊寫 `T(粵, 中)`／`DB.L()`／`DB.N()`，外語自動有。新句要重跑 `build_tables.py` 先入表（缺譯會出喺 `report/missing_<loc>.json`）。
- 第一次開遊戲按手機語言：非中日韓英一律英文；香港 zh_HK 預設繁中（唔係粵語），如要改喺 `DB.loc_from_os()`。
- 測試指定語言開機：`GB_LANG=ja`；偽語言：`DB.set_pseudo(true)`。
