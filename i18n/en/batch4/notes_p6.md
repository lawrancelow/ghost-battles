# 英文第四批 part 6 譯者備註（chatter_p6）— 2026-12-02

- 輸入：`batch4/in_6.json`（1302 條）；輸出：`en/batch4/chatter_p6.json`（1302 條）。
- 範圍：chatter_data（Pocong／Pontianak／天花姐／Toyol／小紙 named 線 + pair 雙人對話 0–21）、presence_data（存在感系統：失憶、倒數、告別、升職、危機、補救、Bryan 嘲諷、HR 警告信、擔心）、taunts（24 個頭目 + 18 個佔領區頭目 + 6 組 raid）、quests 招募首句、tavern（口頭禪、死因梗、姓名碎片、15 隻有名字鬼生平、燒錢寄件人）。
- 工作檔：`en/batch4/work_p6/`（c01–c05.tsv 譯文、merge.py 合併、check_chatter_p6.py 核對、look.py 查舊譯）。
- 核對：條數 1302＝1302、漏 0、空 0、{n}/{N}/{d}/{list}/{c}/{g} 佔位符逐條一致、括號（舞台指示）數一致、非 ASCII 字元 0（只用 — · ~ 【】）、CJK 殘留 0（內部鍵除外）；另加「同組（同一角色／同一場景／同一頭目同一類台詞）唔同 slot 撞句」檢查＝0。
- 同一句嘅 [0]／[1] 兩個變體（粵語底本轉寫版同國語版）譯成同一句英文（同一角色同一位置，唔算兩個角色講同一句）。

## 1. 新定譯名（建議補 glossary）
| 中文 | 英文 | 備註 |
|---|---|---|
| 存在感 | **Presence**（系統詞大寫；口語「淡了」＝faded） | 存在感系統全套 |
| 淡化處理 | **Fade-Out Processing**（蓋章「淡化」＝Faded） | HR 委婉語，保留官僚味；【淡化危機】照第三批 Fading Crisis |
| 補救期 | grace period | |
| 轉正 | go permanent | 職級名跟 batch1：打工鬼 Temp Ghost／正式鬼 Permanent Ghost／組長 Team Lead／經理 Manager／總監 Director／合夥鬼 Partner Ghost |
| 傳說熱度 | **Legend Buzz** | 只喺試用期合約說明出現一次，介面如已有譯名請跟介面 |
| 試用期合約 | 【Probation Contract】 | |
| 年度考核 | Annual Review | 跟第三批 |
| 出陣攻擊 | sortie attack | 升職解鎖說明 |
| 員工證 | staff ID | 跟第三批 |
| 當歸 | dong quai | 借此介紹藥材 |
| 離子燙 | rebonding | 大馬通用說法 |
| 跌打館 | bonesetter | |
| 雞蛋花 | frangipani | Pontianak 傳說花香 |
| 茨廠街 | Petaling Street | |
| 北海（檳城） | Butterworth, Penang | |
| 甘榜糕點 | kuih | |
| 上火 | heaty | 大馬英文 |
| 巴剎 | wet market | glossary「巴剎＝market」 |
| 糖水 | tong sui | |
| 雙十一 | 11.11 | |
| 得閒飲茶 | Let's grab tea sometime | 港式「客套唔會約」語感 |
| 替身（水鬼） | stand-in／someone to drown in my place | 首次用解釋句，之後 stand-in |
| 時辰（老殭「遲了三個時辰」） | six hours | 直接換算，唔用 shichen |
| 臨時動議 | Any other business | 會議用語 |
| 王大發 | Wong Tai Fatt | 寄錯地址；「發」統一 Fatt（大馬常見拼法，避開 Ah Fat） |
| 酒館稀有度「好」 | Good | 已有 Common／Outstanding |
| 笑口常開 | Always Smiling | 同時係白無常天賦名（skills2 PERK），一譯兩用 |

