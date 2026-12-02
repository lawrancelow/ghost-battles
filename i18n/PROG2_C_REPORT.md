# 程序組第二期 C 組報告：native 其餘模塊＋亂葬崗推理公平（2026-12-02）

分支 `i18n_c`（由 0104eec 開），worktree `/home/claude/wt/i18n_c`。**冇 push、冇上線、冇郁 keystore；冇改 B 組（street／tower／tower_unit／tower_lift／station.gd）、D 組（game/、ui/）、A 組（core、tools/i18n 原有檔、data/i18n）嘅檔。**

---

## 一、亂葬崗推理公平（老闆底線：唯一解、零矛盾）

### 做法（native/graveyard.gd）
1. **題目照中文生成、照中文驗證唯一解，一個字都冇改**；外語只係顯示。邏輯題目存 `Graveyard.pz`，顯示版 `Graveyard.p`（GyPanel／GyEnd／畫布照舊讀 `p`）。繁中／粵語 `p` 就係 `pz` 本身（同一物件），行為 100% 不變。開住亂葬崗切語言會重砌顯示版（題目不變）。
2. **專用顯示 key**（只喺外語用；未譯就退回共用 key）：
   - 姓 20 個 `亂葬崗〔姓〕陳`…（拆開英「黃」＝W、「王」冇譯；韓楊／梁同係양）
   - 職業 14 個 `亂葬崗〔職業〕會計`…（原 GY_JOBS 鍵係 dict_key 照留中文）
   - 祭品 14 個 `亂葬崗〔祭品〕榴槤`…
   - 年代 7 個 `亂葬崗〔年代〕二`…（英 twenties、日 漢數字、韓 阿拉伯數字配 `{d}0대`）
   - 用平行陣列（唔用字典鍵），免得共用 key「陳」「王」被標成 dict_key。
3. 線索句：生成時用邊個模板由中文句反推（同類型唔同模板中文句一定唔同，唔使改存檔／題目資料），再用該模板譯文填顯示值；`{q}` 用碎片譯文，`{row}{side}{dir}{when}` 用已譯方位字。
4. 墓碑名＝姓＋名（英文中間加空格）；墓碑直寫：中日韓逐字，英文逐個詞一行並縮字到碑面闊度。祭品牌、方位提示牌（規矩模式）、魂掣「X家墳前」（顯示版 `graves[].chip`）、結算列（名・職業・年份，分隔號按語言；遺言引號英韓用 “”）、氣泡英韓按詞換行。
5. **開局保險 `disp_ok()`**（只喺外語行）：顯示後①同晚各墳姓／職業／祭品互不相同②年代一對一③全部線索句互不相同④每條碑文線索對每座墳「碎片譯文⊂碑文譯文」⇔中文（大細楷都查）。唔過就由 `gen()` 換下一個種子盤面。所以就算翻譯將來撞字，都唔會出現多解題（只會少咗某啲組合）。
6. 先查表後格式化：開局 HTML、提示、氣泡、結算、DOM 版面板全部 `DB.N(模板) % 值`（用現成譯好嘅 key）。

### 驗證數據
| 驗證 | 結果 |
|---|---|
| 繁中／粵語 gen() 同改前（aa7e270＝0104eec 版 graveyard.gd）逐盤 JSON 全等（9 夜 × 160 種子 × 2 語） | **2,880 盤全等，顯示版＝原物件，線索句／名／職業／祭品／方位牌／標點逐字不變**（ok=41,944 bad=0） |
| 六語大量隨機盤面（gy_i18n_test gen，現行語言表）：9 個夜數（四個難度）× 160 種子 × 6 語＝8,640 盤 | **8,640 盤獨立暴力解全部唯一＝答案**；線索句 71,094 句顯示零重複、零殘留佔位符；碑文包含關係 1,660,000+ 對（每盤全部碑文 × 14 職業全部碎片）全部同中文一致；ok=1,786,827 bad=0 |
| 外語換盤（因顯示撞字被 disp_ok 換走） | 簡中 0、英 0、日 0、**韓 48 / 1,440（楊梁同為양，新 key 未譯前由保險避開）** |
| 注入 new_templates_C 建議譯法（模擬翻譯組交貨）prop | 見下（PROP_RESULT） |
| Python 全詞彙窮舉 `tools/tests/gy_fair_check.py`（遊戲實際語言表 index→key→譯文）：28 碑文 × 46 碎片、20 姓／14 職業／14 祭品／7 年代一對一、全部 450 條可能線索句一對一 | 現行表：簡英日 0 錯；韓 1（楊梁＝양，已由開局保險處理）。注入建議譯法後：**四語 0 錯、0 撞字** |
| 譯者原有 gycheck | 英 en/batch6/work_p4/gycheck.py：1288 對 bad 0、碑文唯一；韓 gy_check.py：errors 0；日 gycheck.py：0 不符、碑文唯一 |

- 額外發現（新腳本捉到，譯者腳本冇查）：韓文碎片「早點＝일찍」出現喺同一職業（小販）另一句碑文「賣完了，明天請早＝완판, 내일 일찍 오세요」。因為一盤唔會有兩個小販，呢對永遠唔會同盤出現，**唔影響公平**；如翻譯組想乾淨可改其中一個。
- 英文職業名而家仍退回中文（GY_JOBS 原 key 係 dict_key），所以英韓線索句「My job: 會計」呢類殘留 2,000+ 句，**等翻譯組譯 `亂葬崗〔職業〕` 14 條即消失**；保安、夜班護士已由顯示層 tx() 出英文。

## 二、native 其餘模塊清理

