# art74 紙紮輝（輝哥）美術交付

ChatGPT（免費帳號）畫人物，Gemini（免費）協助做 CG 乾淨背景及人物分層。全部去背、無文字。審查表項目 r11_hui_*（美術試稿意見表 https://claude.ai/artifact/TpS7pC9XHPvWWDXHkGSvmz ）。

## 立繪與頭像
| 檔案 | 尺寸 | 大小 | 用途 |
|---|---|---|---|
| `cut_hui_full_a.png` | 740×1370 | 1635 KB | 劇情立繪 候選 A（四分三側身）→ 審查 r11_hui_stand_a |
| `cut_hui_full_b.png` | 733×1396 | 1737 KB | 劇情立繪 候選 B（Q版，推薦；表情/動態以此為準）→ r11_hui_stand_b |
| `cut_hui_a_s.png` | 384×384 | 28 KB | 對白頭像 候選 A（384×384，同 kpi_boss_chen_s 規格）→ r11_hui_avatar |
| `cut_hui_b_s.png` | 384×384 | 34 KB | 對白頭像 候選 B（推薦）→ 對白框、頂部提示條、倉庫總覽「賣貨」一行小頭像 |

## 表情 6 款（同一張表情表，大小位置一致可疊換）→ r11_hui_expr
| 檔案 | 尺寸 | 大小 | 用途 |
|---|---|---|---|
| `cut_hui_smirk_bust.png` | 461×488 | 448 KB | hui_smirk 奸笑：劇情對白換表情（半身） |
| `cut_hui_smirk_s.png` | 384×384 | 41 KB | hui_smirk 奸笑：對白頭像 384×384 |
| `cells/hui_smirk.png` | 512×512 | 417 KB | 表情表原格（未去背參考） |
| `cut_hui_sell_bust.png` | 504×487 | 485 KB | hui_sell 推銷：劇情對白換表情（半身） |
| `cut_hui_sell_s.png` | 384×384 | 36 KB | hui_sell 推銷：對白頭像 384×384 |
| `cells/hui_sell.png` | 512×512 | 440 KB | 表情表原格（未去背參考） |
| `cut_hui_disgust_bust.png` | 478×487 | 461 KB | hui_disgust 嫌棄：劇情對白換表情（半身） |
| `cut_hui_disgust_s.png` | 384×384 | 38 KB | hui_disgust 嫌棄：對白頭像 384×384 |
| `cells/hui_disgust.png` | 512×512 | 430 KB | 表情表原格（未去背參考） |
| `cut_hui_awk_bust.png` | 474×476 | 457 KB | hui_awk 尷尬：劇情對白換表情（半身） |
| `cut_hui_awk_s.png` | 384×384 | 39 KB | hui_awk 尷尬：對白頭像 384×384 |
| `cells/hui_awk.png` | 512×512 | 423 KB | 表情表原格（未去背參考） |
| `cut_hui_money_bust.png` | 503×484 | 492 KB | hui_money 見錢：劇情對白換表情（半身） |
| `cut_hui_money_s.png` | 384×384 | 36 KB | hui_money 見錢：對白頭像 384×384 |
| `cells/hui_money.png` | 512×512 | 448 KB | 表情表原格（未去背參考） |
| `cut_hui_pity_bust.png` | 477×484 | 442 KB | hui_pity 扮可憐：劇情對白換表情（半身） |
| `cut_hui_pity_s.png` | 384×384 | 38 KB | hui_pity 扮可憐：對白頭像 384×384 |
| `cells/hui_pity.png` | 512×512 | 411 KB | 表情表原格（未去背參考） |

## 相遇 CG（荒村化寶爐）→ r11_hui_cg_m / r11_hui_cg_f / r11_hui_layers_m / r11_hui_layers_f
| 檔案 | 尺寸 | 大小 | 用途 |
|---|---|---|---|
| `cg_layers/cg_hui_meet/afu.png` | 448×828 | 972 KB | 主角層（男） |
| `cg_layers/cg_hui_meet/bg.png` | 1448×1086 | 2713 KB | 背景層（Gemini 重畫乾淨版，兩版共用） |
| `cg_layers/cg_hui_meet/chars_inplace.png` | 1448×1086 | 4131 KB | 全部人物合一層（原位，備用） |
| `cg_layers/cg_hui_meet/hui.png` | 828×1045 | 2312 KB | 輝哥層（含紙灰煙霧、扯著的紅布） |
| `cg_layers/cg_hui_meet/layout.json` | - | 0 KB | 各層位置 x,y,h（歸一化）及像素框 |
| `cg_layers/cg_hui_meet/xiaozhi.png` | 310×491 | 406 KB | 小紙層 |
| `cg_layers/cg_hui_meet_f/afuf.png` | 448×828 | 936 KB | 主角層（女） |
| `cg_layers/cg_hui_meet_f/bg.png` | 1448×1086 | 2713 KB | 背景層（Gemini 重畫乾淨版，兩版共用） |
| `cg_layers/cg_hui_meet_f/chars_inplace.png` | 1448×1086 | 3999 KB | 全部人物合一層（原位，備用） |
| `cg_layers/cg_hui_meet_f/hui.png` | 828×1045 | 2238 KB | 輝哥層（含紙灰煙霧、扯著的紅布） |
| `cg_layers/cg_hui_meet_f/layout.json` | - | 0 KB | 各層位置 x,y,h（歸一化）及像素框 |
| `cg_layers/cg_hui_meet_f/xiaozhi.png` | 310×491 | 394 KB | 小紙層 |
| `cg_layers/cg_layers_hui.json` | - | 3 KB | cg_hui_meet / cg_hui_meet_f 兩條 cg_layers.json 格式條目（bg、cam、layers fx、粒子），程序組可直接併入 assets/cg_layers.json（路徑需按實際放置位置改） |

