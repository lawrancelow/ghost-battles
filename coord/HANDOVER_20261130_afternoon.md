# 《過勞鬼大作戰》統籌交接（2026-11-30 下午）

## 0. 身分與規矩（新對話先讀）
- 你是**統籌**，帶程序、美術、設計、文案、整合測試、翻譯各組（fork agent）。只有統籌同老闆講話，一律白話中文，不准英文。
- 老闆要求：
  - 唔准停，除非佢講「停」。雲端做好、驗收過就直接上線，上線即通知，唔好等佢問。
  - 誠實準時，唔准「講做唔做」。
  - 每次上線前要照 `/home/claude/LINES.md`「上線前驗收」：打包版、新存檔、男女主各一條龍、截圖、`/home/claude/docs/qa/<patch>/report.md`，0 阻擋錯誤先上。
  - 全程 Opus 5.5，任何環節**禁用 Fable 模型**；生圖工具必須可商用；輝哥只用 ChatGPT 生。
- 規矩總表：`/home/claude/LINES.md`。必讀以下各節：
  - 多語言、命名定案、民俗原則（一切按傳說）
  - 宗教字樣例外：祭祀紙品照傳統
  - 竹篙鬼設定
  - 審查分工：鬼怪文字唔使老闆審，只審美術
  - 審查表做法
- 進度流水：`/home/claude/INT_STATUS.md`（每個 agent 每階段寫一行）。老闆待辦：`/home/claude/BOSS_BACKLOG.md`。

## 1. 線上狀態
- **live ＝ 補丁 77**（15:46）
  - md5 `71c6b1b07c1fa0cec5058a7e29cd675f`
  - hotfix60 = d49b0229，wt/main = 75ba918f
- 77 內容：
  - 民俗修正 25 處
  - 冥幣 A/B 輪流
  - 輝哥劇情分件動畫
  - 加入片段第一批 24 隻
  - 化寶爐無專屬圖包裹：衣箱／紅衣袋／藍衣袋輪流
  - 竹篙鬼暫關
- 76（13:37）：鬼加入出場片段系統、椰子砸死鬼樣板。

## 2. 發佈流程（照舊）
1. 打包：`bash /tmp/inttools57/prep.sh <commit> /tmp/newNN 0.10.2`
2. 自檢 34/34：`/tmp/stNN.sh`
3. 做 patch：`mkdir /tmp/patch_candNN`，curl live version.json，再 `NEW=/tmp/newNN bash /tmp/mkNN.sh /home/claude/wt/int2/godot/tools/devkit/base_0102 0.10.2 NN`
4. 部署：複製 pck＋version.json 到 wt/main/godot-update，git rm 舊 pck，commit（帶 attribution），`git -c push.negotiate=true push origin HEAD:main`
5. 核對：live `https://lawrancelow.github.io/ghost-battles/godot-update/version.json` 嘅 ver 同 md5。

其他：
- 測試：`bash /home/claude/gbslot.sh bash /home/claude/setup/edtest.sh <godotdir> <tag> res://tools/tests/X.gd all <timeout>`
- 舊問題（75 基線已有，唔擋上線）：abform 69/2、onboard 70/1。
- 磁碟只剩約 2GB，打包後清 /tmp/newNN 舊版同 /tmp/edt 舊記錄。

## 3. 進行中（交接時狀態，見 INT_STATUS 最新行）
| 線 | 位置 | 狀態 |
|---|---|---|
| 補丁 78 | worktree `/home/claude/wt/p78`（branch p78，由 d49b0229） | 等級區換公告欄 A（老闆 15:26 揀 A）＋竹篙鬼重做（先見腳、可高可矮）。唔帶三色衣箱、唔帶 f2bdfe51 破紙。上線前要先俾老闆睇截圖 |
| 多語言清理 | `/home/claude/wt/i18n`（branch i18n） | 合 77、904 拼接句改整句模板、頂底欄自動縮字、缺譯清單接自檢、zh_fill 接入工具。報告 `docs/qa/i18n_s3prep/` |
| 文案組補中文底本 | `/home/claude/i18n/source/zh_fill.json` | 2727 句淨係粵語冇中文。做完要另開審稿員 |
| 翻譯第一批（名稱類） | `/home/claude/i18n/<en,ja,ko,zh_hans>/batch1/` | 四語都譯完。英、日、韓、簡中獨立審稿員 review_r1 進行中 → 譯者照改 → r2 快速核對 → 定稿 |
| 美術補齊 | `/home/claude/meeting/art_pending/TODO_20261130.md` | 盤點缺圖／佔位圖並生成，審查表 r20_* |
| 主角自訂造型 | `/home/claude/meeting/avatar/plan.md` | 可行性方案＋男女樣板＋捏人 mockup，審查表 r21_avatar_*，唔改代碼，等老闆揀 |

### 3b. 16:00 實況（每週額度用完，下列 agent 全部中斷；工作已存檔，新對話照下面接手）
- **補丁 78**：/home/claude/wt/p78 有未 commit 改動。
  - 改動檔案：core.json、ghost_join.json、lang_zh.json、story_v2.json、join_view.gd、ghost_intro.gd、chain_field.gd、main.gd、nv_village.gd、story_stage.gd。
  - 先 `git diff` 睇做到邊，補完公告欄 A＋竹篙鬼，再測試、打包、驗收、上線。
  - 可加入（老闆已選用）：
    - 三色衣箱：perf 43122878，老闆 15:26 審查表全選用，cherry-pick。
    - Tehlah 紙紮電動轎：r20_tehlah 待審，過咗先入。
  - 唔好帶 f2bdfe51（破紙，已被公告欄取代）。
  - 背景命令 /tmp/p78w/run1.sh 可能仲行緊，先查 /tmp/edt/p78lv_* 記錄。
