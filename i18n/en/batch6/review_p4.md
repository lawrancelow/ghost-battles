# 英文第六批（介面 ui）part 4 獨立審稿 — 2026-12-02

範圍：`batch6/in_4.json` 745 條，逐條對住中文、refs 程式上下文（.gd 拼接／replace／按鈕）睇晒。
依據：DECISIONS 1–34、en/glossary.md v6、style.md v4（§9 自稱表）、batch3–5 已審譯法。
全程冇用 Fable、冇 git commit、冇郁其他 part。

**總評**：必改 12 條（已直接改入 ui_p4.json）、建議 6 條（未改）、要老闆拍板 0 項。譯文質素高：口吻（龐總官腔、冼小姐、白無常、老殭 this official、系統 dear~）準，梗（韭菜→bagholders、朝九晚五 9 p.m. to 5 a.m.、零的三倍）處理得好，HTML／佔位符零錯。最嚴重係亂葬崗兩句碑文同共用 key 嘅實際譯法唔對應（推理公平性），已修正。

## 改動同步
- 備份：`ui_p4_before_review.json`、`work_p4/chunks_before_review/`、`work_p4/gycheck_before_review.py`。
- 改動已寫返工作檔 `work_p4/chunks/*.txt`，用 `build.py` 重新生成 ui_p4.json（唔會被重跑蓋走）。
- `work_p4/gycheck.py` 嘅外部碎片假定（EXT）改為實際譯法：下一位＝`Next, Please`（batch1 names_item，perk 名共用 key）、好評＝`Reviews`（batch6 p6 main.gd:481 共用 key）。

## 必改（12 條，已改）

| key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|
| ui.80c14831f9 | 請取號，下一位（銀行櫃員碑文） | Take a number. Next, please | Take a number. Next, Please | **亂葬崗公平性**：碎片「下一位」係共用 key，batch1 已譯 `Next, Please`（大楷 P）。舊碑文大小寫唔同 → 線索「My epitaph has "Next, Please" in it」喺碑文搵唔到，中文成立英文唔成立。用實際譯法重跑 gycheck 證實 2 對不符 |
| ui.a7d6a3246d | 乘客已下車，請給好評（網約車碑文） | Passenger dropped off; please leave good reviews | Passenger dropped off. Reviews appreciated | 同上：「好評」共用 key 喺 p6 譯 `Reviews`（大楷），舊碑文只有細楷 reviews。新碑文一字不差含 `Reviews`，同時保留「下車」碎片 dropped off |
| ui.2a6b9566cb | 第一條：「陽間站崗」 | "Living-World Patrol." | "Living-World Sentry." | D34：陽間站崗改 Living-World Sentry |
| ui.23ca86451d | 就是這張卡：陽間站崗。 | Living-World Patrol. | Living-World Sentry. | D34 |
| ui.ca23cdeeaa | 站崗守則第一條：… | Patrol Rule #1: | Sentry Rule #1: | D34 精神（避開 Patrol，同夜班巡陰 Night Patrol 分開） |
| ui.bf2ee0142d | 鬼力不夠（建議 %s）… | Not enough ghost power | Not enough Ghost Power | D34：鬼力＝Ghost Power（p1/p2/p3/p5/p6 都大楷） |
| ui.df076c2a09 | 鬼力不足（建議 %s）… | Ghost power too low | Ghost Power too low | D34 |
| ui.1e0bc92eb7 | 打不過？鬼力只是隊員平均… | Ghost power is only… | Ghost Power is only… | D34 |
| ui.62dbd6421e | …加成會帶到所有玩法（鬼力）。 | (ghost power) | (Ghost Power) | D34 |
| ui.2eca2775a5 | …「你人很好，下次還找你。」（麻將） | "You're a great guy. …" | "You're good people. …" | 冥街暗巷事件男女主都會見到；guy 寫死男性，女主版錯。改中性 |
| ui.7dc3286a1e | Bryan：「這裡？我們夜冷村接手了。…」 | …is taking over, bro. … | …is taking over. … | 原文冇「兄弟」；Bryan 叫女主係 Scholar（style §9），呢句陽間地盤被搶訊息男女主共用，加 bro 會令女主版錯稱呼 |
| ui.992ac3cbd4 | 扣你假！（HR 姐蓋印彈字） | Leave docked! | Docking your leave! | 舊譯 Leave 會先被讀成動詞「離開」，歧義；新譯一眼就係「扣你假」 |

## 核對結果（改完重跑）
- `check_p4.py`：745＝745，錯誤 0，0 漏 0 空；佔位符（%s/%d/%%/{x}/\n）逐條一致、次序一致；HTML 標籤一致；照留中文 32 條（12 dict_key＋20 內部比對字串）冇郁。17 條警告同譯者交稿時一樣，全部係 HTML 碎片空格／拼接頭尾空格，人手睇過冇問題。
- `gycheck.py`（用實際共用 key 譯法）：14 職業 × 2 碑文＝28 句 × 46 碎片＝1288 對，同中文包含關係**逐對一致，0 不符**（大小寫敏感、不敏感都查）；28 句英文碑文互不相同。改之前用實際譯法跑係 2 對不符（見必改頭兩條）。
- 改動 diff：只有上表 12 個 key 變，key 集合不變。

