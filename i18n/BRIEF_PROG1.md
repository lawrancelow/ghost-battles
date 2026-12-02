# 程序組 第一期：多語言基建接入（統籌 2026-12-02）

老闆指示：而家專心做翻譯。四語（en/ja/ko/zh_hans）全部 2.3 萬句已譯、審、統一完畢。你負責將譯文接入遊戲（ARCH.md 第三節方案、第五節第 1 期）。

## 工作位置
- 原始碼 worktree：`/home/claude/wt/i18n`（分支 i18n，由 p89 源 aa7e270 開出）。只喺呢度改，唔好郁 /home/claude/wt/int、wt/main。
- 譯文：`/home/claude/ghost-battles/i18n/<lang>/batch1..7/*.json`（排除 *_before_*、work*、_src、notes/review）。
  - batch1 names_item／names_ghost 以**繁中原文**做 key，其餘以 `類別.sha1` key；batch3/story_rekey.json 係重抽後新 key 映射；batch2 quest_f.json（日文）係女主版 `key@f`；zh_hans 另有 batch6/ui_delta.json。
  - 底本：`ghost-battles/i18n/source/strings_*.json`（key、zh_hant、yue、flags、refs）。抽字工具 `i18n/tools/extract.py`。
  - 拍板：`DECISIONS_20261201.md`（38 條），程序事項：`ARCH_TODO_prog.md`＋各語言 `batch6/CONSOLIDATE.md`「交程序組」節。

## 第一期要做（基建，唔改任何現有中文／粵語行為）
1. **建表工具** `godot/tools/i18n/build_tables.py`：由上面譯文砌出 `godot/data/i18n/<lang>.json`（key→譯文）同 `index.json`（繁中原文→key、粵語原文→key）。報告每種語言覆蓋率，缺譯列清單。可重跑。
2. **語言代碼**：`zh_Hant`（＝舊 zh）、`yue`、`zh_Hans`、`en`、`ja`、`ko`。舊設定 `zh` 自動當 zh_Hant；存檔／settings 遷移安全。第一次開遊戲按系統語言預設（OS.get_locale）。
3. **查表出口**：接喺 `DB.N()`／`DB.L()`／`T()`／`L()` 等現有出口（core/db_impl.gd 等）：先照舊得出繁中句 → 非繁中／粵語就用 index 查 key 取譯文；查唔到退回繁中並記入缺譯清單（自檢可列）。主角名、女主版：先翻譯再換名；女主模式先查 `key@f`。`Ctx.fillText` 等 canvas 直接畫字出口亦要接（只查完整句）。
4. **整句模板函數** `Lf(template, {args})`：供第二期將拼接碎片改模板用；先做好同測試。
5. **字型**（必須可商用，OFL）：Noto Sans/Serif CJK SC、JP、KR，按該語言語言表用字 pyftsubset 出子集；按語言切換 theme 字型（日文唔可以借 TC）。英文用現有字型或加 OFL 拉丁後備。注意補丁大小上限（現 p89＝101MB，上限 100MiB＝104,857,600）：子集要盡量細，報告每個字型檔大小同總增量。
6. **設置面板**：「對白語言」改「語言」，六個選項各用本身語言寫（简体中文／繁體中文／粵語／English／日本語／한국어），即時切換唔使重開。
7. **自檢／測試**：新增 `tools/tests/i18n_test.gd`：每種語言開遊戲、切語言、主要畫面截圖（標題、村莊、設置、對白），缺譯數、空白字、方格缺字檢查；偽語言模式（每句加長 60%）找爆框位置清單。
8. **粵語、繁中不可以變**：改造前後同場景截圖對比一致；跑回歸（男女一條龍 flow.sh、settings_test、p87bgm、market、p85bq、joss）全部要過。Godot 一律用 `bash /home/claude/gbslot.sh <命令>`（全機最多 2 個並行），測試腳本用法見 /home/claude/setup/README.md、/tmp/run89.sh。

## 唔使做（第二期）
拼接碎片逐個改模板、ARCH_TODO_prog 嘅逐行修正、亂葬崗專用 key。但你發現基建層面一定要先處理嘅可以順手做，記低。

## 輸出
- commit 喺 i18n 分支（訊息中文，結尾加：
  Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
  Claude-Session: https://claude.ai/code/session_01UmiVpD6HRxP2rRrNu9nMFM）；唔好 push、唔好上線、唔好 commit keystore。
- `/home/claude/ghost-battles/i18n/PROG1_REPORT.md`（中文）：做咗乜、覆蓋率、字型大小、測試結果、截圖路徑、第二期清單建議、補丁大小估計。
全程中文回覆統籌，唔好用 Fable。