- **多語言清理**：/home/claude/wt/i18n 中途停，`git status`／`git diff` 接手。目標見第 3 節。
- **文案組 zh_fill**：未完成，查 /home/claude/i18n/source/ 有冇半成品，冇就重做。
- **四語第一批獨立審稿**（en、ja、ko、zh_hans）：四個審稿員都中斷，review_r1.md 未寫出。重開審稿員，指示同上文（審稿員唔可以係譯者本人）。
- **主角自訂造型**：/home/claude/meeting/avatar/ 已有 plan.md、mock_m.jpg、mock_f.jpg、mock_pair.jpg、cut/、raw/。
  - 檢查完成度，補齊後放審查表 r21_avatar_*。
  - 老闆要睇方案同樣板，唔改代碼。
- **美術補齊**：已完成。
  - 清單：TODO_20261130.md。
  - 遊戲實缺只有第 3 章 Tehlah 紙紮電動轎圖示，已畫，審查表 r20_tehlah 待審。
  - 5 隻巡邏鬼（推磨鬼、聻、前女友鬼、二房東、被賣鬼）冇戰鬥骨架，加入片段播唔到，要程序用立繪整身演出。
  - 第 4–6 章市集已過審美術待程序接入。

## 4. 等老闆審（審查表）
- 審查表：https://claude.ai/artifact/TpS7pC9XHPvWWDXHkGSvmz
  - slug `d92d0aa2-ae61-43c9-8964-cb33e6f3cf5d`
  - 源碼 `/home/claude/meeting/vil2/review/index.html`
  - 意見存 collection `feedback`，用 db_list 讀。
- 規矩：老闆已定（選用／不用）嘅項目要由源碼刪走，只留待審同「要改」嘅新版。發佈前先 get_artifact。
- 而家待審：r20_tehlah（第 3 章紙紮電動轎圖示）。r17 三色衣箱老闆已全選用（入下一補丁）。之後加 r21 主角自訂造型。

## 5. 已定、未做（排隊）
- 加入片段其餘鬼：劇本已核實，在 `/home/claude/meeting/ghost_intro/join_draft.json`、`plan.md`。分批做入遊戲，竹篙鬼喺 78。
- 名鬼登場插曲 28 隻：大綱已過老闆。逐隻做，竹篙鬼先。
- 多語言第三階段：介面 → 劇情 → 閒聊，每批「翻譯 → 獨立審稿 → 上機截圖」。上線時字型放 `godot-update/l10n/<語言>/`。
- 舊待辦：
  - 市集 4–6 章、市集其餘街景寬屏
  - Bryan 市集插圖：老闆定 Bryan 唔交 AI 畫，跳過
  - pace2 測試期望、kpi Bryan 第二次搶功偶發
  - 化寶爐畫面下 toast 重疊

## 6. 重要文件
- 多語言：
  - `/home/claude/i18n/ARCH.md`、project `claude/HC_GhostBattles_i18n_Arch_20261130.md`
  - 各語 style、glossary、pilot、review
- 名鬼：
  - project `claude/HC_GhostBattles_GhostIntro_Plan_20261130.md`
  - factcheck_r1/r2、`LORE_FIX_APPLY.md`
- 美術：
  - `/home/claude/meeting/art_pending/`：r14–r19、PROGRESS.md
  - `art74/`：輝哥
  - 衣箱衣袋定稿 `art_pending/r16/final/`（原版封條 seal_ref.png 由老闆提供）
- 公告欄 A 素材：`art_pending/r19/`（board_a_blank.png、README 座標）

## 7. 收工前存檔（16:2x）
- GitHub 分支（全部已推）：coord-archive（本存檔）、p78、wip-perf（三色衣箱 43122878＋作廢破紙 f2bdfe51）、i18n（63930b7e，s3prep 半成品）、wip-hf60、wip-market、wip-market-bal2（舊 worktree 未提交改動備份）、hotfix60、main。
- 注意：新對話工作區係空嘅，要由 GitHub clone 呢啲分支接手，唔可以假設 /home/claude 仲喺度。
- 清理記錄：coord/CLEANUP_20261130.md。meeting/ 底下 2.0G 美術原圖只喺舊工作區（太大冇推），定稿已在 coord-archive/art 同遊戲 repo。

## 8. 最終狀態（本對話收工）
- live＝補丁 78（md5 c3092d7d616cc08d0483fcfca4ee036a）：公告欄 A、竹篙鬼重做（先見腳、可高可矮）、三色衣箱。hotfix60＝39370648，main＝d5913173。
- 未做／暫停（下個對話照需要接）：多語言 batch1 四語獨立審稿、文案 zh_fill（補中文底本）、i18n s3prep（分支 i18n 63930b7e 半成品）、主角自訂造型（coord-archive/avatar 半成品）、Tehlah 圖示待審、其餘加入片段與名鬼插曲、5 隻巡邏鬼冇戰鬥骨架。
- 補丁 79（18:1x）：竹篙鬼腳換老闆 ChatGPT 生成圖（galah_leg_l/r，game/onboard/galah_legs.gd），刪代碼畫紗籠。live md5 064c99aac39e28bf67baa4554bee7f3e，hotfix60＝6281fd6d，main＝b537754e。已知小瑕疵：荒村伏筆腳偏幼。
