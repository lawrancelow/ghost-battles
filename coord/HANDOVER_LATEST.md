# 《過勞鬼大作戰》統籌交接（2026-12-01 最新版）

> 新對話第一件事：讀完呢份，再讀同目錄嘅 LINES.md（全部規矩）、INT_STATUS.md 尾 30 行、BOSS_BACKLOG.md。
> 新對話工作區係空嘅：所有嘢都要由 GitHub `lawrancelow/ghost-battles` clone。唔好假設 /home/claude 或 /tmp 仲有任何嘢。
> **搭環境**：照 coord/tools/v2/SETUP.md（約 10 分鐘；已驗證可複現線上補丁）。
> **後台長任務**：Bash 用 run_in_background 跑；但回覆完之後進程會被停，所以要等佢跑完先回覆老闆（每次 sleep ≤ 10 分鐘輪詢）。

## 0. 同老闆點講嘢、點做事
1. 一律白話中文（簡體），唔准英文；全程 Opus 5.5，任何環節（包括 agent）禁用 Fable。生成工具必須可商用。
2. 佢叫做咩就做咩；改圖＝只處理現有圖，唔准重畫。要生成嘅圖由我哋自己生成（Claude in Chrome，老闆 ChatGPT Plus）。
3. 做好就上線、上線就通知；講時間要老實。冇講「不需要測試」就照 LINES.md「上線前驗收」做齊。
4. **凡係要老闆驗收或拍板嘅嘢，一律放入審查表（驗收及審查清單），唔准只喺對話問**（老闆 12-01 14:16 再強調）。審查表分三部分：①遊戲驗收清單（每個上線補丁嘅新功能，逐項寫驗收步驟＋截圖，掣＝通過／有問題）②要拍板嘅事（每項列選項，建議放第一，掣用 opts 自訂）③美術待審。要揀方案時直接做成圖片放入去。
5. 翻譯／審稿要分開兩個 agent（審稿員唔可以係譯者）。

## 1. 線上狀態
- **live＝補丁 84**（12-01 上線）：加入片段補齊 119 隻（冇骨架 61 隻用立繪整身演出）；名鬼登場插曲 27 隻（男女主）。md5 947d2409…，main 5c3d554；hotfix60＝p78＝629275c。
- **補丁 85（驗收中，分支 p84，commit 9e2e2fd）**：
  1. 市集第 4–6 章已過審新攤 26 台上架（第 5 章商品用紙紮版 r14；圖由 coord-archive art/r14/goods_ch5_paper_gpt_view.jpg 按物件切；工具 tools/devkit/art/market_ch456_import.py）＋本章獨有商品換定稿圖示（market_goods_live.json icon_set）。
  2. 移動村派鬼名單加「派遣」掣。
  3. 中文模式補 2706 句粵語原句嘅書面中文（i18n/zh_fill，寫手＋獨立審稿；併入 data/lang_zh.json）。仲有 782 句係程式寫死唔經 DB.L，要程序線處理（tools/i18n/merge_zh_fill_report.json manual_code）。
  4. 倉庫總覽改版「全部資源」：老闆揀 A＋C（頂部四大數＋快不夠提示＋生產鏈四段圖示格＋詳情卡）。示意圖存 /home/claude/mock_store（已作廢）。
- 下一個補丁號：86（85 上線後）。

## 2. 發佈流程
見 coord/tools/v2/SETUP.md。驗收腳本：setup/flow.sh（打包版新存檔一條龍，男女）、setup/st.sh（自檢 34＋full）。回歸：p76、p78galah 男女、joss、market_test、p84gi、p84join、p74、p73、p85store_shots。

## 3. 審查表
- https://claude.ai/artifact/TpS7pC9XHPvWWDXHkGSvmz（slug d92d0aa2-…），源碼 coord-archive review/index.html。12-01 14:19 版：驗收 v85_store／v85_build／v85_upgrade／v85_market／v85_dispatch／v85_zh／v86_pg；拍板 d_skin、d_tr2、d_standup、d_aircon、d_stall、d_dagong、d_lime、d_ehou、d_en、d_ja_bao、d_ja_pang、d_ko_chen、d_ko_kaki；美術 r20_tehlah。結果用 db_list feedback 讀。

## 4. 進行中／待辦
| 線 | 狀態 |
|---|---|
| 皮膚系統（老闆 12-01：唔做捏人，造型改皮膚，遊戲內獲得或付費，各有加成） | 方案 v1：avatar/skin_plan_v1.md，**等老闆點頭** |
| 多語言 | 第一批（名稱＋簡中 UI）四語審完、必改已套；第二批任務文字：簡中已譯（i18n/zh_hans/batch2），英日韓譯者被老闆停咗（等指示先再開）。六語切換架構喺分支 i18n（77e9bd4），s3prep 半成品 63930b7，未合入主線 |
| 多語言討論項（等老闆） | 棟篤笑／脫口秀；英文拼寫政策；「長臂凍檸茶」要唔要跟 Mae Nak 改青檸；「細喉搶食」（餓鬼王招式名，違反唔用喉細如針）——各組 review_b1.md 第 3 節 |
| 名鬼插曲 | 27 隻已上線；劇本源 tools/ghost_intro/gi_src.py |
| 巡邏鬼 | 加入片段已用立繪演出；戰鬥骨架未做（如要再開） |

## 5. 分支
coord-archive（存檔）、p84（85 開發中）、hotfix60／p78（線上源碼）、main（更新包）、i18n、meeting-assets（美術原圖切件，960MB）。


## 12-01 更新
- 補丁 85 已上線（全部資源＋建造／升級進度條，源 553a11d）。下一步：皮膚方案等老闆點頭；英日韩第二批翻譯停住等指示；多語言討論項等拍板。
