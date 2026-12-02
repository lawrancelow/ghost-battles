# 過勞鬼大作戰 交接：多語言上線＋新底包 0.10.3（2026-12-02 晚）

## 一、線上狀態
- **0.10.2 底包**：補丁 91（多語言）＝線上最新。p_0102_{android,linux}_91.pck，104,478,080 bytes，md5 32ab3eb18133c31bb193b0dd41e068f2。語言包四個（en 1.64MB／ko 2.87／zh_Hans 5.85／ja 6.11）喺 version.json `lang["0.10.2"]`，揀語言先下載。**0.10.2 條目唔好郁**（舊機照拎）。
- **新底包 0.10.3**（versionCode 33）：已出，**未有補丁**（version.json 冇 0.10.3 條目＝已是最新）。內容＝補丁 91 全部，語言檔全部內建（唔使下載）。
  - APK：老闆 Mac `~/Desktop/GhostBattles/GhostBattles_v0.10.3.apk`，268,343,006 bytes，md5 5d38c4ee5d0775f8661a1743b506521f。
  - 簽名：release key SHA-256 **03c8b67a…**（同 0.10.2 一樣，覆蓋安裝、存檔保留）。keystore：老闆 Mac `~/Desktop/GhostBattles/Keys/GhostBattles_release.keystore`（密碼同目錄 INFO.txt，alias ghostbattles）。同目錄 `GhostBattles_debug.keystore`（bb26b868）係 0.10.1 舊 key，**唔好再用**。keystore 唔入 repo。
  - 老闆要親手裝 APK；之後出補丁要對 0.10.3（號碼由 92 起）。上線 0.10.3 補丁前確認老闆同太太部機已裝 0.10.3。
- 驗收（0.10.3 打包版）：男女一條龍各 8/0、自檢 34、full_run SE 0。
- 源碼：分支 **i18n**＝dc4a756（補丁 91 源，＝hotfix60＝p78）；**base0103**＝3ac360c（i18n＋版本 0.10.3＋base_0103 manifest＋README）。之後新工作由 base0103 開。
- 補丁 89（BGM 細聲）、90（12 隻死因鬼無腳版）已喺 91 入面。

## 二、出補丁流程（0.10.3）
見 `godot/tools/devkit/README.md` 最尾「底包 0.10.3」一節：
`SRCREPO=<worktree> CACHE=<worktree>/godot/.godot bash setup/prep.sh <commit> /tmp/newNN 0.10.3` → 驗收 → `python3 godot/tools/i18n/mk_langpacks.py --new /tmp/newNN --base <repo>/godot/tools/devkit/base_0103 --ver 0.10.3 --n <號> --out /tmp/patchNN`（**唔好用 mkpatch.sh**）→ 抄去 wt/main/godot-update → push main、hotfix60、p78 → curl version.json 核對。
- Android APK 匯出：容器冇 SDK，用假 SDK `/opt/fakesdk`（apt 裝 apksigner zipalign；build-tools/34.0.0 軟連結），editor_settings android_sdk_path 指去佢；`--export-release Android` 配環境變數 GODOT_ANDROID_KEYSTORE_RELEASE_PATH／_USER／_PASSWORD；出完 `apksigner verify --print-certs` 核對 03c8b67a。

## 三、多語言（i18n）架構重點
- 語言：zh_Hant（舊 zh）、yue、zh_Hans、en、ja、ko；設置「語言」六掣。繁中粵語逐字不變（有對比工具）。
- 譯文庫：ghost-battles repo `i18n/<lang>/batch1..8`；DECISIONS_20261201.md（41 條，最高權威）；各語言 glossary／style；ARCH_TODO_prog.md（程序待辦）。
- 建表：`godot/tools/i18n/build_tables.py`（讀 batch1–8；batch8 模板拆咗 tpl_main.json／tpl_fem_f.json；保留 B 組 old_fragments_B）→ build_fonts.py → build_boot.py。
- 報告：i18n/PROG1_REPORT.md、PROG2_{A,B,C,D}_REPORT.md。
- 亂葬崗：各語言專用 key（姓／職業／祭品／年代），改任何相關譯文都要跑 `godot/tools/tests/gy_fair_check.py`（0 錯、0 撞字）。

## 四、未做（老闆指示：上傳後全組暫停，老闆親測，測完再定）
1. B 組 201 條新模板未譯（`godot/tools/i18n/new_templates_B.json`）：外語暫用舊碎片；站崗說明兩段外語仍係中文。
2. ARCH_TODO_prog.md 餘項：開關「關」同彈窗「關閉」拆 key；launch.gd 下載剩餘時間「秒／分鐘」外語化；標題版本行「已是最新」；日文設置分頁「ストーリー」截字；langpack 全形括號；「王」「黃總」「主播」key 拆；技能 tag 舊名重抽；RES_HELP 抽字錯配等。
3. 中文組確認：繁中女主「他→她」6 條（見 ARCH_TODO_prog）；Mae Nak 第四批 7 句芒果對白；vfx_cat「胖」→龐；rb.gd 佔位對白；突破說明矛盾。
4. 皮膚：做好就直接上架（老闆 12-02 指示），未有進行中。

## 五、老闆規矩（重申）
全程中文回覆；只用 Opus 5.5、禁止 Fable；未經吩咐唔准停工、中斷要自己即刻接返；長任務自己監察；翻譯同審稿要兩個 agent；上線前完整驗收；keystore 唔入 repo；唔使逐步問確認。
