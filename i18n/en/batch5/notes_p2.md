# 英文第五批 part 2 譯者筆記（data，437 條）— 2026-12-02

輸入：`batch5/in_2.json`（437 條：legion.json 224、joss.json 139、equip.json 74）
輸出：`en/batch5/data_p2.json`；工作檔 `en/batch5/work_p2/`（chunks/a–c.tsv 按序號寫、build.py 合併、ctx.txt 上下文、lk.py 查已譯詞）；核對 `en/batch5/check_p2.py`。

## 核對結果
- 條數 437＝輸入 437；0 漏、0 空；佔位符：本 part 冇 %s／{x}／[標籤]／\n。
- CJK 殘留 0；非 ASCII 只有 — 【】（style §6 准用）。★★★★★ 改寫 "five stars"（跟 batch3 pb 做法，★ 唔喺已確認字型字元）。−6% 嘅 Unicode 減號改 ASCII "-6%"。
- 數字逐條對過：只有中文數字轉阿拉伯數字（地圖十一→Map 11、二十三樓→23rd floor、三分甜→30% sugar 等）同 "4D"，冇漏改數值。
- 警告 32 條＝ABIL.say（戰鬥）同 GHOSTS.say（圖鑑）同一角色同一句，中文兩處字眼略有出入，英文刻意同譯。

## 新定譯名（建議補 glossary）
| 中文 | 英文 | 備註 |
|---|---|---|
| 應對標籤 削／定／刺／收／掃／破／拉／回 | "Sap"／"Steady"／"Pierce"／"Seal"／"Sweep"／"Break"／"Pull"／"Heal" | 跟程序 ab_icon.gd 正名（sap、steady、pierce、seal、sweep、break、pull、heal）；另外 遠＝Ranged、照＝Reveal。**UI 批同 part 1／3／4 要一致**，請統籌統一 |
| 軍團主題 再生／吸食、拖拉／突襲、反傷／怕火、屍變／霸體、嚇氣光環／召喚、散骨／殼、突襲／遠程爆炸、再生／毒霧 | Regen / Lifesteal、Drag / Rush、Thorns / Fears Fire、Reanimating / Unstoppable、Fear Aura / Summon、Bone Split / Shell、Rush / Ranged Blasts、Regen / Toxic Fog | 屍變、霸體跟 glossary H4 |
| 地圖七 龍脈十八洞墓園／地圖十二（終章） | Map 7: Dragon Vein 18-Hole Cemetery／Map 12 (Finale)；其餘 Map 8–11 | 十八洞＝高爾夫梗（黃總第十八洞），保留 18-Hole |
| 裝備欄 護身／隨身物／專屬物 | Armor／Accessory／Signature | 兵器（wea）唔喺本 part，建議 Weapon |
| 套裝效果 | "2 pcs: ..."／"3 pcs: ..."；攻＝ATK、攻速＝ATK SPD、血＝HP、儲能＝Energy gain、受治療＝Healing received、受傷＝Damage taken | |
| 寄件人 分組組員 阿詩／大學學生事務處 | Groupmate Ah Sze／University Student Affairs Office | 跟 batch1「舊同事 阿傑」＝Ex-Colleague Ah Kit 格式 |
| 黃總公司人事部（簽名） | Boss Wong's HR Department | 跟 batch1 |
| 信件稱呼 阿福同學：／陳大福先生： | Dear Student Ah Fook:／Dear Mr. Chan Tai Fook: | 一般家書照 batch3 格式 "Ah Fook: ... —Mom" |
| 簽名 媽／爸／表姐／陳太／阿詩／阿傑 | —Mom／—Dad／—Your cousin／—Mrs. Chan／—Ah Sze／—Ah Kit | 跟 batch3／batch4 |
| 寄錯地址信 | 孫子阿樂＝Your grandson, Ah Lok；小芳＝Siu Fong；阿 Ken＝Ken；旺財＝Wong Choi；債主老張＝Old Cheung, your creditor；陳大富＝Mr. Chan Tai Fu（H2 撞名梗）；路口一位街坊＝A neighbor at the crossroads | |
| 陽間包裹物品（54 封信嘅 item） | 一律 "Paper X"：Paper Mailbox、Paper Phone Stand、Paper 4D Ticket、Paper Aircon、Paper Memory Pillow、Paper Three-Story Villa、Paper Mahjong Table、Paper Mahjong Partners（g.ghost 搭子）、Paper Red Packet (Nian Gao)、Paper Pork Knuckle Mee Sua、Paper Street Clothes、Paper Mansion (Ghost Festival Mega Pack)、Paper Washing Machine (Qingming Mega Pack) 等 | 紙紮大屋＝Paper Mansion（D11）；紅包＝red packet、萬字＝4D（glossary）；大包＝Mega Pack |
| 食物 | 豬腸粉 chee cheong fun；豬腳麵線 pork knuckle mee sua；年糕 nian gao；馬蹄糕 water chestnut cake；湯圓 tangyuan；老火湯 slow-boiled soup；鑊氣 wok hei；飲勝 Yam seng! Cheers. | 借機介紹文化 |
| 嚇氣／吸血／殘血／斬殺 | Fear／drain HP、lifesteal／low HP／execute | 跟 glossary H4 |