## 2. 換梗、難處理
- Pocong「大白兔」→ giant white rabbit（糖果梗失咗，狗以為係兔照樣好笑）。
- Pontianak「天生直，因為死得很直」→ "It's been straight since I died. Rigor mortis."
- Toyol 利益衝突申報「全部都是利益」→ "no conflict, all interest."
- 黑白無常「你今天說了五個字」：英文黑無常兩句 "...Old White." + "Your hat's crooked." 剛好五個字，梗保住。
- Bryan「把三寫成八，它自己會怕／嚇一跳」→ "Turn a 3 into an 8. It'll jump all by itself."（jump＝嚇一跳＋數字跳升，雙關）。
- 中暑鬼對雪女「我願意」→ "I do."（求婚誓詞梗）。
- 倀鬼傳銷：上線／下線＝upline／downline；「鑽石級」＝Diamond-tier；女主版已有 "Stop just studying! Be a boss! Be my downline!"，男主版對應 "Stop being a wage slave! ..."。
- 紙人偶「我沒名沒姓都贏你，你還有臉？」→ "I don't even have a name, and I beat you. How can you show your face?"（無臉紙人＋show your face）。
- 黃總「輸也是福報」→ "Losing is a privilege."（D22）。
- 撐死鬼「我一口一盤，你一回一輸」→ "I clear a plate a bite. You lose a round a try."
- 刻意分開近似句：Penanggal「你輸得很安靜」"Nobody even hears you lose."／橋底紙人偶 "you lose so quietly"；兩個「喝杯茶就忘了輸」分成 Misty Valley Tea 版同 "One cup of tea..." 版；新鬼入村三句開頭分成 moving in／joined us／showed up／here。
- 頭目 raid 4「打烊？我們還不知道自己死了！」（橫死新鬼）照譯 "Closing time? We don't even know we're dead yet!"。
- 升職解鎖 15%／30%：寫成 "village Presence drain -15%"，避開 "15% slower" 被核對腳本（同 Godot % 格式化）當成 "% s"。

## 3. 內部鍵／碎片（照原文留中文，交程序組）
- dict_key／internal_cmp（輸出原中文）：`寄件人`、`主旨`（presence.gd WRITTEN 講者表）、`內文`、`系統`（quests 講者 + presence issue）、`王`（姓氏，同時係 bm_recruit PIN 內部值）、`藍`／`紫`（RAR.q 稀有度顏色鍵）。英文顯示層請程序組另映射：寄件人 From、主旨 Subject、系統 SYSTEM、王 Wong。
- concat_fragment：`福` → Fook（db_impl.gd 嘅 KEEP_MARK 拆字只對中文有效，英文唔使做）。

## 4. 交程序組／統籌（一 key 多用、拼接）
1. **`好`（chatter.27e4fe4c3f）同時係稀有度標籤 RAR.label[1] 同名字碎片 NAME.one[23]**：英文只能填一個，我填 **Good**（稀有度）。名字「阿好」英文會變 "Ah Good"，請程序組拆 key（名字版建議 Hou，同「豪」撞音可接受）。
2. **`關`（chatter.c56d81678d）同時係姓氏 NAME.sur[34] 同設定開關「關」**（perf_mode.gd、settings_panel.gd）：我填姓氏 **Kwan**；設定開關英文要 Off，請拆 key。
3. **`美`** 另用作 scare 房間頭像單字（DOTCH mis）；`陳`、`何` 另用作考核官頭像字（zone_view、kpi_ui）。英文填 Mei／Chan／Hoh，頭像單字請程序組另給英文字母。
4. 酒館名字拼接（tv_gen.gd roll_name）：「阿」+名 → 英文要 "Ah " + 名（有空格）；姓+稱謂（叔伯姐嬸哥仔妹太，唔喺本 part）英文次序要調（Uncle Chan）；綽號+姓 → "Sleepyhead Chan"（綽號在前、姓在後，同考核官格式一致）。綽號全部譯成可單獨用、亦可放姓前嘅英文。
5. 姓「何」＝**Hoh**、名「豪」＝**Hou**：刻意避開單獨 "Ho"（glossary：Ho 前後唔接搞笑詞），因為綽號+姓會砌出 "Slacker Ho"、"Gossip Ho" 之類。何大睡考核官照舊 Director Ho。如統籌要統一做 Ho，請一齊改 1266、1204。
6. 名字黑名單 NAME.blk（李嘉、吳彥、周潤、劉德、黃秋、梁朝＝明星名前綴）譯成粵拼 Lee Ka／Ng Yin／Chow Yun／Lau Tak／Wong Chau／Leung Chiu；英文生成名基本撞唔到，只係防守用。
7. tavern LINES.sign「我是{n}。{g}村長，{c}」＝"I'm {n}. {g} Chief, {c}"：{g} 死因梗句尾已有句號；有名字鬼嘅 {g} 係 life + 「。」（gag_text 寫死中文句號），英文版請程序組改成 ". "。life 我譯成唔帶句號嘅短語。
8. 升職解鎖說明（PRES_RANKS unlock）、警告信 {list}：英文較長，請量 UI 寬度。
9. 遊魂 G 講者（PRES_*）係隨機鬼，可男可女：旁白同對白用 they／their；龐總／阿福場景（男主）用 he／his，同第三批女主版（she）對應。

## 5. 要老闆拍板
- 無。（上面第 4 節 1、2、5 係程序／統籌事項，唔使老闆拍板。）