## 動態 → r11_hui_idle / r11_hui_appear
| 檔案 | 尺寸 | 大小 | 用途 |
|---|---|---|---|
| `motion/hui_motion.json` | - | 1 KB | 動態規格：樞紐點、待機循環 2.4 秒（呼吸/搖擺/浮動）、出場 1.6 秒（煙＋紙灰粒子、0.55→1.06→1.0 彈出） |
| `motion/hui_idle.gif` | 420×560 | 1556 KB | 待機預覽（示意） |
| `motion/hui_appear.gif` | 420×560 | 783 KB | 出場預覽（示意） |

**已做（v2）：** B 款分件在 `parts/b/`，撥算珠＋瞇眼笑＋眨眼的參數在 `parts/b/rig.json`，預覽在 `parts/b/rig_preview.gif`。

## 原圖與工具
| 檔案 | 尺寸 | 大小 | 用途 |
|---|---|---|---|
| `raw/cg_hui_meet_bg_raw.png` | 1376×768 | 1833 KB | ChatGPT/Gemini 原圖 |
| `raw/cg_hui_meet_chars_f_raw.png` | 1428×736 | 856 KB | ChatGPT/Gemini 原圖 |
| `raw/cg_hui_meet_chars_raw.png` | 1428×736 | 855 KB | ChatGPT/Gemini 原圖 |
| `raw/cg_hui_meet_f_v1.png` | 1448×1086 | 3894 KB | ChatGPT/Gemini 原圖 |
| `raw/cg_hui_meet_v1.png` | 1448×1086 | 4091 KB | ChatGPT/Gemini 原圖 |
| `raw/hui_expr_v1.png` | 1536×1024 | 2839 KB | ChatGPT/Gemini 原圖 |
| `raw/hui_full_v1.png` | 1024×1536 | 1952 KB | ChatGPT/Gemini 原圖 |
| `raw/hui_full_v2.png` | 1024×1536 | 1981 KB | ChatGPT/Gemini 原圖 |
| `wcut.py` | - | 1 KB | 去背／頭像／CG分層／預覽／GIF 腳本 |
| `avatar.py` | - | 2 KB | 去背／頭像／CG分層／預覽／GIF 腳本 |
| `cglayer.py` | - | 2 KB | 去背／頭像／CG分層／預覽／GIF 腳本 |
| `mkprev.py` | - | 4 KB | 去背／頭像／CG分層／預覽／GIF 腳本 |
| `motion/mk_gif.py` | - | 2 KB | 去背／頭像／CG分層／預覽／GIF 腳本 |

## 已知問題
- 已解決（v2）：CG 裡的輝哥已換成 B 款（金牙、Q 版胖、捧算盤、金鏈）。舊層備份在 `cg_layers/_v1/`。
- 已處理：立繪、表情半身、頭像的淡白描邊（外緣 1px 淺色毛邊＋外輪廓上的白色紙紋點）已用 `dehalo.py` 清走，暗底上看不到白邊；大片淺色（鬼尾、白衫）不受影響。
- CG 背景是 Gemini 重畫，細節與原圖不逐點相同；人物位置的背景原本被蓋住，正常顯示看不出。
- 頭像圓盤：圓心 (192,192)、半徑約 64，量自 kpi_boss_chen_s。

## 算盤＋眼睛分件做法（A、B 兩款通用；未生成，等老闆揀款後才做）

目標：待機時撥算珠（算珠左右跳）、瞇眼笑（眼睛換成瞇眼），其餘身體仍用現有呼吸／搖擺／浮動。

1. **定底圖**：用老闆揀定那款的 `cut_hui_full_{a|b}.png`（原圖 `raw/hui_full_v{1|2}.png`）做底，所有分件都要和它同一張畫布、同一位置（像素對齊），方便直接疊。
2. **出「無算盤」身體**：把原圖（白底版）上傳 ChatGPT，要求「同一張圖、人物姿勢位置完全不變，只把手上的算盤拿走，雙手保持原本手勢，白底」。如 ChatGPT 改動人物，改用 Gemini 做同一指令（Gemini 保位置較穩）。用 `wcut.py` 去背，再跑 `dehalo.py`。
3. **出算盤分件**：
   - 算盤框：從原圖用遮罩裁出算盤（手指壓住的部分保留在身體層，算盤層放在手後面 z 較低，或放在手前面但扣走手指）。
   - 算珠：請 ChatGPT 另畫「同畫風的單粒算盤珠、木色、白底」1 張，去背後作為可移動的單粒珠；或直接從算盤圖中把每粒珠剪出。
   - 動態：每 1.5–3 秒隨機 1–3 粒珠沿桿左右移 6–10px（0.08 秒），配手指輕彈（身體層用手部小旋轉，樞紐在手腕）。
