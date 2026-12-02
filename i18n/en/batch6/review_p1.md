# 英文第六批（介面 ui）part 1 獨立審稿 — 2026-12-02

- 審稿範圍：`batch6/in_1.json` 1370 條，全部逐條睇；介面字有疑問嘅去 `/home/claude/wt/int/godot/` 對 refs 程式上下文（拼接、繪製寬度、`_fit` 檢查）。
- 依據：DECISIONS 34 條、en/glossary.md v6（A–J 節）、style.md v4（含 §9 自稱表）、batch1 names_item／names_ghost、第三至五批定譯。
- 備份：`ui_p1_before_review.json`。必改已寫入 `ui_p1.json`，並同步寫返工作檔 `work_p1/chunks/c*.py`（重跑 build.py 結果一致）；`notes_p1.md` 新定譯名表兩行跟住改。
- 亂葬崗碑文：本 part 冇亂葬崗／碑文條目，gycheck 唔適用。
- 結果：**必改 20 條、建議 9 條、要老闆拍板 0 項。**
- 整體質素：好。口吻（系統 dear~、輝哥 pal、小紙 Young Master、長輩 Young one、Copy that）、佔位符、拼接空格處理都穩；問題集中喺「同 batch1 既有譯名唔一致」同「幾個固定闊度介面字會爆格」。

## 一、必改（已改入 ui_p1.json）

| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 946、890、1318、1319、1334、1335 | ui.7d9858abd7、ui.ffa5c44cb8、ui.cd9d93d080、ui.79c528c75c、ui.faa5f53064、ui.867521334e | 子時／子時高峰 | Hour of the Rat（rush） | **Witching Hour**（rush） | batch1 names_item「子時」＝Witching Hour，part 6 時段都用 Witching Hour；同一遊戲詞唔可以兩套 |
| 150 | ui.e2c10605b1 | 卡到陰（街道角色圖示） | Cold Chill | **Possessed** | batch1「卡到陰・黑水纏身」＝Possessed · Black-Water Snare（同一個 ROLE.slow 嘅 n 欄），圖示字要同技能名對得上 |
| 152 | ui.a2ddb87a8c | 鬼拉腳（圖示） | Ankle Grab | **Ankle-Grab** | batch1「鬼拉腳・觸發」＝Ankle-Grab · Trigger，跟返連字號 |
| 214 | ui.2642a5f1cb | 他在村外工作中（站崗／樓裡有鬼等）… | (Living-World Patrol, Haunted Floors, etc.) | (**Living-World Sentry, Haunted Building**, etc.) | D34：陽間站崗＝Living-World Sentry（避開 Night Patrol）、樓裡有鬼＝Haunted Building |
| 666 | ui.3bd8b8bafb | 名品：回陽間嚇人，陽間人燒下來才有 | Famous: scare people back in the living world and they'll burn it down to you | Famous: go **Back to the Living World** and scare people, and they'll burn it down to you | 「回陽間」係玩法名，D34＝Back to the Living World；舊譯玩家搵唔到係邊個玩法 |
| 689 | ui.59ee03d176 | …名品靠回陽間燒下來… | Famous gear comes from the living world | Famous gear gets burned down to you via **Back to the Living World** | 同上；舊譯漏咗玩法指向 |
| 769 | ui.9cae636315 | 胖（vfx_cat ace_pang 嘅 who 欄） | Fatty | **Boss Pong** | 查 data/nat/bm_recruit.json：bm_pang＝龐總（甩鍋大師係佢嘅王牌技）。「胖」係中文底本寫錯／簡寫，譯成 Fatty 係錯人兼帶身材嘲笑 |
| 128 | ui.75bfe561d3 | 全城注目：熱度加兩成 | All eyes on the city | The whole city's watching | 原意係全城盯住你，舊譯變咗「大家睇住個城市」 |
| 422 | ui.ea6ce512f3 | 刷紅油（討債鬼待機動作） | Paint the Red Letter | Slap On Red Paint | 刷紅油＝追數淋紅油；舊譯似《紅字》、失意思。batch1 同梗「紅油潑門」＝Red Paint Splash |
| 1315 | ui.859323b866 | 陽間潮流榜 ▾ | Living-World Trends ▾ | Trends Up There ▾ | mk_fun_ui.gd:134 掣闊 142、_fit 上限 134px；舊譯 14px 粗體量得 155px 爆格，新譯 130px（陽間＝up there 見 glossary A） |
| 1316 | ui.62400558cd | 連單 %d 連 | Order Streak x%d | Streak x%d | mk_fun_ui.gd:141 框闊 92（_fit 86）、15px；舊譯 115px 爆格，新譯 69px |
| 1357 | ui.d66a545e94 | 收銀 %d 人（＋「・忙」） | Cashiers: %d | Tills %d | mk_fun_ui.gd:91 牌闊 84／忙時 112、14px；舊譯加 " · Busy" 量得 128px 爆格，新譯 95px |
| 1360 | ui.bb5d0ee462 | 加班（市集加班牌） | Overtime | OT | mk_fun_ui.gd:98 牌闊 58、15px；Overtime 69px 爆格。OT 英美職場通用；toast「加班！」仍用 Overtime! |
| 1226 | ui.5ef346be0b | 身上嘅嘢未存，返鋪頭先算數（HUD） | What you're carrying isn't saved yet. It only counts once you're back at the shop | Not saved yet. Get back to the shop to bank it | lb_run.gd:1079 頂欄單行 draw_string 冇換行，舊譯 11px 量得 ~430px，手機直向會出畫面 |
| 1227 | ui.a18101a91d | 身上的東西未存，回店裡才算數 | Your haul isn't saved. Get back to the shop to bank it | Unsaved haul: get back to the shop to bank it | 同上，縮短至 ~240px |