新增 `native/i18n_fmt.gd`（`const I = preload(...)`，唔係模塊、唔使入 ACTIVE）：`I.f(模板, [值])` 外語先查模板譯文再填值（繁中粵語＝原句 % 值）、`I.t()` 碎片查表、`I.nm()` 名（「品種・綽號」逐段譯）、`I.join(arr, "、")`、`I.comma/colon/dot/paren/lp/quot/title/plus/semi`、`I.wan()`（萬→英韓 K、日簡 万）。**繁中／粵語全部原字原標點**（parse 測試逐個核對）。

改過嘅檔（22 個）：game、graveyard、scare、scare_ops、scare_squad、patrol、presence、rivals、ghoststreet、sports、rework、bonds、n30_data、standup、battle、chatter、gpower、phone、policy、rooms、skits、station_foes。
- 先格式化後查表 → `I.f()`：game.gd（升級橫額、加入、任務完成、建築說明 8 條、建好／升級、招募、投胎、箱子說明、`村長 %d 級開放`、`好評 %s/%s`、主線欄、離線收益）、scare*、presence、rivals、bonds、sports、ghoststreet、rework、n30_data、gpower（T() 入面先格式化）等共約 200 處。
- 拼接碎片 → 碎片查表 `I.t()`（翻譯組本身係按後綴／前綴譯，例「不在」＝ isn't here、「離…太遠」）：約 130 處；名同物品名值一齊 `I.nm()/I.t()`。
- 新整句模板：scare.gd「發現：{name}怕{word}！」（原本「怕」係 internal_cmp 共用 key，英文顯示「怕」）。
- `"、"/"，"/"・"/"＋".join` 按語言；全形括號／冒號／引號／書名號拼接按語言（chatter、patrol、scare_ops、standup、n30_data）。
- 中文數字：scare_squad「最多帶{n}隻」外語用阿拉伯數字；scare 嚇法 `.right(2)` 外語唔截字。
- 對已譯文字做 replace：ghoststreet 宵夜效果「下一場出征：」改先譯後去前綴；graveyard「那座」replace 只限中文。
- standup 中／粵切換掣：外語唔出（由設置「語言」揀）。
- 冇需要改：rivals deco() 比對嘅係粵語原句（喺顯示前），game.gd:353 `begins_with("夜班巡陰")` 比對任務源文字。

## 三、新模板清單（交翻譯組）
`godot/tools/i18n/new_templates_C.json`：56 條（亂葬崗姓 20、職業 14、祭品 14、年代 7、scare 模板 1）。每條有 zh_hant、refs、note（用途、必須互不相同嘅要求、舊共用 key 譯法），另加 `proposed`（取自各語言 batch6 notes_p4 嘅建議，例英 王＝Ong、韓 梁＝량／王＝왕，只作參考同測試模擬）。重生：`python3 godot/tools/i18n/mk_new_templates_C.py`（要先跑 build_tables 出可讀表去 /tmp/c_tab）。
**翻譯組交貨後請跑 `python3 godot/tools/tests/gy_fair_check.py --tab <tables>`，TOTAL_ERR 應為 0。**

## 四、繁中／粵語不變
- 亂葬崗：見第一節（2,880 盤 JSON 全等＋線索句逐字）。
- 畫面文字傾印（c_i18n_test dump，改前 0104eec vs 改後）：村莊獎勵 toast、亂葬崗（線索／規矩／墓碑卡／結算）、冥街夜市、運動會、樓裡有鬼，DOM 文字＋全部可見 Control 字＋亂葬崗題目＋結算資料：DUMP_RESULT
- 所有改動喺繁中粵語下走原本表達式（`I.t`／`I.f`／標點函數原字奉還），parse 測試 ok=72 bad=0。

## 五、測試
| 測試 | 結果 |
|---|---|
| c_i18n_test parse（載入 C 組全部 native 檔＋i18n_fmt 六語） | ok=72 bad=0、SCRIPT ERROR 0 |
| gy_i18n_test same／gen | 41,944/0；1,786,827/0 |
| gy_i18n_test prop | PROP_RESULT |
| c_i18n_test shots（六語 8 個畫面截圖＋殘留） | SHOTS_RESULT |
| 一條龍 flow 男主（GB_BQ）／女主（OB_FEM） | FLOW_RESULT |

截圖／報告：`/home/claude/docs/qa/i18n/prog2_c/`（`<loc>_<畫面>.png`、`report_c_shots.json`、`gy_gen.json`、`gy_prop.json`）。

## 六、範圍外發現（冇改，交相關組）
1. **D 組 game/minis/gy_panel.gd:231**：魂掣細字用 `name.substr(0,1) + L("家墳前")`，外語會變「W family grave」。請改讀顯示版欄位：`sm_t = J.str(g.get("chip", J.str(g.get("name")).substr(0, 1) + L("家墳前")))`（中文模式冇 chip 欄，行為不變）。gy_panel:191／198 `L("亂葬崗・第 %d 夜" % n)`、`L("送他們安息（差 %d）" % n)`、:193「機會 」拼接都係先格式化後查表，屬 D 組清單。
2. gy_panel／gy_end 嘅 `_sig` 唔包語言，開住亂葬崗切語言要等下次狀態變先重畫（顯示版資料已經即時重砌）。
3. scare_squad 都市傳說貼文「{v} 萬瀏覽」英文譯「{v} x 10K views」：建議翻譯組改 "{v}0K views" 呢類寫法，或者另開數字已格式化嘅模板（日韓用万／만冇問題）。
4. patrol.gd:318 地圖名後備「第」+中文數字+「區」（只喺地圖資料缺失時出），未改。
5. B 組範圍：station.gd「趕走了！」、street.gd「加持」共用 key（日文組建議）—冇郁。