## 換梗、難處理
1. **BeliBeli「紙紮豪華跑車→跑步機，只差一個字」**（`data.c51f000454`／物品 `data.ccd0f71c1f`）：英文換成 "Luxury Paper Car" → "Luxury Paper **Car**dio Machine"，"The first three letters are the same"。物品名因此定 **Luxury Paper Cardio Machine**（跑步機＝cardio machine，意思冇走）。
2. **陳太「提神」梗**（`data.18d91df7e6`）：風油精 "Keeps you wide awake. Your mom told me not to keep you awake. She says you stayed awake enough while you were alive."（生前熬夜，保留雙關）。
3. **將臣「你們叫我殭屍？我叫你們晚輩」**：做成對稱 You call me "jiangshi"? I call you "junior."
4. 《孫子》「兵者，詭道也」用英文通行譯法 "All warfare is based on deception."；朕＝Our（帝王第一人稱複數）；本官（紙紮大官、官員殭屍）＝This official（跟老殭寫法）。
5. 三分甜＝30% sugar（大馬／港飲品甜度講法）；眼鏡「加兩百度」跟 batch3 寫 two hundred degrees。
6. 冬至大過年＝They say Winter Solstice matters more than New Year。
7. 喉嚨幼過針（吐焰餓鬼 trait）：D21 底本原文照譯 "Throat thinner than a needle."（唔係餓鬼王技能名，F6 禁 needle 只限「細喉搶食」）。

## lore 開發備註處理（D24／D30）
- 倭寇 lore（`data.0e86a187b6`）：「重點在海盜兵器裝束，不涉民族醜化」屬團隊造型備註，**已刪**；保留「歷史上倭寇成員混雜」（史實，亦起到唔醜化效果）。如統籌想保留免責句，可補 "No ethnic caricature is intended."
- 地痞流氓 lore（`data.d366af1ecc`，yue_only）：「（不涉及任何真實幫會）」係對玩家嘅免責聲明，**保留** "(not based on any real gang)"。粵語詞用粵拼帶意思：gu wat jai／sau sou lou／tai cheung。
- 其他「本作設定為…」係玩家看嘅設定介紹，照譯 "Here, they are ..."。

## 底本問題（交中文組／程序組）
1. **bj01 女主版物品錯配**：`LETTERS[40]` 女主版信 f 寫燒「紙紮螢光筆」，但 item 只得「紙紮車蠟」（冇女主版 item）。英文照各自原文譯（信：paper highlighter；物品：Paper Car Wax）；建議程序組加 item 嘅女主版（例：紙紮螢光筆＝Paper Highlighter）。
2. 有十幾條 GHOSTS trait／say 嘅 zh 欄仲係粵語（例：「本將軍今晚開齋，邊個夠膽同我搶飯？」「霧大，跟實我把櫓。」），照意思譯；中文組可能要補書面版。
3. 置換字：信入面「阿福」→ "Ah Fook"、「陳大福」→ "Chan Tai Fook"、「Kelvin」照留，程序 DB.N() 換玩家名時要配英文字串。
4. 「三層洋樓」：本 part 物品名譯 Paper Three-Story Villa；DECO `d_mansion` 嘅名「三層洋樓（一間）」唔喺本 part（描述 "The other two are still stuck at the crossroads." 喺本 part），請統籌確認其他 part 用同一個 villa 譯名。
5. 保安阿伯（打卡機信）＝Security Uncle（glossary C）。

## 要老闆拍板
- 冇。應對標籤英文名（Sap／Steady 等）屬 UI 統一事項，交統籌。