（共 20 條：子時 6＋其餘 14。）

核對（改完重跑 `check_p1.py`）：條數 1370＝1370、key 次序一致、0 漏 0 空、%s/%d 次序一致、{x}／[標籤]／\n／<b> 一致、CJK 殘留 0（照留中文 35 條除外）、勿用詞 0。前後 diff 只得上表 20 條。

## 二、建議（未改）

1. #1064 ui.f25d2eb110：同一句「the haunted house's level—upgrade the Haunted House first」大細楷唔一致。呢句係介面提示指建築，建議兩處都用 Haunted House。
2. #41 ui.dadc6ac4db「Loves pulling faces itself」→ 建議 "They love pulling faces themselves"（使鬼類泛指，用 they 順啲）。
3. #363 ui.7dd060f33c「Fork Back-Scratch」→ 描述講明係鋼叉，建議 "Trident Back-Scratch"。
4. #1312／#1313 汗／老（mk_fun_ui.gd:104–105）：原本係單字圖示，貼住過勞條左右兩邊 14px 置中畫；"Sweat" 42px 會壓住條尾。建議程序組英文改用圖示（例水滴、★）或者譯文改 "!!"／"V"，由程序組量位決定。
5. #1324／#1325「加班！／收工歇會」前面拼 `_sn(sid)`，而 `_sn()`（mk_fun_ui.gd:303–306）寫死全形「：」→ 英文會出 "Bun Stall：Overtime!"。**交程序組**：英文用 ": "。（同一問題影響 266–276 行所有 toast。）
6. #102／#106「{v} x 10K views／people talking」：譯者已列，同意交程序組按語言換算完整數字（views 變量千／萬共用一個值，翻譯冇辦法單邊解決）。
7. #1109／#1110 零／兩＝Zero／Two：kpi_ui.gd cn_num() 填入句中 {rebuilt}，英文會句中大寫；同意譯者建議程序組英文直接用阿拉伯數字。
8. #468 Mae Nak 待機「伸手摘芒果」＝Reach for a Mango：跟現行檔（D26）冇錯；但 Mae Nak 傳說係青檸（D5/D18），建議中文組順手確認底本係咪應改「摘青檸」，改咗英文跟 Reach for a Lime。
9. #69「你不在的時候」While You Were Away：outpost.json 標題，.gd 未見繪製位置，請程序組量寬度；放唔落可用 "While Away"。

## 三、要老闆拍板

0 項（全部按 DECISIONS 34 條同 glossary 處理）。

## 四、補充交程序組（同意譯者 notes 第一、二、五節，另加）

- vfx_cat.gd:46 `"who": "胖"` 應係龐總（bm_pang），請中文組確認底本係咪寫錯字。
- mk_fun_ui.gd:306 `_sn()` 全形冒號（見建議 5）。
