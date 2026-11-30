# 《過勞鬼大作戰》統籌交接（2026-11-30 21:30 最終版）

> 新對話第一件事：讀完呢份，再讀同目錄嘅 LINES.md（全部規矩）、INT_STATUS.md 尾 30 行、BOSS_BACKLOG.md。
> 新對話工作區係空嘅：所有嘢都要由 GitHub `lawrancelow/ghost-battles` clone。唔好假設 /home/claude 或 /tmp 仲有任何嘢。

## 0. 同老闆（Lawrance）點講嘢、點做事——今日嘅教訓
1. **一律白話中文**，唔准英文。全程 Opus 5.5，任何環節（包括 agent）禁用 Fable 模型。生成工具必須可商用。
2. **佢叫做咩就做咩，冇叫嘅唔好做。** 今日犯過：佢叫「清理乾淨圖片」，我哋自作主張去「Q版重畫」，佢大怒。改圖＝只處理現有圖，唔准重畫。
3. **要生成嘅圖由我哋自己生成，唔准叫老闆自己去生成。** 方法：Claude in Chrome（老闆嘅 Chrome，ChatGPT Plus 帳號）。內置瀏覽器係免費帳號，而且入面有老闆未送出嘅草稿，唔好掂。
4. **做好就上線、上線就通知**，唔好等佢問。講時間要老實。
5. 佢講「不需要測試」＝唔跑測試直接打包上線（只要打包成功）。冇講就照 LINES.md「上線前驗收」做齊。
6. **佢指出問題但睇唔清位置時**：叫佢喺 Mac 用 `Command+Shift+4` 截圖 → 點右下角縮圖 → 用筆（標記）圈／塗 → 拖入對話。今日佢直接喺我哋嘅洋紅色檢查圖上用洋紅色塗住要清嘅位，用「同原檢查圖逐像素比對」就攞到準確位置。
7. 交圖俾佢睇：用洋紅色底做檢查圖（透明位一眼睇到），檔名用英文。
8. 審查表只放「美術」待審項；鬼怪文字、出處唔使佢審（統籌自己獨立核查）。佢已定（選用／不用）嘅項目要由源碼刪走。
9. 民俗「一切按傳說」；祭祀紙品上傳統字樣照畫（「這是傳統」）；竹篙鬼可高可矮、出場先見腳。

## 1. 線上狀態（21:30 核對過）
- **live＝補丁 83**（20:42 上線），版本 0.10.2，md5 `9bfc4af960457b9d273809535ff1f91d`
- 分支：`main`＝3cad9eeb（godot-update/ 放更新包）；`hotfix60`＝`p78`＝911647d1（遊戲源碼最新）
- 今日補丁：77（民俗修正等）→ 78（公告欄 A、竹篙鬼重做、三色衣箱）→ 79（老闆腳圖）→ 80（KS08 褲版＋竹林背景）→ 81（紗籠版）→ 82（竹篙鬼正常高度放大到約阿福 1.45 倍、腳等比例）→ 83（紗籠圖／竹腳圖重新去底，按老闆塗色清走頭髮縫灰塊、右手臂與衫之間白縫）
- 竹篙鬼素材：`godot/assets/spr/galah_sarong.webp`（359×1501，紗籠全身＋頭像）、`galah_bamboo_legs.webp`（670×1498，見腳）、`bg_bamboo`（夜晚竹林背景）。相關代碼：game/onboard/galah_legs.gd、ui/story_stage.gd、ui/nv_village.gd、game/join/join_view.gd。圖尺寸唔好改，代碼參數靠呢個尺寸。
- ChatGPT 原圖、提示詞、去底前備份：coord-archive 分支 `art/galah_ks08/`

## 2. 發佈流程（新工作區要先搭環境）
1. 環境：下載 Godot 4.3-stable linux（放 /opt/godot/Godot_v4.3-stable_linux.x86_64）同 export templates；clone `hotfix60` 同 `main`。首次要 `--headless --import`（幾分鐘）。
2. 工具腳本：coord-archive 分支 `coord/tools/`（prep.sh、st.sh、mkpatch.sh、upg_chain.sh、mkNN_template.sh）。腳本寫死咗舊路徑（/home/claude/wt/int、int2、/tmp/patch_candNN），要改成新 clone 位置。底包清單在遊戲 repo `godot/tools/devkit/base_0102/`，pck 工具在 `godot/tools/update/`（pck.py、make_pck.gd）。
3. 步驟：prep（git archive＋匯出 Android／Linux pck）→（要測試時）自檢 34/34 → 由 live version.json 開 `/tmp/patch_candNN` → mkNN 做差分補丁（單檔要 < 100MiB）→ 複製 pck＋version.json 入 main 嘅 `godot-update/`，git rm 舊一版 pck → commit（帶 attribution）→ `git -c push.negotiate=true push origin HEAD:main` → 核對 https://lawrancelow.github.io/ghost-battles/godot-update/version.json 嘅 ver 同 md5（約 1–3 分鐘生效）。
4. 下一個補丁號：84。

## 3. 審查表
- https://claude.ai/artifact/TpS7pC9XHPvWWDXHkGSvmz（slug `d92d0aa2-ae61-43c9-8964-cb33e6f3cf5d`），源碼喺 coord-archive `review/index.html`，意見喺 artifact db collection `feedback`（db_list 讀）。
- 而家待審：r20_tehlah（第 3 章紙紮電動轎圖示）。發佈新版前先讀 feedback、剪走已定項。

## 4. 暫停中（老闆 16:09 指示「美術組暫停、唔做後續」；佢冇再叫就唔好自己開）
| 線 | 存檔位置 | 狀態 |
|---|---|---|
| 多語言 batch1 四語（en/ja/ko/zh_hans）獨立審稿 | coord-archive `i18n/` | 譯完，審稿員中斷未出 review_r1 |
| 文案 zh_fill（2727 句只有粵語冇中文底本） | coord-archive `i18n/source/` | 未完成 |
| i18n s3prep（拼接句改模板、自動縮字） | 分支 `i18n` 63930b7e | 半成品 |
| 主角自訂造型方案 | coord-archive `avatar/` | 半成品，做完放審查表 r21_avatar_* |
| 其餘鬼加入片段、名鬼登場插曲 28 隻 | coord-archive `meeting/ghost_intro/` | 大綱／劇本已核實，未入遊戲 |
| 5 隻巡邏鬼冇戰鬥骨架（推磨鬼、聻、前女友鬼、二房東、被賣鬼） | — | 要程序用立繪整身演出 |
| 市集 4–6 章接入 | — | 美術已過審，待程序 |

## 5. 其他 GitHub 分支
coord-archive（本存檔：coord/、art/、avatar/、i18n/、meeting/、review/、qa/）、p78、hotfix60、main、wip-perf（三色衣箱已入；f2bdfe51 破紙作廢唔好用）、i18n、wip-hf60、wip-market、wip-market-bal2（舊 worktree 備份）。
舊工作區 meeting/ 底下約 2GB 美術原圖冇推（太大），定稿已在 coord-archive/art 同遊戲 repo。

## 6. 開新對話時點樣叫接手（俾老闆照抄）
「你係《過勞鬼大作戰》統籌。先把 GitHub repo lawrancelow/ghost-battles 加入對話，clone 佢嘅 coord-archive 分支，讀 coord/HANDOVER_LATEST.md，再讀 coord/LINES.md 同 coord/INT_STATUS.md 尾 30 行，照住接手。」
（Project 文件位已滿，交接只存 GitHub。）