## 建議（6 條，未改）
1. ui（ghoststreet.gd:724）「買定離手～」Bets are placed, hands off~ → 可考慮賭枱慣用語 **No more bets~**，更短更似白無常做莊。
2. 「交給巡夜的黑無常」Hand It to Black Impermanence on Patrol／「向巡夜的牛頭舉報」Report Him to Ox-Head on Patrol：on Patrol 容易聯想到夜班巡陰（Night Patrol）玩法，可改 **on Night Watch**／**on the Night Beat**。
3. phone.gd:37「七月十四前」Before Ghost Festival → **Before the Ghost Festival**（時間標籤，唔改都睇得明）。
4. 「講人話啦」In human words, please. → 可考慮 **Say it like a human, please.**（保留人／鬼梗，讀落更口語）。
5. graveyard.gd:39「{J}沒做過{job}」{J} never held the job {job}. 略生硬；因為 {job} 冇冠詞，可改 **{J} never worked as: {job}.** 或者等程序組職業顯示名定咗再執。
6. 「雜鬼」跨 part 唔統一：part 4／b5p1／p2 用 stray ghost(s)，p1 用 generic ghosts，p3／p6 用 common ghost(s)。part 4 跟 b5p1 已審譯法冇錯，**請統籌合併時統一**（建議 stray ghosts，b5 已審）。

## 要老闆拍板：0 項
譯者筆記嘅三項已按 DECISIONS 處理：陽間站崗＝Living-World Sentry（D34，已改）；亂葬崗共用 key／同音姓交程序組（D34）；「三分」3 out of 10（屬 part 5 跟格式，見下）。

## 交統籌／其他 part 同步（唔使老闆決定）
1. **陽間站崗 batch1 同其他 part 要一齊改 Sentry**（D34）：batch1 names_item「陽間站崗」Living-World Patrol；p1 ui_p1 `ui.2642a5f1cb`（Living-World Patrol, Haunted Floors…，樓裡有鬼亦應改 Haunted Building）；p3「陽間站崗中」On Living-World Patrol、「陽間街・站崗」Living-World Street · Patrol；p5「陽間地盤・站崗」Living-World Turf · Patrol；p6 `Living-World Patrol, Ghost in the Building`（樓裡有鬼應改 Haunted Building）。
2. **亂葬崗共用 key 鎖定**：碑文已改到同 batch1「下一位＝Next, Please」、p6「好評＝Reviews」完全對應。如果之後 p6 審稿改咗「好評」（例如加 ★）或 batch1 改咗「下一位」，亂葬崗唯一解會再壞 → 一係鎖死呢兩個譯法，一係（建議）程序組幫亂葬崗開獨立 context key，改完必須重跑 `work_p4/gycheck.py`。
3. 「三分」＝3 out of 10（冼小姐快樂指數按鈕），part 5「七分」「十分」請跟 7 out of 10／10 out of 10。

## 交程序組（亂葬崗英文顯示，影響推理公平；譯者筆記已列，審稿確認並補充）
1. 姓氏表要獨立：共用 key 現況 黃＝`W`（story 頭像字）、王＝`王`（chatter 照留中文），英文直接借用會壞。用亂葬崗專用 20 姓表（譯者建議 黃 Wong／王 Ong 等，互不相同）——D34。
2. 年齡 {d}：GY_DEC 二…八 共用 key 喺 p1 譯 Two…Eight，模板 "I died in my {d}." 會變 "I died in my Two."，要專用表 twenties…eighties。
3. 祭品 {off}：榴槤／椰漿飯／安全帽 共用 batch1 物品名（Durian／Nasi Lemak／Safety Helmet，大楷冇冠詞），同其他祭品（a calculator…）唔一致，建議專用表（a durian／a packet of nasi lemak／a safety helmet）。
4. 職業 {job}：GY_JOBS 鍵照留中文，顯示要映射（譯者表已列 14 個）；結算列 `"%s・%s・%s–%s"` 嘅 job 都要映射。
5. **補充**：結算列 `"「%s」" % last`（graveyard.gd:648）全形「」寫死喺程式，英文要換成 "…"。
6. canvas 方位標籤 graveyard.gd:777–779 用 `"・".join` 同 `.replace("那座","")`，英文要專用標籤表；墓碑卡 chip `name.substr(0,1)+"家墳前"`（:681）英文要改 "{surname} family grave"。

## 審稿時特別核對過、冇問題嘅位
- 回陽間：句中用 the living world（同 p1–p3、p5、p6 一致），標題／按鈕先用 Back to the Living World（D34）。
- 樓裡有鬼＝Haunted Building（D34）；遊魂＝Wandering Soul(s)；新鬼 {N}／%s 一律 they（D32）。
- 冼小姐（patrol.gd:165 講者）A reminder, dear colleagues 合 §9；老殭 this official；餓鬼王喉嚨句照底本（D21）；KS08 出處格式合 D33。
- graveyard.gd:639「村裡已經有遊魂了」＝has_youhun（遊魂鬼種），譯 a Wandering Soul 正確。
- rivals.gd TASK unit：棵→ trees、次→ times、個→ buns（只用於倉庫壽包）、關 唔喺本 part，對得上。
