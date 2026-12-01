# 英文第五批 part 2 獨立審稿（data，437 條）— 2026-12-02

範圍：`batch5/in_2.json`（equip 74、joss 139、legion 224）對 `en/batch5/data_p2.json`。逐條睇晒 437 條（原文＋refs＋譯文），對照 DECISIONS 1–33、glossary v5（A–I 節）、style v3 §9、batch1 names、batch2 quest、batch3／batch4 CONSOLIDATE。

- 備份：`data_p2_before_review.json`；工作檔備份 `work_p2/chunks_before_review/`。
- 必改已同步寫入 `work_p2/chunks/*.tsv`，再用譯者 `build.py` 重建 json（重建前核對過 chunks 同 json 完全一致，冇蓋走任何嘢）。

## 總評
- 必改 **8 條**（已改）、建議 **7 條**（未改）、要老闆拍板 **0 項**。
- 整體質素高：數值／秒數／百分比逐個對過全部正確（套裝 +12%、−6%→-6%、10 秒 6%、15% 護盾、+30 能量、6 秒 +20%、47 天、8:59、88 頁、0247、432 塊、三成＝30%、最多 3 件等）；名詞同 batch1 一致（Triad Thug Ghost、Yamen Runner Jiangshi、Headless Prince、Paper Soldier、Dragon Head、Longevity Buns、The Golden Touch、Joss Furnace、Paper Mansion、Security Uncle、Boss Wong、Copy that 無出現）；家書溫情位克制、梗位換得好（Car→Cardio、提神 wide awake、junior）。

## 必改（已改入 data_p2.json）
| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 331 | `data.0e86a187b6` | 倭寇 lore「…本作設定為戰國時代海賊裝束的亡魂，重點在海盜兵器裝束，不涉民族醜化。」 | …Here, they are ghosts in the garb of pirates from Japan's Warring States era. | …Here, they are ghosts in the garb of pirates from Japan's Warring States era. **No ethnic caricature is intended.** | D33：「重點在海盜兵器裝束」刪（譯者已刪），免責「不涉民族醜化」要保留，譯者連免責都刪咗，補返短聲明 |
| 231 | `data.5f12f915fe` | 這個位置不錯，正好埋你。（ABIL 戰鬥台詞） | Nice spot. Just the right size for you. | Nice spot. Just right for burying you. | 漏「埋你」：ABIL 版係「正好埋你」，圖鑑版（#323「跟你很配」）先係 "Just the right size for you"；譯者兩處同譯，戰鬥版失咗威脅意思（埋人係呢隻鏟屍鬼招式）|
| 217 | `data.da10b096bc` | 站到一邊，老大沒開口，誰都不准過。 | Step aside. Big Brother hasn't said a word… | Step aside. The boss hasn't said a word… | 「Big Brother」英文讀者第一反應係 Orwell「老大哥監視你」；全庫「老大」已定 the boss（batch2 quest 倀鬼、batch3 story） |
| 258 | `data.4e5ad07c7f` | 站到一邊去，老大還沒開口，誰都不准過。 | 同上 | 同上 | 同上 |
| 361 | `data.b06dfc717b` | 老大往那裡一站…帶「定」和「刺」先斬老大。 | With Big Brother standing there… cut down Big Brother first. | With the boss standing there… cut down the boss first. | 同上 |
| 245 | `data.d366af1ecc` | 粵語「古惑仔」… | "gu wat jai" means a triad punk | "gu waak jai" means a triad punk | 惑＝waak6，"wat" 係錯音；其餘 sau sou lou、tai cheung 照留。「(not based on any real gang)」免責照 D33 保留 ✔ |
| 380 | `data.f37009f76f` | …他們怕燈（火）和吹氣。 | They fear lamps (fire) and breath. | They fear lamps (fire) and being blown on. | 「吹氣」＝怕被人吹（紙紮怕風），"breath" 意思唔清，似怕呼吸 |
| 87 | `data.c3a9241b82` | 你媽不讓我買，我就燒給你買。 | Your mom won't let me buy any, so I'm burning one for you to buy. | Your mom won't let me buy any, so I'm burning one down for you to play instead. | 舊句「燒張票畀你去買」邏輯唔通（票已經燒咗）；大馬買萬字口語 play 4D |

## 建議（未改，譯者／統籌參考）
1. #6 `data.d754408459` 九節鞭：「Forty years of morning exercise in the park with Auntie.」易讀成「同 Auntie 做咗四十年晨運」。可改 "A morning-exercise auntie swung it in the park for forty years."
2. #392 `data.905b332708` 餓死鬼頭目敲鍋「多叫一隻餓鬼」譯 Hungry Ghost，但同軍團 trait（#266）叫 Starving Ghosts，而 Hungry Ghost 係另一隻名鬼（餓鬼／餓鬼王）。如程序召喚嘅係餓死鬼小兵（Starving Grunt），建議改 "one more Starving Ghost"；中文原文都寫「餓鬼」，請程序組確認召喚單位。
3. #115 `data.0fb2b872c8`「two takeouts」→ "two takeout orders" 較自然。
4. #364 `data.4a06718c94`「fast burst ghosts」→ "ghosts with fast burst damage"（UI 提示，長度可接受）。
5. #240／#347「You lot up there」略英式，可改 "You folks up there"。
6. #116／#119／#122／#124／#174 學生事務處信「Dear Student Ah Fook:」略生硬，可考慮 "Dear Ah Fook (Student):" 或直接 "Dear Ah Fook:"；現譯唔算錯，同 HR 版 "Dear Mr. Chan Tai Fook:" 對稱，保留亦可。
7. #128 `data.9d9360223e` 寄錯地址信「阿伯」譯 Grandpa（孫子寫畀阿伯）：語境合理，但 glossary G2「伯」＝Old Uncle；如中文組原意係泛稱長輩，可改 "Uncle:"。現譯保留。

## 交統籌／程序組（唔使老闆拍板）
- 應對標籤英文名 "Sap"／"Steady"／"Pierce"／"Seal"／"Sweep"／"Break"／"Pull"／"Heal"：已核對遊戲 `godot/game/rts/ab_icon.gd` 正名（sap／steady／pierce／seal／sweep／break／pull／heal），譯法合理；part 1／3／4 本批冇出現呢啲標籤，UI 批要跟。
- D33：陰兵裝備欄 SLOT_N（Accessory／Armor／Signature）照譯，程序組確認顯示位；「二十三樓」照字面 23rd floor。
- 譯者 notes 底本問題（bj01 女主版物品錯配、GHOSTS zh 欄仍係粵語、DB.N() 換名、三層洋樓 villa 譯名跨 part）認同，照轉。

## 核對（改後重跑 check_p2.py）
- 條數 437＝輸入 437；key 次序不變；**0 漏 0 空**；佔位符（%s/%d、{x}、[標籤]、\n）本 part 原文冇，譯文都冇；CJK 殘留 0；非 ASCII 只有 — 【】。
- errors 0；warnings 31（改前 32：ABIL.say／GHOSTS.say 同句同譯屬刻意；#231 改後同 #323 唔再重複，所以少一條）。
- 只改 8 條，其餘 429 條同譯者版逐字一致。
