# 補丁 78 驗收報告（11-30，本對話最後一版）
來源 commit：p78 39370648（d49b0229 → d970d108 公告欄 A＋竹篙鬼 → cherry-pick 三色衣箱 43122878）
## 內容
1. 等級區換公告欄 A（小瓦頂木告示牌；破紙「村長」Yuji Boku OFL 烘焙；等級數字疊下方木牌、淺色描邊，1–3 位數）。
2. 竹篙鬼重做（可高可矮、先見腳）：插曲先見兩條竹竿腳→變高頸卡住→縮回正常高度對話；荒村伏筆閃過一雙腳；加入片段 hantugalah 先出腳；ghost_intro ON。
3. 三色衣箱（綠／藍／紫，原版封條保留）。
4. 冇帶 f2bdfe51 破紙、冇帶 Tehlah（pck 核對 0）。
## 測試
- 開發版：p78galah 男女 15/0、p78lv 男女 13/0、p77 男女 80/0、p77b 6/0、p78chest 7/0、joss 76/0、p63 9/0。
- 打包版：selftest 34/34 SE 0；full 314s SE 0。
- 打包版新存檔一條龍：男 RESULT ok=8 bad=0 issues=0（156 張）、女 ok=8 bad=0 issues=0（153 張），兩條都過陳不辦／糯婆／龐總 KPI、到甄好賣市集，0 腳本錯誤。
## 截圖
- 公告欄：docs/shots/p78/M_top_lv1/27/100.png、M_zoom_lv1/27/100.png（女主 F_ 同名）
- 竹篙鬼：docs/shots/p78/m_galah_1_feet.png、m_galah_2_tall_neck.png、m_galah_5_normal.png（另 hint_feet、join_feet、join_normal）
- 一條龍：docs/qa/p78/flow/
