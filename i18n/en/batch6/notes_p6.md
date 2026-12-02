# 英文第六批（介面 ui）part 6 譯者筆記 — 2026-12-02

範圍：`batch6/in_6.json` 1359 條（約 1.4 萬字），來源檔：native/street.gd（街道嚇人塔防）、station_foes.gd（陽間站崗強敵）、tower.gd／tower_lift.gd／tower_unit.gd（樓裡有鬼）、world.gd、ui/main.gd、menus.gd、settings_panel.gd、patrol_menu.gd、bt_select.gd、sc_select.gd、launch.gd、name_card.gd、whatsapp.gd、wm_run.gd 等。
輸出：`en/batch6/ui_p6.json`（1359 條）；工作檔 `en/batch6/work_p6/`（tr/c*.py 按序號分段譯文、build.py 合併、dump.py／g.py 查上下文同舊譯）；核對腳本 `en/batch6/check_p6.py`。
冇用 Fable，冇 git commit，冇郁其他 part。

## 核對結果（check_p6.py）
- 條數 1359＝1359，0 漏、0 空。
- 佔位符（%s／%d／%.1f／%%、{x}、[b]／[color]／[font_size]／[bgcolor]、<b>、\n、字面 \\n）逐條一致，次序不變。
- CJK 殘留 0（只有 internal_cmp 8 條同 {主角} 系列 3 個代碼佔位符照留中文）。
- 非 ASCII：只用 — · ~ 【】，以及原文本身已有嘅符號（× − ✓ → ▸ ◀ ⚠ ◎ ▼ ✦ ★ ☆ ▮ 🔒 等）。「–」（3–5 分鐘）改成 ASCII「3-5」。
- 82 條提示：全部係「英文比中文長」同「數字＋s」碎片冇前導空格（例 ' 秒）'→'s)'，拼出嚟係 30s，屬刻意），已逐條睇過。

## 新定譯名（建議補 glossary，未見 glossary 有）
| 中文 | 英文 | 備註 |
|---|---|---|
| 設備／裝置（街道塔防放嘅嚇人裝置） | **prop(s)** | 設備被封＝Prop sealed!；2格裝置＝2-tile props |
| 名氣／傳說名氣 | Fame／**Legend Fame** | 同 glossary「傳說熱度 Legend Buzz」係兩樣嘢（KPI 說明句照用 Legend Buzz） |
| 惡名 | Infamy | 惡名（嚇走人數）＝Infamy (people scared off) |
| 膽量（路人）／膽量補正 | **Nerve**／Nerve modifier | 路人膽量＝Passerby Nerve；羅盤保安膽量＝nerve |
| 佔領度 | Turf Control | |
| 主題建設度 | Theme build-out | |
| 村莊發展（收入） | Village growth（growth income） | |
| 嚇人力 | Scare Power | |
| 驚嚇值／驚嚇頻率／回靈（速度） | Scare／Scare rate／Recharge (speed) | 回靈＝冷卻回復 |
| 鬼力 | **Ghost Power**；窄位（tower 頭像 pill 60px、juice 數字）用 **GP** | 建議鬼力＝Suggested Ghost Power／Suggested GP |
| 勵鬼加持／加持 | Ghost Boost／boost | 叫 X 加持＝Have X boost |
| 驚嚇盒 | Scare Box | |
| 牆崗／路崗；牆位／路位 | Wall post／Path post；Wall Slot／Path Slot | |
| 鐵閘 | shutter（roller shutter） | 屏＝Block（第 N 屏） |
| 生人 | the living | 生人將至＝The living approach |
| 踩場／踢館 | crash the place／crash your turf | |
| 靈異直播主 | Paranormal Streamer | 家人們＝Fam |
| 鹽米 | Salt（灑鹽米） | 塔防圖格只有 52px |
| 撤符（道士撤退標籤） | Retreating | |
| 怕意 | Dread（跟 J1） | |
| 收穫（嚇樓） | loot | 收穫格＝Loot slots |
| 收服（tower 被捉）／收服（野鬼） | subdued／recruit | tower 入面係鬼被道士收；圖鑑野鬼係我方招收 |
| 替身紙人／替身遁走 | paper stand-in(s)／Stand-In Escape | |
| 陰門 | Yin Gate（跟 J1） | 陰門死守＝Hold the Yin Gate |
| 全樓警覺／屋企人警覺 | Building alert／Household alert | |
| 天師／道士／羅盤保安／鏡子道士／紙人替身陣 | Taoist master／priest／Compass Guard／Mirror Priest／Paper Stand-In Array | |
| 鎮宅 | house guardian（跟 J1） | 神明鎮宅＝A deity guards this home |
| 機房 | machine room（D7） | |
| 作怪點 | haunt spot | 作怪：＝Haunt: |
| 時段 子時／丑時／寅時 | Witching Hour／1-3 AM／3-5 AM（跟已有 PH 譯法） | |
| 雜鬼（名額） | common ghost (slots) | |
| 執念（巡陰資源） | Obsession | |
| 編制 | headcount | |
| 帶隊主管 | Lead Supervisor(s) | |
| 地頭（巡陰統計） | Turfs | |
| 綠箱／藍箱／紫箱 | Green／Blue／Purple Chest | |
| 民宅 | Cottage（跟 batch1） | |
| 移動村／營地 | Moving Village／Camp | |
| 隨村台 | Traveling Bench（跟 G1） | |
| 軍師 | Strategist | |
| 力／智／武（狀態列） | Str／Int／Mgt | 全名 Strength／Intelligence／Might |
| 職級／年度考核／淡化危機／存在感不足 | Rank／Annual Review／Fading Crisis／Presence Shortfall | 跟 I3 |
| 魂飛魄散名單 | Scattered Souls | 倒數＝Soul scatters in %d days |
| 開麥之夜・陰間脫口秀 | Open Mic Night · Underworld Stand-Up（D1） | 冥街夜市・棟篤笑＝Ghost Street Night Market · Stand-Up |
| 陰間運動會 | Underworld Sports Day | |
| 樓裡有鬼（玩法名，正名喺其他 part） | 句內暫寫 Ghost in the Building | 請統籌對齊 world.gd 地點名 |
| 打工仔／四眼妹（頭像） | Wage Slave／Four-Eyes | 打工仔（男）・過勞死＝Wage Slave (M) · Worked to Death；四眼妹（女）・讀書讀死＝Four-Eyes (F) · Studied to Death |
| 阿慧／陳嘉慧 | Ah Wai／Chan Ka Wai | 陳大福＝Chan Tai Fook |
| 陰聞／夜遊誌（社交平台戲仿） | SpookFeed／Night Walk Diary | |
| ApaKhabar 介面 | 跟 WhatsApp 英文介面句式（Last seen today at 01:58、typing...、end-to-end encrypted） | 陰陽兩界加密＝Yin-Yang encrypted |
| 流暢模式／爽感特效／安全畫面模式 | Smooth Mode／Juicy Effects／Safe Display Mode | |

