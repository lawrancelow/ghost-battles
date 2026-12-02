# 英文第六批（介面 ui）part 5 譯者筆記 — 2026-12-02

- 輸入：`batch6/in_5.json` 706 條（rivals.gd 295、scare.gd 112、station.gd 111、sports.gd 103、station_foes.gd 43、scare_squad.gd 36、standup.gd 20、scare_ops.gd 16、rooms.gd 13、其他 7）。concat_fragment 170 條、placeholder 75 條。
- 輸出：`en/batch6/ui_p5.json`（706 條，key 同次序跟輸入）。工作檔：`en/batch6/work_p5/`（tr_a–e.py 按輸入序號、build.py、view.txt、fuzzy.txt＝同前批相似句對照）。
- 核對：`en/batch6/check_p5.py`：條數 706＝706、0 空、%s/%d/%% 逐條同序、{x} 一致、換行一致、HTML 標籤逐個一致（只 title 屬性內文譯咗）、CJK 殘留 0、非 ASCII 只有 — · ~ 【】，勿用詞 0。**errors 0**；warnings 50 全部係英文碎片首尾空格同中文唔同（英文需要），已逐條睇過。
- 冇 internal_cmp／dict_key 條目。冇用 Fable、冇 git commit。

## 一、新定介面詞（建議補 glossary「K. 第六批」）
| 中文 | 英文 | 備註 |
|---|---|---|
| 察 KPI（劇情 tag） | KPI Check | |
| 龐總 KPI／謠言／懲罰（頂欄 chip） | Boss Pong KPI／Rumor／Penalty | |
| 警告信／記大過 | warning letter／major demerit | |
| 病假單／病假紙 | doctor's note | 美式 |
| 地府集團優化小組 | Underworld Group Optimization Task Force | 群組名 |
| 回陽間（嚇人玩法） | Back to the Living World；按鈕 Go: Back to the Living World；標題 回陽間・夜班＝Living World · Night Shift | |
| 收工（按鈕／結算） | Clock Out／Clocked Out Early／Dawn. Clock out. | |
| 陰氣（嚇人頂欄能量條） | **Yin**（Not enough Yin） | glossary J1 陰氣＝yin energy，UI 條用短版 |
| 驚嚇（頂欄）／驚嚇值 | Scare／Scare Score | |
| 恐懼 +N（嚇人浮字） | **Fright +N** | 刻意避開嚇氣 Fear、怕意 Dread |
| 穿崩／穿崩度 | **Busted**／**Exposure** | 跟前批「穿幫 ×{n}＝Busted x{n}」 |
| 陰德 | **Karma** | 「陰德（系統沒有算這一欄）」＝Karma (the System doesn't count this column) |
| 鬼力 | Ghost Power | 前批台詞 ghost power |
| 嚇功 Lv | Scare Lv | 跟 batch2「練嚇功＝Train Scare」 |
| 威力（站崗派鬼表） | Impact | 避開 Power（戰力）、Might（武） |
| 背後呼氣／偷看手機／傳訊息 | Breathe on Neck／Peek at Phone／Send Text | 按鈕 |
| 做法中／作法完成 | Exorcising／Exorcism complete | 道士收鬼 |
| 林師傅（道士） | Master Lam | 粵拼 |
| 被請去喝茶 | got invited for "tea" | 保留委婉語 |
| 連擊／冷卻／大招 | Combo／Cooldown／Ultimate | 跟 J1 ultimate |
| 站崗（陽間地盤） | **Patrol**（跟 batch1「陽間站崗＝Living-World Patrol」）；標題 陽間地盤・站崗＝Living-World Turf · Patrol；崗位＝post；空崗＝Empty Post | |
| 見慣度 | **Jadedness** | 路人見慣鬼嘅程度，最高 10 |
| 嚇破膽 | Terrified（比率 terrified rate） | |
| 氣勢 | Morale | |
| 地盤狀態 剛開始／佔領／爭奪中／失守 | Just Started／Held／Contested／Lost | |
| 怪談等級 傳聞／都市傳說／經典 | Rumor／Urban Legend／Classic；「X的怪談」＝X's Legend；怪談成形＝A Legend Takes Shape | 經典 LEG_T[3] 喺本 part |
| 夜冷村（窄位短版） | Bargain Bin（全名 Bargain Bin Village） | 進度條 span、地圖浮字用短版 |
| 茅山道士／現代捉鬼師 | Maoshan Taoist／Modern Ghost Hunter | 唔用 Ghostbuster（商標） |
| 貧道 | this humble Taoist | |
| 合約 KPI | Contract KPI | |
| 陰間運動會 | Underworld Sports Day（按鈕 Back to Sports Day） | |
| 四項比賽 | Jiangshi Long Jump／Tongue vs. Neck Tug-of-War／Ceiling Hang Endurance／Kappa Swim | |
| 頭頂碟水／體能 | Head-Dish Water／Stamina | |
| 跳／起跳！／拉！／左划／右划 | Hop／Jump!／Pull!／Left Stroke／Right Stroke | 規則句引用同一字 |
| 陰間日常 | Underworld Daily | 小劇場重溫 |
| 棟篤笑・今晚開咪 | Stand-Up · Open Mic Tonight | D1 |
| 冥街夜市・棟篤笑 | Ghost Street Night Market · Stand-Up | D13 |
| 辦公室房名 | Boss Chan's Office／Lift Lobby／Engineering Area／Restroom／Design Testing Area／Server Room／Break Room | lift 跟 D7 |
| 吹水台・靈異版 | Chit-Chat Board · Paranormal | |
| 清潔安娣／阿姨 | the cleaning auntie | |
| 壽包（選項價錢括號） | Buns %s | 窄位短版；如 RES_NAMES 已定 Longevity Buns 可改 |
| 紙人（RNAME） | Paper Doll | 跟 batch1 紙人偶 |

## 二、拼接碎片：拼出嚟仍唔通順，建議改整句模板（交程序組）
| .gd 行 | 現況（英文拼出效果） | 建議模板 |
|---|---|---|
| rivals.gd:256 | "KPI：%s 分鐘內%s %s%s" → "KPI: within 5 min, {what} 10{unit}"，unit（棵／次／個／關）要帶前置空格同複數 | `Lf("KPI：{m} 分鐘內{what} {n}{unit}。進度見左下角。")`，英文 unit 表給 " trees"／" times"／" buns"／" stages" 並按 n 處理單複數 |
| rivals.gd:277、525 | {w} {n}{u}、%s %s/%s 同上 unit 問題 | 同上 |
| rivals.gd:308 | amt_txt＝資源名＋" "＋數 → "Hell Money 25"（英文習慣 "25 Hell Money"） | 改 `Lf("{n} {res}")` |
| station.gd:365 ＋ 561 | 「把」「從」「趕走了！」三碎片，其中「趕走了！」同時做地圖浮字。現譯 Rival／ at ／ Driven off! → "Rival Hungry Ghost at Mall·Gate Driven off!"（浮字會帶一個前置空格） | 365 改 `Lf("把{e}從{p}趕走了！")`（英 "Drove {e} off {p}!"），561 浮字另開 key |
| station.gd:221／241 | RNAME 前英文要冠詞（a／an Imp／an Ox-Head），現譯唔加冠詞 | `Lf("夜冷村派了{e}到<b>{p}</b>")` 等整句 |
| station.gd:57、274 | 「」：／」。收尾碎片唔喺本 part；英文已用 " 開頭，請確認收尾 key 譯成 "." 同 ": " | 整句 `Lf(...)` |
| station.gd:382、402、480；standup.gd:154、197；sports.gd:95 | 數量＋名詞（passersby／maps／sets／wins）冇單複數：1 maps、1 sets | 改用帶 {n} 嘅模板，英文按 n 揀單複數 |
| station.gd:402 | 「N 小時」「M 分鐘」拼接，英文 " hr " 有尾空格（整點時變 "(2 hr )"） | `Lf("你不在的 {t} 裡")`，{t} 由程式格式化 |
| station.gd:466 | name＋出手（type）＋，對方＋tag＋：−dmg＋，趕走了！ → "Ah Keung strikes (Sound); rival Stole 5 Hell Money: -30, driven off!"，「對方」語意要程序組確認 | 整句模板 |
| station.gd:695 | 「　怕」＋"、".join(…)、「　要」N「連嚇」 | join 用 ", "；整句 `Lf("怕{w}　要{n}連嚇")` |
| scare.gd:633、985；scare_ops.gd:120；scare_squad.gd:457、478 | "、".join(names) 中文頓號 | 英文版 join 用 ", " |
| scare.gd:765、775 | 「呢度」＋「冇人」、房名＋「入面」／「全場」＋「一齊經歷…」 → "Pantry: no one here"、"Pantry (everyone inside) went through it together…"，通但生硬 | `Lf("{room}冇人")`、`Lf("{room}一齊經歷…")` |
| scare.gd:782 | name＋離＋prop＋太遠 → "Ah Keung to Lights: too far" | `Lf("{n}離{p}太遠")`（英 "{n} is too far from {p}"） |
| scare.gd:884 | 「發現：」＋名＋「怕」＋詞＋「！」，「怕」唔喺本 part | `Lf("發現：{n}怕{w}！")`（英 "Found: {n} fears {w}!"） |
| scare.gd:1534 | 「冇人信×」＋n（code 寫粵語，key 係中文「沒人信×」，請確認查表對到） | — |
| standup.gd:234 | 「對白：中文／粵語」切換：英文版應該切去英文對白，呢個掣喺英文版係咪顯示要程序組定 | — |

## 三、符號處理（字型只有 ASCII＋— · ~ 【】）
✕→X（關閉掣）、⏱ 刪走改 "%d:%02d left"、⚑→!、跳過 ▸▸→Skip >>、≥→>=、×→x、−→-、→→->、《》→引號、全形空格→兩個空格或 " · "（HTML 內做分隔）、・→·。★☆ 係參數唔喺譯文。

## 四、換梗／難處理
1. sports.gd:590 Bryan「倒掛？我在公司掛名都掛了三年。」（掛名＝掛個名唔做嘢）→ "Hanging? I've been hanging around the office doing nothing for three years."（hang 雙關）。
2. sports.gd:591 Bryan「我頭上沒東西」→ "there's nothing on top of my head. Wait, that came out wrong..."（保留 nothing in my head 自爆）。
3. rivals.gd:233–237 KPI 對白、ABSURD「滿意度」：意譯保留龐總官腔（"It's nothing personal. It's your numbers."）。
4. 系統句（scare.gd:2053）：親＝dear，每句一個，句尾 ~。
5. rivals.gd「收到」全部 Copy that（D22）；「已讀不回」＝Read, no reply（G3）。

## 五、要留意（唔使老闆拍板）
- 女主模式：#23「works overtime with him」、#55「his phone」、#271 等阿福用 he；#97／#262／#76 鬼叫阿福「少爺」＝Young Master → 女主版要換 Miss（D30）。前批 fem 版已有對應句。
- 粵／普兩版同義句（如 孽障乖乖返去／回去、殭屍跳過頭兩版、碟水兩版）英文基本同譯，部分微調字眼避免完全重複。
- 要老闆拍板：0 項。
