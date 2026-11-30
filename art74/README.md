# art74 紙紮輝（輝哥）美術交付

ChatGPT（免費帳號）畫人物，Gemini（免費）協助做 CG 乾淨背景及人物分層。全部去背、無文字。審查表項目 r11_hui_*（美術試稿意見表 https://claude.ai/artifact/TpS7pC9XHPvWWDXHkGSvmz ）。

## 立繪與頭像
| 檔案 | 尺寸 | 大小 | 用途 |
|---|---|---|---|
| `cut_hui_full_a.png` | 740×1370 | 1642 KB | 劇情立繪 候選 A（四分三側身）→ 審查 r11_hui_stand_a |
| `cut_hui_full_b.png` | 733×1396 | 1743 KB | 劇情立繪 候選 B（Q版，推薦；表情/動態以此為準）→ r11_hui_stand_b |
| `cut_hui_a_s.png` | 384×384 | 29 KB | 對白頭像 候選 A（384×384，同 kpi_boss_chen_s 規格）→ r11_hui_avatar |
| `cut_hui_b_s.png` | 384×384 | 34 KB | 對白頭像 候選 B（推薦）→ 對白框、頂部提示條、倉庫總覽「賣貨」一行小頭像 |

## 表情 6 款（同一張表情表，大小位置一致可疊換）→ r11_hui_expr
| 檔案 | 尺寸 | 大小 | 用途 |
|---|---|---|---|
| `cut_hui_smirk_bust.png` | 461×488 | 450 KB | hui_smirk 奸笑：劇情對白換表情（半身） |
| `cut_hui_smirk_s.png` | 384×384 | 41 KB | hui_smirk 奸笑：對白頭像 384×384 |
| `cells/hui_smirk.png` | 512×512 | 417 KB | 表情表原格（未去背參考） |
| `cut_hui_sell_bust.png` | 504×487 | 488 KB | hui_sell 推銷：劇情對白換表情（半身） |
| `cut_hui_sell_s.png` | 384×384 | 36 KB | hui_sell 推銷：對白頭像 384×384 |
| `cells/hui_sell.png` | 512×512 | 440 KB | 表情表原格（未去背參考） |
| `cut_hui_disgust_bust.png` | 478×487 | 464 KB | hui_disgust 嫌棄：劇情對白換表情（半身） |
| `cut_hui_disgust_s.png` | 384×384 | 39 KB | hui_disgust 嫌棄：對白頭像 384×384 |
| `cells/hui_disgust.png` | 512×512 | 430 KB | 表情表原格（未去背參考） |
| `cut_hui_awk_bust.png` | 474×476 | 459 KB | hui_awk 尷尬：劇情對白換表情（半身） |
| `cut_hui_awk_s.png` | 384×384 | 39 KB | hui_awk 尷尬：對白頭像 384×384 |
| `cells/hui_awk.png` | 512×512 | 423 KB | 表情表原格（未去背參考） |
| `cut_hui_money_bust.png` | 503×484 | 494 KB | hui_money 見錢：劇情對白換表情（半身） |
| `cut_hui_money_s.png` | 384×384 | 36 KB | hui_money 見錢：對白頭像 384×384 |
| `cells/hui_money.png` | 512×512 | 448 KB | 表情表原格（未去背參考） |
| `cut_hui_pity_bust.png` | 477×484 | 445 KB | hui_pity 扮可憐：劇情對白換表情（半身） |
| `cut_hui_pity_s.png` | 384×384 | 39 KB | hui_pity 扮可憐：對白頭像 384×384 |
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
| `motion/hui_idle.gif` | 420×560 | 1596 KB | 待機預覽（示意） |
| `motion/hui_appear.gif` | 420×560 | 801 KB | 出場預覽（示意） |

**未做：** 撥算珠、瞇眼笑需要算盤／眼睛分件，目前立繪是整張，未拆件。要做的話美術組再出分件。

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
| `wcut.py` | - | - | 去背／頭像／CG分層／預覽／GIF 腳本 |
| `avatar.py` | - | - | 去背／頭像／CG分層／預覽／GIF 腳本 |
| `cglayer.py` | - | - | 去背／頭像／CG分層／預覽／GIF 腳本 |
| `mkprev.py` | - | - | 去背／頭像／CG分層／預覽／GIF 腳本 |
| `motion/mk_gif.py` | - | - | 去背／頭像／CG分層／預覽／GIF 腳本 |

## 已知問題
- CG 裡的輝哥是獠牙、身形較瘦，與立繪 B（金牙、Q 版胖）不完全一致；要統一需重畫 CG。
- 立繪及表情去背邊有一圈淡白描邊（ChatGPT 貼紙風），暗底上看得到，可再修。
- CG 背景是 Gemini 重畫，細節與原圖不逐點相同；人物位置的背景原本被蓋住，正常顯示看不出。
- 頭像圓盤：圓心 (192,192)、半徑約 64，量自 kpi_boss_chen_s。