4. **出眼睛分件**：
   - 用表情表已有的眼型做參考（hui_sell 已是瞇眼笑）。請 ChatGPT「同一張立繪，只把眼睛改成瞇眼笑，其他一切不變，白底」。
   - 兩張（原眼、瞇眼）相減找出不同區域，取眼部方框（加 4px 邊）裁成 `hui_eye_open.png`、`hui_eye_squint.png`，記下座標。
   - 動態：待機中每 4–7 秒換成瞇眼 0.6–1.0 秒；另加普通眨眼（0.12 秒），可借用瞇眼圖。
5. **對齊檢查**：每個分件疊回身體，與原立繪做 50% 混合，應完全重合；不重合就用 `layout.json` 方式記偏移。
6. **交付格式**：`parts/{a|b}/body.png`、`abacus.png`、`bead.png`、`eye_open.png`、`eye_squint.png` 和 `parts/{a|b}/rig.json`（各件 x,y,z、樞紐點、動態參數，沿用 `motion/hui_motion.json` 的寫法）。
7. **注意**：A 款算盤在右手側斜拿，珠較少露出，撥珠效果比 B 弱；B 款雙手捧算盤，珠全部露出，最適合撥珠。若揀 A，可只做眼睛分件加手指彈動。

## v2 更新（2026-11-30）

### 對白頭像：頭部出框
- `cut_hui_{b,smirk,sell,disgust,awk,money,pity}_s.png` 已換成新版，尺寸 **384×440**（舊版 384×384，備份為 `*_s_v1.png`）。
- 圓框圓心固定在 **(192,248)**，半徑 64，紫底加金圈。頭頂和兩側頭部衝出框外，上身留在框內。引擎要把圓心對到原本頭像圓心的位置，上方多出的 56px 讓頭出框。
- 產生腳本：`avatar2.py`。A 款 `cut_hui_a_s.png` 沒有用到，保持舊版。

### 相遇 CG v2（輝哥換 B 款）
- `raw/cg_hui_meet_v2_raw2.jpeg`：Gemini 改圖原檔（1200×896）；`raw/cg_hui_meet_v2_iso_raw.jpeg`：Gemini 白底隔離，用來做遮罩。
- `cglayer_hui2.py`：顏色取自改圖，遮罩取自隔離圖，收邊 2px 後輸出新的 `hui.png`。新層只有人物，不再包含煙。
- 新的輝哥層位置 px 是 [929,263,1409,981]，已寫入 `layout.json` 和 `cg_layers_hui.json`。阿福、阿福女、小紙、背景層都不變。
- 男女兩版原圖的右半（輝哥、小紙、背景）逐像素相同，所以女主版直接沿用男主版的新輝哥層。
- 合成圖：`raw/cg_hui_meet_v2.png`、`raw/cg_hui_meet_f_v2.png`（1448×1086）。

### B 款分件（`parts/b/`）
| 檔案 | 說明 |
|---|---|
| `body.png` | 733×1396，和 `cut_hui_full_b.png` 同一張畫布。算盤的位置已挖空，手指和金鏈保留 |
| `abacus.png` | 算盤框、桿和不動的珠（已裁到外框，座標見 rig.json）。5 粒可動珠原本的位置已補成桿或空隙 |
| `bead_b1`–`b5.png`、`bead.png` | 5 粒可動算珠（原位裁出）＋1 粒通用珠 |
| `eye_open.png`／`eye_squint.png` | 兩隻眼合成一個框（258,268）–（600,410）。瞇眼版是程序畫的上弧線，皮膚用額頭紋理以 Poisson 融合補上 |
| `rig.json` | 疊放次序：算盤 z1、珠 z2、身體 z3、眼 z4（身體壓在算盤上，手指自然蓋住算盤）。撥珠每 1.5–3 秒隨機撥 1–3 粒，沿桿方向 [0.33,0.94] 移 6–10px，動作 0.08 秒，停 0.5–0.9 秒後回位；瞇眼每 4–7 秒一次，維持 0.6–1.0 秒；眨眼每 2.5–4 秒一次，0.12 秒 |
| `rig_preview.gif` | 上半身特寫，8 秒一個循環 |
- 對齊檢查：各件疊回後和原立繪比較，預乘色平均差小於 0.01。
- 腳本：`mkparts_b.py`、`mkeyes_b.py`、`mkrig_b.py`。審稿預覽圖由 `mkprev2.py` 產生。