## internal_cmp（照留中文，共 8 條）
閃退（main.gd:111）、閃退兩次（main.gd:113）、閒著（main.gd:1140）、等級（main.gd:1141）、陰間日常（menus.gd:440）、怕（sc_select.gd:69）、輝哥（story.gd:163）、我（whatsapp.gd:478）。
**注意**：其中 閒著、等級、陰間日常、怕 係會顯示畀玩家睇嘅（名單狀態、屬性名、標題、「X 怕 Y」）。程序組顯示層要映射：閒著＝Idle、等級＝Level、陰間日常＝Underworld Daily Life、怕＝fears；輝哥顯示名＝Brother Fai、我＝(me)。

## 代碼佔位符照留
`{主角`、`{主角全名}`、`{主角}`（ui_kit.gd:45/47）係替換用標記，原樣保留。

## concat_fragment（334 條）— 已逐條睇 refs 拼句；以下拼唔通或者要程序組幫手，建議改整句模板
| 位置 | 問題 | 建議模板 |
|---|---|---|
| street.gd:2339 `"第"+n+"屏・"+名` | 「第」喺 part 4（同 patrol.gd:318 共用），屏 現譯 " Block"，拼出可能變「No. 2 Block · 名」 | `Block {n} · {name}` |
| tower.gd:132／177 共用 key「第 」 | 同一 key 用喺故事碎片提示（第 N 段）同等級（第 N 級），英文只可以揀一個：現譯 " #"、段＝" Fragment"、級＝": recommended…"，拼出「 #1 Fragment: ???」「Tonight: Flats #2: recommended Ghost Power 40…」 | 拆兩個 key：`Fragment {n}`；`Tonight: {bldg}, Tier {n}: recommended Ghost Power {need}. The three of us total {team}{tail}` |
| street.gd:3702 `v/10000 + "萬"` | 英文冇「萬」單位，現譯 "×10K"（1.5×10K） | 英文版改 `v/1000` + "K"（15.0K） |
| tower.gd:427 `"搵返"+樓層+"伯伯/婆婆"+"嘅"+物件` | 「婆婆」字面喺代碼冇抽出；伯伯現譯 " Old Uncle"（前置空格），拼出「Find 3rd Floor Old Uncle's dentures」 | `Find the {floor} {Old Uncle/Granny}'s {thing}`，婆婆＝Granny |
| tower_unit.gd:234 `"入咗"+樓層+住戶名+"：…"` | 樓層同住戶名中間冇分隔，會黐埋（3rd FloorMahjong Parlor） | `Entered {floor} · {household}: …` |
| tower.gd:2573 `名+"嘅故事（"+n/m+"）"` | 尾「）」係代碼字面全形括號，冇抽出 | `{bldg} Story ({n}/{m})` |
| tower_unit.gd:1092 `"（"+原因+"："+n+" 秒）"` | 「（」「：」代碼字面全形 | `({reason}: {n}s)` |
| tower.gd:2523 等 HUD | 「　」全形空格喺碎片入面已換兩個半形空格；但「匙 紅」「 黃」拼成「Keys: Red 1 Yellow 0」可接受 | — |
| street.gd:1502 | 「鬼打牆重新圍起！」同時做獨立句同拼接頭，英文加咗尾空格（"…closes again! "）先可以接數字；獨立顯示時尾空格無害 | `The Ghost Wall closes again! {n} people circled back` |
| tower.gd:2588 `"返到陰間嘅鬼："+n+" 隻"` | 「 隻」譯 "/3"（三隻鬼出動，拼出 2/3）；如出動數會變就要模板 | `Ghosts back in the Underworld: {n}/{total}` |
| tower_lift.gd:206 `lab(dest)+"樓，唔該"` | 譯 ", please"（拼出「3, please」，升降機講法自然）；lab 如係「地」要出 G | — |
| tower_lift.gd:188 `"叮——（"+lab+" 樓𨋢門自己開咗）"` | 拼出「Ding— (floor 3 lift door opened by itself)」 | — |
| main.gd:808 `_unify_qtext` | trim_prefix「營地：」同 replace「營地或者生產台」係對任務文字做字串替換；英文任務句冇呢啲字眼就唔會生效。現譯 "Camp: "／"the camp or a production bench"／"the village or the Overworked Ghost Market"，**要同第二批英文任務句對返**，或者程序組改做按語言處理 | — |
| story_vox.gd:27 `t.find("嘻"／"哈哈"／"呵呵")` | 用嚟偵測對白笑聲揀配音；英文譯 "hee"／"haha"／"heh"，但 find 分大小寫，"Hee hee"、"Haha!" 會漏 | 英文版改用 findn（不分大小寫） |
| whatsapp.gd:391–393 三個 label 砌一句 | 「你的個人訊息已受」＋「端對端加密」＋「保護」→ "Your personal messages are"＋"end-to-end encrypted"＋"for your privacy" | 最好合成一句 |
| sc_select.gd:69 `"[b]%s[/b] %s %s" % [名, L("怕"), …]` | 「怕」被標 internal_cmp 留中文，但會顯示 | 顯示層用 "fears" |
| street.gd:3765／3770 `"叫"+" "+名+" "+"加持"` | 拼出「Have Paige boost★」可接受 | — |
| street.gd:3429 `n+" 人・"+ct+" 秒自動入"` | 拼出「5 people · 12s to auto-entry」 | — |

## 介面長度要量（程序組）
- main.gd:503「設置」按鈕只有 39px 闊，"Settings" 放唔落；建議英文版用齒輪圖示或者 "⚙"。
- main.gd:500「全部\n資源」：要保留 \n，譯 "All\nItems"（glossary B 暫定短版 All；教學句同 onboard/need.gd 要用同一字串）。
- main.gd:477「村長」58px → "Chief"；tower.gd:2254「見習」pill 48px → "Trainee"；tower.gd:2255「鬼力 」pill 60px → "GP "；tower.gd:2538「點我放大招」60px → "Tap for Ult"；tower.gd:2527「離開」62px → "Leave"；tower.gd:2604「◀ 返地圖」104px → "◀ Map"。
- station_foes.gd:408 鹽米框 52px → "Salt −40% 6"。
- world.gd ICON 單字（巡界市嚇崗墳）改用短字 Patrol／Border／Market／Scare／Post／Graves，地圖圖示位要量。

## 換梗／難處理
1. 「喂他奈」（維他奶諧音）：英文冇對應品牌梗，譯普通 "a soy milk"；「菠蘿油」＝pineapple bun，「雲吞麵」＝wonton noodles。
2. 「陰聞」（新聞諧音）＝SpookFeed；「夜遊誌」＝Night Walk Diary。
3. 投胎辦事處「好多／很多」粵普兩版：粵版譯 "loooong"，普版 "very long"，保留兩版差異。
4. 「漏人太多，路人膽量降級」：降級＝路人變膽小（難度降），譯 "Passerby nerve dropped a level"（已對過 street.gd:720/725 邏輯）。
5. 女主相容：nv_village.gd:219「阿福跟隊出征，返嚟先做得」避開 he，譯 "Ah Fook's away with the troops. Try again once the troops are back"；「村長本人」譯 "Village Chief (you)"。

## 要拍板／交統籌
- 「樓裡有鬼」「陰陽交界」玩法正名喺其他 part（world.gd name 欄），我 part 句內暫用 Ghost in the Building；陽間站崗跟舊譯 Living-World Patrol（同夜班巡陰 Night Patrol 有少少撞，建議統籌睇下要唔要改 Living-World Sentry）。
- 「名氣／傳說名氣」(Legend Fame) 同「傳說熱度」(Legend Buzz) 係咪同一數值？如係，統一用 Legend Buzz。
- 其餘冇需要老闆拍板。
