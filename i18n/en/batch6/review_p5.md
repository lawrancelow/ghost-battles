# 英文第六批（介面 ui）part 5 獨立審稿 — 2026-12-02

- 輸入 `batch6/in_5.json` 706 條，逐條睇晒（rivals 292、scare 107、station 103、sports 85、scare_squad 36、station_foes 31、standup 17、scare_ops 16、rooms 13、skits 5、scene 1）；拼接碎片、HTML 模板都去 /home/claude/wt/int/godot/native/*.gd 對過行號上下文。
- 對照：DECISIONS 1–34、en/glossary.md、style.md §9、batch1 names_item、batch2–5 已審譯文、batch6 其他 part 同句譯法（翻譯記憶比對）。
- 本 part 冇亂葬崗碑文（refs 冇 graves 相關檔），唔使跑 gycheck。
- 備份：`ui_p5_before_review.json`；工作檔舊版 `work_p5/_before_review/`。必改已同步寫入 `work_p5/tr_*.py`，重跑 build.py 結果同 ui_p5.json 一致。
- 改後核對（check_p5.py）：706＝706、0 漏 0 空、%s/%d/{x}/換行/HTML 標籤逐條一致、CJK 殘留 0、非 ASCII 只有 — · ~ 【】；**errors 0**，warnings 49（全部係英文碎片首尾空格同中文唔同，屬必要）。
- 總結：**必改 18 條、建議 9 條、要老闆拍板 0 項。**

## 一、必改（已改入 ui_p5.json＋工作檔）

| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 585 | ui（station.gd:229） | `<b>Bryan 親自站崗</b>：` | Bryan's on patrol himself | `<b>Bryan's on sentry duty himself</b>: ` | D34：陽間站崗改 Living-World Sentry，站崗＝sentry |
| 629 | station.gd:405 | …站崗的鬼不能同時在村裡幹活。站崗累積的業績… | Ghosts on patrol… Patrol earnings… | Ghosts on sentry duty… Sentry earnings… | D34 |
| 642 | station.gd:432 | 陽間地盤・站崗 | Living-World Turf · Patrol | Living-World Turf · Sentry | D34 |
| 646 | station.gd:480 | `<b>陽間地盤・站崗</b><small>佔領 ` | …Patrol… | …Living-World Turf · Sentry… | D34（同 642 一致） |
| 335 | scare.gd:1897 | 回陽間・夜班（sheet 標題） | Living World · Night Shift | Back to the Living World · Night Shift | D34：回陽間＝Back to the Living World（只有按鈕先可縮） |
| 333 | scare.gd:1880 | 出發，回陽間（wide 按鈕） | Go: Back to the Living World | Head Back to the Living World | 「Go:」似標籤唔似按鈕動作；寬按鈕夠位，保留 D34 全名 |
| 451 | scare_squad.gd:478 | 同上按鈕 | 同上 | 同上 | 同 333 一致 |
| 95 | rivals.gd:339 | 請全村吃宵夜澄清（壽包 %s） | …(Buns %s) | …(Longevity Buns %s) | 跟 batch1 壽包＝Longevity Buns，同 batch6 其他 part（派宵夜（壽包 %s）＝Longevity Buns %s）一致；譯者筆記都話已定就改 |
| 250 | rivals.gd:446 | （壽包 %s） | ` (Buns %s)` | ` (Longevity Buns %s)` | 同上 |
| 153 | rivals.gd:403 | 沒有醫生肯替鬼開病假單。 | …a sick note… | No doctor will write a note for a ghost. | 同段其他句都係 doctor's note；sick note 偏英式（D7 美式） |
| 32 | rivals.gd:256 | KPI：%s 分鐘內%s %s%s。進度見左下角。 | KPI: within %s min, %s %s%s. | KPI: %s min. %s: %s%s. Progress is shown bottom left. | %s 第 2 個係任務名（其他 part 譯 "Chop pagoda trees by hand"，大階開頭），舊譯拼出 "within 5 min, Chop pagoda trees by hand 3 trees" 句中大階兼唔通；新譯拼出 "KPI: 5 min. Chop pagoda trees by hand: 3 trees."，%s 次序不變 |
| 60 | rivals.gd:277 | 來收數。KPI：{w} {n}{u}。你做到 {v}{u}。 | KPI: {w} {n}{u}. | Collection time. KPI: {w}—{n}{u}. You did {v}{u}. | 同上，{w} 同數字黐埋唔通（"…by hand 3 trees"） |
| 383 | scare.gd:782 | 離 | ` to ` | ` is too far from ` | 拼接：名＋離＋道具＋太遠；舊譯拼出 "Ah Keung to Lights: too far" 生硬；新譯 "Ah Keung is too far from Lights." 碎片次序唔使改程式 |
| 384 | scare.gd:782 | 太遠 | `: too far` | `.` | 同上（兩條 refs 只得 782 一處，改咗唔影響其他地方） |
| 440 | scare_squad.gd:409 | {who}說在{room}看到東西，沒人相信他（笑） | {who} says they saw… | Apparently {who} saw something in {room}. Nobody believes them (lol) | {who} 預設值係「一個 OT 員工」＝"an OT worker"，放句首會變細楷開頭；改句式令 {who} 唔喺句首 |
| 482 | sports.gd:290 | 被轆轤首拉過去了 | Pulled over by the Rokurokubi | Yanked across by the Rokurokubi | "pulled over" 美式會讀成「被截停（交通）」，錯意 |
| 602 | station.gd:380/402 | ` 小時` | ` hr ` | ` hr` | 402 拼「N 小時」＋「M 分鐘」，分鐘碎片已有前置空格；舊尾空格令整點時出 "(2 hr )" |
| 658 | station.gd:603 | 夜冷村　（實況浮字前綴） | Bargain Bin Village | `Bargain Bin · ` | 實況浮字窄位，同 681「夜冷村・」＝Bargain Bin · 一致（譯者自己定窄位用短版） |

## 二、建議（未改）

1. **#596–598 station.gd:365／561「把…從…趕走了！」**：現拼 "Rival Imp at Mall · Gate Driven off!"（句中大階），而「趕走了！」同時做地圖浮字，碎片無法兩邊都通。照譯者建議交程序組：365 改 `Lf("把{e}從{p}趕走了！")`（英 "Drove {e} off {p}!"），561 浮字另開 key。
2. **#325 scare.gd:1545「走」＝Run**、**#431 scare_squad.gd:287「冰」＝ICE**：兩個都畫喺好細嘅圓圈／方格入面（半徑 9px、11px 粗體；冰係 0.08h 寬小格），英文三個字母會頂到邊甚至爆格。建議程序組英文版縮字號，或「走」改 "Go"（兩字母）。
3. **女主模式代名詞**：#23、#55、#271、#534（his knees）、#537（his necktie）、#540（his tie）用 he/his；#76、#97、#262 叫「少爺」＝Young Master。女主版要程序組換 she/her、Miss（D30）。
4. **#582–584、#588 RNAME 前冇冠詞**（"sent Jiangshi to"、"driven off by Imp"）：照譯者建議改整句模板。
5. **#358、#410–411、#413、#449 等 "、".join**：英文 join 要用 ", "，交程序組。
6. **#377「陰氣不夠，等一下」＝Not enough Yin**：HUD 條名用短版 Yin 可以；其他 part 標籤「陰氣」＝Yin Energy，日後如統一可改 "Not enough yin energy"。
7. **#555（只有他在笑）＝(Only one laughing)**：可改 "(The only one laughing)" 更順；唔算錯。
8. **#681 陰陽有別，退！＝Yin and yang are separate. Begone!**：可改 "The living and the dead don't mix. Begone!" 更似道士口白；#676 孽障乖乖返去可改 "Back where you belong, foul creature!"。
9. **#26 我順路經過…都會順手裁人**：現譯 "Places I pass by usually get a few layoffs on the way." 通順；可改 "…I usually lay off a few people while I'm at it." 更貼「順手」。

## 三、檢查過、冇問題
- D22／D30「收到」＝Copy that 全部一致；已讀不回 Read, no reply（G3）；冼小姐 Ms. Sinn「親愛的同事～」＝Dear colleague~；系統「親」＝dear＋~ 每句一個；Bryan Bro 專屬；龐總 Director of Operations at Underworld Group；Night Patrol（巡陰）、Ghost Power（D34）、Netherworld KPI System、Underworld Sports Day、Ghost Street Night Market · Stand-Up（D1、D13）、Kappa／Rokurokubi／Hanged Ghost／Sister Ceiling、Pagoda Tree、Rockbottom Village、Bargain Bin Village、Security Uncle 全部同 glossary／前批一致。
- 美式：line up、bathroom/restroom、gray、lift（D7 保留）。
- 運動會、冥街夜市棟篤笑同其他 part 同句譯法一致。

## 四、要老闆拍板
- 冇（0 項）。

## 五、跨 part 提醒（唔屬本 part，唔改，畀統籌）
- D34 陽間站崗改 Living-World Sentry：batch1 names_item「陽間站崗」仲係 Living-World Patrol；batch6 其他 part 亦有 "Living-World Street · Patrol"、"On Living-World Patrol"、"(Living-World Patrol, …)"、"patrols, night shifts" 等，要各自審稿／合併時一齊改。
