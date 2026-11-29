# art61：化寶爐包裹畫面＋「鬼怪」導航圖示（老闆 11-29 09:22 要求）

全部用 Gemini（Chrome Browser 4）生成，綠幕 #00FF00 底，用 `key.py` 去背成透明 PNG（cut_*.png）。
原圖在 raw/，遊戲內預覽在 prev/，審查表項目 r9_*（https://claude.ai/artifact/TpS7pC9XHPvWWDXHkGSvmz）。
**未改遊戲代碼、未上線。** 等老闆揀完再接入。

## 一、現狀（代碼）
- 開包畫面：`godot/game/joss/joss_ui.gd` 內 class Unbox `_draw()`（約 249–316 行）。
  - 爐火：純 `draw_colored_polygon` 三層火舌＋`draw_rect` 磚條（`fy = c.y + 92`，磚條 156×16 邏輯 px，c = 畫面中心、y=min(250, H*0.3)）。
  - 物品：`JSU.draw_item(self, c, 118*sc, …, shape, art)`（391 行）：`art` 有 Spr 圖就畫圖，否則按 `shape` 用多邊形畫（"box" = 紅盒金絲帶）。
  - 「一疊冥幣」＝ `game/joss/joss.gd` 約 116 行早期包裹：`"shape": "box", "art": ""` → 所以出紅盒。
  - `data/nat/joss.json` 61 款包裹，54 款有 `joss_*` 圖；冇圖 7 款（shape：cat、house×3、doc×2、box）都會跌返多邊形。
- 底部導航：`ui/main.gd` `_nav_on()` 用 `KS.tex("nav_ghost")`／`nav_ghost_on`，檔案 `godot/assets/ui/kit/nav_ghost(.webp|_on.webp)`，69×66（其他四格同尺寸），TextureRect `custom_minimum_size = 40×36`、KEEP_ASPECT_CENTERED。

## 二、交付候選
| 審查表 | 檔案（透明 PNG） | 原尺寸 | 用途 |
|---|---|---|---|
| r9_nav_a | cut_nav_ghost_a.png ／ 選中 cut_nav_ghost_a_on.png | 899×893 ／ 662×655 | 鬼怪導航（左＋下伸手） |
| r9_nav_b | cut_nav_ghost_b.png（冇選中版） | 635×829 | 鬼怪導航（趴下沿，頭髮垂落會蓋字，要剪） |
| r9_nav_c ★ | cut_nav_ghost_c.png ／ 選中 cut_nav_ghost_c_on.png | 717×624 ／ 718×625 | 鬼怪導航（左上探頭） |
| r9_fire_a | cut_fire_a.png | 1295×581 | 爐火：磚爐口中火 |
| r9_fire_b | cut_fire_b.png | 514×686 | 爐火：銅金爐 |
| r9_fire_c ★ | cut_fire_c.png | 1296×753 | 爐火：磚爐口大火 |
| r9_money_a | cut_money_a.png | 1132×754 | 「一疊冥幣」：冥鈔綁紅繩 |
| r9_money_b ★ | cut_money_b.png | 789×688 | 「一疊冥幣」：金紙磚＋散紙 |
| r9_parcel_a | cut_parcel_a.png | 768×726 | 通用包裹：紅紙紮禮盒 |
| r9_parcel_b | cut_parcel_b.png | 648×659 | 通用包裹：米黃紙紮盒麻繩 |

框位置（導航，原圖 px，用嚟對齊其他四格嘅框大小）：見 frame_boxes.json
（a: 10,8–893,840；b: 5,8–605,622；c: 104,8–708,610）。

## 三、接入建議（程序組做）
1. **鬼怪導航**：揀定後
   - 選中版要再修：Gemini 畫嘅 _on 姿勢／髮色有走樣（a_on 姿勢變咗；c_on 頭髮變棕），揀定後美術組再出對齊版（或用普通版＋程序換底色）。c 平時版底係黑，要調返墨綠（同其他四格）。
   - 輸出：按框大小縮到「框 = 其他四格嘅框」，畫布向外擴（頭髮／手出框），存 `assets/ui/kit/nav_ghost.webp`、`nav_ghost_on.webp`。因為出框，畫布會大過 69×66：建議 `_build_nav()` 對 roster 格嘅 `ic.custom_minimum_size` 加大（例如 48×44）並 `clip_contents=false`，否則 KEEP_ASPECT 會將框縮細。避免頭髮蓋住「鬼怪」兩字（B 款要剪髮）。
2. **爐火**：新增 Spr `joss_fire`（去背 PNG→webp，寬約 600px 就夠），`Unbox._draw()` 用 `draw_texture_rect` 代替火舌多邊形＋磚條；底對齊原磚條底（fy+24），寬約 160–200 邏輯 px。保留青煙、紙片、暖光圈。動態：每幀以 `1 + 0.03*sin(t*9)` 做 y 向縮放（以底為錨）＋輕微亮度閃，或之後揀定再分層（磚底／火）做火苗跳動。
   - 注意：信紙卡和紅名牌會擋住爐火大半（見預覽），建議火圖整體上移，或名牌移到物品上方。
3. **一疊冥幣**：新增 Spr `joss_early`，`joss.gd` 116 行 `"art": ""` → `"art": "joss_early"`（shape 可留 box 作後備）。
4. **通用包裹**：新增 Spr `joss_box`，`draw_item()` 喺 `art == ""` 而 shape 冇專屬畫法／或直接 7 款冇圖嘅包裹都用 `joss_box`（或 `match` 前：`if art == "" and Spr.ok("joss_box"): art = "joss_box"`）。
5. 所有新圖要加入 `assets/spr_manifest.json` 並重新 import。
