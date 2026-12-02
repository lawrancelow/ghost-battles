# 程序組 第二期：多語言清理（統籌 2026-12-02）

第一期已完成（i18n 分支 0104eec，報告 `PROG1_REPORT.md`，必讀）。第二期四組並行，各自一個 worktree／分支，由統籌合併。

## 共通規則
- 先讀：`PROG1_REPORT.md`（第七節＝第二期清單）、`ARCH.md`、`ARCH_TODO_prog.md`、`DECISIONS_20261201.md`（38 條）、四語 `batch6/CONSOLIDATE.md`「交程序組」節同 `batch6/notes_p*.md`「建議改整句模板」節（有 .gd 行號同建議模板）。
- **粵語、繁中顯示必須逐字不變**（第一期有對比工具：`tools/tests/i18n_test.gd` 嘅 cmp／textdump，同原版 aa7e270 比）。改拼接成模板時，繁中／粵語拼出嚟嘅句要同改前一模一樣。
- 用第一期嘅 `Lf(模板, {參數})`；模板 key 由 build_tables.py 重抽產生。**新模板句唔好自己譯**：列入你組嘅 `godot/tools/i18n/new_templates_<組>.json`（`[{zh_hant, yue, refs, note}]`），翻譯組之後按四語譯＋獨立審稿。舊碎片譯文可作參考寫喺 note。
- 只改你組範圍內嘅檔案；範圍外發現問題記入報告，唔好改（避免合併衝突）。
- Godot 一律經 `bash /home/claude/gbslot.sh`（全機最多 2 個並行；四組共用，唔好霸住）。
- 完成條件：你組改過嘅畫面用 i18n_test（或你加嘅測試）四語截圖冇碎片、冇中文殘留（照留嘅 dict_key 除外）；cmp 對比繁中粵語不變；回歸男女一條龍 flow 同相關測試全過。
- commit 喺自己分支（中文訊息，結尾：
  Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
  Claude-Session: https://claude.ai/code/session_01UmiVpD6HRxP2rRrNu9nMFM）。唔好 push、唔好上線、唔好 commit keystore。
- 報告 `/home/claude/ghost-battles/i18n/PROG2_<組>_REPORT.md`（中文）。全程中文回覆，唔好用 Fable。

## 分組
### A 組（worktree /home/claude/wt/i18n，分支 i18n）：基建收尾
1. **補丁大小（統籌已定）**：唔出新底包。改做「語言包」：CJK 字型同各語言表唔入補丁，揀語言時先由同補丁一樣嘅更新來源（godot-update/ 目錄，同 version.json 一齊）下載該語言包（每語一個 pck 或 zip，<100MiB），下載中顯示進度，失敗退回繁中並可重試；已下載記住，補丁更新後版本唔對就重下。英文用拉丁字型，包細可以直接入補丁（如總補丁唔超 p89+3MB）。繁中／粵語唔使下載。補丁對 0.10.2 底包必須 < 104,857,600 bytes，目標同 p89 差唔多。要喺本機模擬更新伺服器測完整流程（打包版）。
2. 共用 key 拆開：「關／開」開關（而家英文出 Kwan）、ARCH_TODO 同 CONSOLIDATE 列嘅共用 key（第、分／快／慢／盾／手／攻、好、三分、趕走了！、冥幣、告急、加持、驚嚇、怕／不怕 internal 又顯示）。拆法：顯示位改用獨立 key／模板，內部比較照用中文。
3. 開機畫面 launch.gd 自帶細表（更新／下載提示四語）。
4. 切語言後已砌好嘅字即時刷新（主要畫面）。
5. 女主版代名詞（英韓簡中 he→she、少爺→Miss 等）用 key@f 機制；新女主版句列入 new_templates_A.json 交翻譯組。
6. 圖上字：標題主掣「開始新遊戲／繼續遊戲」、Logo、Dato' 金匾改疊字或按語言換圖（盡量程序疊字，冇新美術就照用原圖加疊字）。
7. 字型：鬼母語原句泰文、天城文 Noto 後備（OFL）。
範圍：core/、boot／launch、settings、fonts、data/i18n、tools/i18n、title 相關、db_impl。

### B 組（worktree /home/claude/wt/i18n_b，分支 i18n_b）：native 大檔
範圍：native/street.gd、native/tower.gd、native/tower_unit.gd、native/tower_*.gd、native/station.gd。拼接碎片改 Lf 模板、冇包 L()/T() 嘅補包、中文 replace／begins_with 改用 key 判斷、全形標點寫死、"、"join 按語言、萬→K（英日韓按語言）、draw_string 冇經 Ctx 嘅接表、偽語言爆框（第一期清單）屬你範圍嘅修。

### C 組（worktree /home/claude/wt/i18n_c，分支 i18n_c）：native 其餘＋亂葬崗
範圍：native/ 內除 B 組以外全部檔案（game.gd、scare.gd、patrol.gd、presence.gd、sports.gd、ghoststreet.gd、rivals.gd、rework.gd、bonds.gd、graveyard.gd、n30_data.gd、standup.gd 等）。同 B 組一樣嘅清理，另加：
- **亂葬崗推理公平（老闆底線：唯一解、零矛盾）**：開專用顯示 key（姓、年齡、祭品、職業、墳名「X家墳前」），同音姓（英 黃/王＝Wong、韓 楊/梁＝양）按語言拆開（例如英 Wong/Wang、韓 梁＝량），年齡模板 {d}0대 等；GY_DEC 經 T()。改完用 `ghost-battles/i18n/<lang>/batch6/work_p4/gycheck.py`（韓 gy_check.py）同你自己寫嘅窮舉腳本，喺四語＋繁中粵語下大量隨機生成盤面驗證：唯一解、碑文包含關係同中文逐對一致、冇重複句。報告附數據。

### D 組（worktree /home/claude/wt/i18n_d，分支 i18n_d）：game／ui
範圍：game/、ui/、data/ 入面嘅 .gd 同資料（唔包 settings_panel、title／launch、fonts，嗰啲屬 A 組）。重點檔：pt_run、menus、main.gd、lb_run、offer_jobs、pt_hud、mv_bridge、patrol_menu、qx_impl、po_view／po_data（品級代入中文單字→按語言品級名）、soul_data、gy_panel、kpi_ui、mk_fun_ui、ob.gd（replace 改 key）、sc_run.gd:284 replace 次序 bug、箱色查表、韓文助詞（(을)를 等，做一個按語言助詞函數）、樓層名生成、偽語言爆框（名冊頁、頂欄 Settings 等）。
