# 英文第六批（介面 ui）part 4 譯者筆記 — 2026-12-02

範圍：`batch6/in_4.json` 745 條（graveyard 217、phone 119、ghoststreet 92、rivals 56、policy 56、patrol 55、presence 46、rework 39、n30_data 20、npc_antag 14、pantry 13、guide 7、office 5、gpower 4、rooms 3、patrol_ghosts 3、street 2）。
輸出：`en/batch6/ui_p4.json`（745 條）；工作檔 `en/batch6/work_p4/`（chunks/*.txt → build.py 生成；gycheck.py 亂葬崗碑文校驗；g.py 查全庫已譯）。核對腳本：`en/batch6/check_p4.py`。
全程冇用 Fable、冇 git commit、冇郁其他 part。

## 核對結果
- check_p4.py：745＝745，**錯誤 0**，0 空；佔位符（%s/%d/%%、{x}、\n）逐條一致、次序一致；HTML 標籤逐條一致（只改 aria-label 文字）；CJK 殘留＝0（照留中文 32 條除外，見下）；非 ASCII 只有 — · ~ 【】同原文已有嘅 − ▸ 🔒 🙏 ⚠ ⚑。
- 警告 17 條全部人手睇過：拼接碎片頭尾空格（故意）、`"><option value="">` 引號屬 HTML 碎片、「邊一晚？／哪一晚？」同譯 Which night?（粵／中同句）。
- **亂葬崗碑文校驗（gycheck.py）**：14 職業 × 2 碑文＝28 句，×46 個『』碎片＝1288 對，英文「碎片是否一字不差出現在碑文」同中文**逐對一致 0 不符**（大小寫敏感同不敏感都查）；28 句英文碑文互不相同。

## 照留中文（32 條，唔譯）
1. dict_key 12 條：GY_JOBS 職業鍵 會計／外賣員／補習老師／茶室頭手／地產經紀／羅里司機／收銀員／銀行櫃員／文員／網約車司機／小販／人事專員。**顯示時要映射**（{job} 模板、墓碑卡「生前」、結算列都會顯示），建議英文顯示名（連其他 part 嘅保安、夜班護士）：
   Accountant／Security Guard／Delivery Rider／Tutor／Kopitiam Barista／Property Agent／Night-Shift Nurse／Lorry Driver／Cashier／Bank Teller／Office Clerk／E-hailing Driver／Hawker／HR Officer。模板已寫成唔使冠詞（My job in life: {job}. ／ {job}? Never was one.）。
2. 內部比對字串（冇旗標，但實際係 internal_cmp）20 條：
   - rivals.gd:122–127 `_has_any(t, [...])` 揀動畫用嘅關鍵字，比對嘅係中文對白原文，唔會顯示：批。駁回 警告信 未達標 差少少 失禮 沒用 不達標 罰 轉述 別說是我說的 不值 私底下 細細聲 假波 助攻！ 沖茶點計 承讓 我投進的。
   - graveyard.gd:777 `.replace("那座", "")` 嘅比對字「那座」。
   - 例外：「三分」同時係 rivals.gd:416 冼小姐快樂指數答案按鈕（會顯示），已譯 **3 out of 10**；比對照用中文唔受影響。**part 5 嘅「七分」「十分」建議跟 7 out of 10／10 out of 10。**

## 新定譯名（請補 glossary）
| 中文 | 英文 | 備註 |
|---|---|---|
| 亂葬崗・第 N 夜 | Mass Graves · Night N | 亂葬崗跟 b5p3 Mass Graves |
| 碑文／祭品／生前 | Epitaph／Offering／In life | 墓碑卡欄名；規矩頁講「Epitaph」嗰行 |
| 牌坊（亂葬崗） | the (stone) archway | 牌坊旁邊那座＝the grave by the archway |
| 上排／下排／正中間那座／左側／右側 | top row／bottom row／center grave／left side／right side | 模板 I rest in the {row}. ／ I rest on the {side}. |
| 上面／下面／左邊／右邊（rel） | above／below／to the left of／to the right of | My grave is {dir} {J}'s. |
| 早走／晚走 | before／after | I died {when} {J} did. |
| 方位名 左上／右上／正中間／左下／右下 | top left／top right／center／bottom left／bottom right | |
| 收工（亂葬崗離開掣）／規矩／全部退回／送他們安息 | Clock Out／Rules／Reset All／Lay Them to Rest | |
| 講價攤／冥幣兌換／宵夜檔 | Haggle Stall／Hell Money Exchange／Supper Stall | 冥街夜市攤位；收藏家＝Collector（b1） |
| 標價／收藏家收購／臉色／侮辱 | Asking／Collector pays／Mood／Insults | 臉色「成交」＝Deal、「打量你」＝Sizing you up |
| 地府科技（股票）／小道消息／韭菜 | Underworld Tech／hot tip／bagholders | |
| 野鬼出沒／收服／再戰／新鬼圖鑑／名冊 | Wild Ghosts Sighted／tame（已收服 Tamed）／Rematch（part 外）／New Ghost Codex／Roster | 收服用 tame，同巡陰「收編 recruit」分開 |
| 前期／中期／後期 | Early／Mid／Late | |
| 陰陽交界 | the Yin-Yang Border | 任務名 Rescue Souls at the Yin-Yang Border |
| 夜班巡陰計劃 | Night Patrol Program | 巡陰＝Night Patrol（J1） |
| 帶隊主管／組員／編制 | Squad Leader／Crew／Headcount | 避開職級 Team Lead；陰兵 N 隊＝N squads |
| 送去投胎／遞合約（收編） | send to reincarnate／hand a contract (recruit) | |
| 執念 | obsessions | 巡陰素材總稱；陣營素材 Craving／Sloth／Grudge 照 J1 |
| 部門主管／區域總監 | Department Head／Regional Director | 主線關卡 |
| 地頭／地標／主線 | Turf bosses／Landmarks／Main | |
| 裝備房／打造／升級／滿級／不戴 | Gear Room／Craft／Upgrade／Max Lv／None | |
| 陰間運動會 | Underworld Sports Day | |
| 鬼力／建議 | ghost power／Rec.（tag 短版）、recommended（句中） | |
| 試用期合約／年度考核／升職／職級／花紅 | Probation Contract／Annual Review／Promotion／Rank／bonus | 跟 I3 |
| 淡化危機／被記起／延期／道別 | Fading Crisis／Remembered／Extension／Farewell | |
| 魂飛魄散（標籤／倒數／名單） | Soul Scattered／soul scatters in N days／Scattered Souls | |
| 失憶回歸／重新招魂 | Returns with Amnesia／Re-summon | |
| 休養中／變淡中／存在感不足 | Resting／Fading／Low Presence | 三圍＝stats |
| 上供（存在感） | make an offering | |
| 陽間地盤／收租／我方地盤／奪回地盤 | Living-World Turf／rent／Our Turf／Retake Turf | |
| 鬼幫／無牌鬼幫／過江鬼聯盟／鄰村・夜冷村 | ghost gangs／Unlicensed Ghost Gang／Out-of-Towner Ghost Alliance／Neighbor Village · Bargain Bin Village | |
| 怕／不怕（嚇法相剋）／嚇法／嚇功 | Weak to／Immune to／Scares／Scare Lv | |
| 供品（回陽間 kit）／道具箱／機關冷卻減半／開局陰氣 +30 | Offerings／Prop Box／Prop cooldowns halved／+30 starting yin energy | |
| 新政策發佈會／《陽間業務拓展計劃》 | New Policy Briefing／Living-World Business Expansion Plan | |
| 樓裡有鬼 | Haunted Building | 陽間站崗跟 b1 Living-World Patrol |
| 路崗／貼牆格／回靈速度／（設備）勵鬼加持 | path posts／tiles that hug the wall／recharge speed／boost devices | 鬼拉腳 Ankle-Grab、鬼打牆 Ghost Wall、卡到陰 Possessed、驚嚇 Scare、氛圍 Aura、投擲 Throw 跟 b1 |
| 子時到寅時 | 11 p.m. to 5 a.m. | 跟 I3「時辰換算成小時」 |
| 地府電訊／「永生無限」月租計劃 | Underworld Telecom／"Eternal Unlimited" monthly plan | |
| 大學醫療中心／大學圖書館／宿舍 C 座住客群／舍監 | University Health Center／University Library／Dorm Block C Residents／Warden | |
| 籃球仔／HR 姐／陰間大老闆（npc 標籤） | Basketball Kid／HR Lady／Underworld Big Boss | |
| 學霸 | Genius（H2） | |
| 碑文人名 周／蕭；名 美玲…惠敏 | Chow／Siew；Mei Ling、Chi Keung、Kwok Wah、Sau Ying、Ka Hou、Suk Fun、Wai Ming、Ah Ching、Man Kit、Lai Chu、Kam Sui、Yuet Ngo、Chun Kit、Po Chu、Tak Fook、Yuk Lan、Chun Hing、So Ching、Kin Kwok、Wai Man | 家豪＝Ka Hou（跟 I2 避 Ho） |

## 亂葬崗（推理玩法，公平性）— 要程序組做
推理邏輯全部用中文計（holds() 比中文），英文只係顯示；所以英文顯示必須同中文計算完全對應：
1. **碑文碎片一字不差**：『』碎片同碑文已逐對驗過（見上）。但其中兩個碎片**唔喺本 part**，係共用 key：「下一位」「好評」。英文碑文假設佢哋譯做含 **Next**（Next, please 都得）同 **good reviews**（glossary B）。如果其他 part 譯法唔同就會破壞公平。**強烈建議**亂葬崗 GY_JOBS 嘅碑文、碎片、last 用獨立 context key（或英文專用表），唔好同其他介面字共用。
2. **姓氏表要獨立**：中文 20 姓一字一姓；英文粵拼「黃」「王」都係 Wong，會令「我姓 Wong」有兩個答案。建議亂葬崗英文姓氏表：陳 Chan、林 Lam、黃 Wong、李 Lee、張 Cheung、**王 Ong**（大馬常見拼法）、吳 Ng、劉 Lau、蔡 Choi、楊 Yeung、鄭 Cheng、何 Hoh、謝 Tse、羅 Law、梁 Leung、周 Chow、許 Hui、曾 Tsang、蕭 Siew、郭 Kwok（20 個互不相同）。單字「陳」「王」等喺其他地方係頭像字／姓，唔可以直接借用。
3. 名＝姓＋名（graveyard.gd:229 `sn[i] + gv[i]`）英文要加空格：Chow Mei Ling。「X家墳前」（render_panel chip，`name.substr(0,1)+"家墳前"`）英文會變首字母，要改模板如 "{surname} family grave"。
4. 年齡 `{d}`：GY_DEC 二…八 英文要用 twenties／thirties／forties／fifties／sixties／seventies／eighties（模板 I died in my {d}.），唔可以用數字字「two」。
5. `{job}` 用上面職業顯示名；`{off}` 祭品已連冠詞（a calculator、mahjong tiles…），卡上「Offering · a calculator」可接受。
6. canvas 方位標籤（graveyard.gd:777–779）`GY_ROWW[row].replace("那座","")＋"・"＋side＋"・牌坊旁"`：英文要另設標籤表，例：Top row · Left side／Center／Bottom row · Left side · By the archway。
7. 結算列 `"%s%s那座%s"`（:648）英文已拼得通（Rests in the top left grave—you got it right），建議都改整句模板。

## 拼接碎片：建議改整句模板（.gd 行號）
| 位置 | 現況 | 建議模板（英） |
|---|---|---|
| patrol.gd:318 `"第"+CN[n]+"區"`；street.gd:2339 `"第"+n+"屏"` | 「第」一 key 兩用，CN 係中文數字 | "Area {n}"／"Screen {n}"（暫譯 No. ＋ Area，拼出嚟唔通） |
| n30_data.gd:28–30 where() | 「（」＋"打完 X、打完 Y"＋「後）」，全形括號同、寫死 | "({after})"，after＝"after beating X, Y" |
| patrol.gd:225 TNAME＋「站」 | 已譯 " Stop" | "{name} Stop" |
| patrol.gd:206/210 組員／派工／病假／挖角句 | 數字＋碎片，英文冇單複數 | Lf("Crew {n} / Headcount {cap} ...")；"{n} on assignment..." |
| patrol.gd:555 `"我的"+SL+"（N）"` | 槽名單數 → My Weapon (3) | "My {slot} ({n})"，槽名用複數或改 "{slot}: {n}" |
| patrol.gd:522–524 eff_text | f（陣營名）＋" crew HP +"、"%・自己攻擊 +" | "{fac} crew HP +{p}%" 等整句 |
| rivals.gd:256／277 TASK what＋n＋unit | 「KPI：5 分鐘內親手砍槐樹 5 棵」→ 英文 what 句中大寫、unit 前置空格 | 每個 task 一句模板："Chop {n} pagoda trees by hand within {m} min." |
| ghoststreet.gd:820–825 got 用「，」接同 split("，") | 英文要 ", " 同對應 split | 用 list，唔好靠標點切 |
| ghoststreet.gd:676／704 「賺」「虧」一 key 兩用 | 已譯 gained／lost，兩處都通 | 可保持 |
| ghoststreet.gd:690 對白＋「……三次都談不攏」 | 已加前置空格 | — |
| ghoststreet.gd:691 `ln.substr(0,20)+"……"` 泡泡截字 | 英文 20 字元會切半個字 | 按語言截到字界 |
| rework.gd:86／97／303 `"、".join`／`"／".join` | 英文要 ", "／" / " | 按語言取分隔符 |
| graveyard.gd 見上一節 | | |

## 換梗／難處理
- 「韭菜」（被割的散戶）→ bagholders。
- 「怕老婆會發達」（粵俗語）照直譯：Men who fear their wives get rich.
- 「買定離手」→ Bets are placed, hands off~（白無常語氣，跟 b5p1 Place your bets 同義唔同場景）。
- 「我的貨都是古董，你的出價最好也是」→ Your offer had better be priceless too（古董＝值錢）。
- 黃總「剩下那一個是我自己」原文有歧義（自嘲自己都係不合格／自己食咗），保留歧義：The one left over is me.
- 近視「加深 150 度」→ worsened by another -1.50（美國讀者唔明「度」）。
- 「講人話」→ In human words, please.
- 「子時開工，寅時前返陰間」：兩句一致寫 11 p.m.／before 5 a.m.。
- 樓層：中文一樓／地下混用，英文全部 ground floor（D33 樓層名交程序組按語言生成）。
- KS08 句完全跟 b5p1 已審譯文。
- 好評：網約車碑文寫 "please leave good reviews"（為咗對上 glossary 好評＝good reviews）。

## 要老闆／統籌拍板（唔影響交稿）
1. 「陽間站崗」b1 已定 Living-World Patrol，但而家「夜班巡陰」都係 Night Patrol、站崗守則我寫 Patrol Rule，兩個玩法都叫 Patrol 容易混。建議陽間站崗改 **Living-World Sentry**（站崗＝sentry），要改就連 b1 一齊改。
2. 亂葬崗共用 key（下一位、好評、單字姓）—見上，建議程序組開獨立 key；否則要統籌鎖定其他 part 譯法。
3. 「三分」按鈕 3 out of 10，part 5 七分／十分請跟格式。
