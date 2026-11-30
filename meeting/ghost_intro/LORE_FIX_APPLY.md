# 遊戲資料民俗修正：套用說明（統籌 11-30，跟 76 之後下一個補丁）
來源：factcheck_r1.md、factcheck_r2.md、n30_lore_fix.json（13 key）。
## 套用規則（核查員 r2 要求）
1. 先改生成源碼（tools/newghost/ng_src.py、ng_src2.py 等）再 build；唔好只改 json。
2. 重跑 jsgen（網頁版鏡像 jsgen/*.gd 都要清）。
3. 完成後 grep 舊字＝0：大煙、檸檬（Mae Nak 相關）、骨灰想返鄉、馬來世界（Jenglot）、手指變長（Aswang）、喉細如針。
## r2 補充（n30_lore_fix 冇列、一齊改）
- Kapre：nat/newghost.json 稱號「樹頂食大煙」→「樹頂食雪茄」；技能「大煙圈」→「雪茄煙圈」。
- Mae Nak：檸檬→青檸 5 處：mv_story.json 4253–4254、chain.json 631–632、outpost.json 1134–1135、skills2.json「伸手執檸檬」→「伸手執青檸」、market_ops.json 霧谷茶材料；連生成源碼。
- 聶小倩：newghost2.json 稱號「骨灰想返鄉」→「朽骨想遷葬」。
- Vetala：新 trait 要補 lang_zh.json 及 core.json LANG_ZH 中文對照：「你一答對，它就飛回樹上，搬它回村要搬好多趟。」
- 餓鬼王 trait 刪「喉細如針」（統籌決定，與 plan 一致）。
- Tikbalang 閒聊「我食煙斗」：套用時順手核對（菲律賓傳說 Tikbalang 有吸煙形象的說法，如冇可靠出處就改「我食雪茄」或刪）。
## 驗收
新測試 lore_fix_test：上面每個舊字 grep 0；繁中／粵語／簡中介面截圖 Kapre、Mae Nak、聶小倩、Vetala 圖鑑卡。
