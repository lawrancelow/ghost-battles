# 英文第三批 part 2（劇情 story）譯註 — 2026-12-02

輸入：`batch3/in_2.json`（1059 條）。輸出：`en/batch3/story_p2.json`（{key: 英文}，1059 條）。
做法：逐段（約 150 條一段）寫入 `en/batch3/_work_p2/tr/t*.txt`（行號＝in_2.json 序號），`_work_p2/build.py` 合併輸出。上下文查過 story_v2.json、nat/kpi.json、nat/codex.json、quests.json。
試譯已審定嘅句子照搬：hui_meet（#61–93）、hui_meet_f（#94–103）、prologue_sys（#105–110），用 en/pilot v2（r1/r2 已通過）原文。

## 核對結果（`python3 en/batch3/check_story_p2.py`）
```
來源條數： 1059
譯文條數： 1059
錯誤： 0
提示： 2
  [提] 括號數不同（已人手核對：圖鑑 lore 書名／年份括號） 2 ['story.1f203a9451', 'story.6b4481389c']
```
檢查項目（沿用 batch2 check_quest.py 改路徑再加強）：0 漏、0 空、冇多出 key；%s/%d 次序同數量；具名佔位符（包括中文 `{少爺}`）一致；[標籤]；換行數；舞台指示括號數同平衡；CJK 殘留＝0（只准【】）；非 ASCII 只准 — · ~ 【】；DECISIONS 7 禁用詞 0 命中；dict_key／internal_cmp 必須同原文一字不差。腳本做過反向測試（刪條、清空、多 key、改 {rebuilt}、加 é／彎引號、改 dict_key），全部捉到。
另人手檢查：阿福台詞 0 個驚嘆號（原文有 ！ 嘅 6 句都收成句號，跟 style「deadpan」）。
2 條提示：饕餮 lore 嘅「《左傳·文公十八年》」英文用 "From the Zuo Zhuan (Duke Wen, Year 18)"，Jembalang lore「（土地鬼）」併入句子，所以括號數唔同，屬正常。

## 內部鍵／碎片清單
- **dict_key（照原文留中文，唔譯）**：#517 `story.c5b36f6bc2` 靈、#518 `story.ddc717e77e` 煞、#519 `story.50c9bc342d` 凡（codex 嘅 pin 等級）、#525 `story.557ea7b532` 趕屍匠（codex 名）。**請程序組留意**：趕屍匠喺圖鑑係會顯示嘅鬼名，英文版顯示時應另行對應 "Corpse Driver"（batch2 用 corpse driver／The Lost Corpse Driver）；靈／煞／凡 顯示時建議 Spirit／Fiend／Common（未定，請拍板）。
- **overlay_text**：#291 `story.37412fc520` 交接便條（疊喺圖上嘅字），已譯；英文長過中文約 2.5 倍，請程序組睇吓便條圖放唔放得落。
- **碎片（程序拼接）**：#397 `story.020ff479d2` 林＝Lam、#398 `story.fca811d4f0` 明＝Ming（tavern.json NAME 姓／名隨機組合，粵拼）。英文係「名 姓」定「姓 名」順序由程序決定；如果程序直接 sur+one 黐埋，英文會變 "LamMing"，要加空格。
- **具名佔位符**：#607 `{rebuilt}` 保留；#740 `story.f612e80f30` 原文 `{少爺}` 係中文具名佔位符，照留 `{少爺}`（程序會換成 Young Master／Miss），請程序組確認英文版有替換。
- **yue_only（29 條）**：同一句粵／中兩欄，英文同句同譯（例如 #1016/1017、#1019/1020、#1024/1025、#1032/1033 兩條 key 譯文一字不差）。

## 新定譯名（請補 glossary）
| 中文 | 英文 | 備註 |
|---|---|---|
| 三更嬸 | **Auntie Midnight** | 陰間酒館老闆娘；三更＝半夜 |
| 陰間酒館・三更（場景標題） | Underworld Tavern · Midnight | |
| 奈河一杯（酒館木匾） | ONE FOR THE NAIHE | 奈何橋／奈河，"one for the road" 變奏 |
| 抬棺鬼 | **Coffin-Bearer Ghost** | |
| 陰陽通關署 | Yin-Yang Customs Office | |
| 陰司好好系統（結局改名） | 【Netherworld Feel-Good System】 | 對應【Netherworld KPI System】 |
| 福報／「加班是福」匾 | "it's a privilege"／"OVERTIME IS A PRIVILEGE" | 避開 blessed（style 禁宗教詞）；黃總口頭禪清單 #116 同步用 |
| 收到 | **Copy that**（職場）；學生群組 #229 用 "Got it." | #118 黃總場「這次，不收到」＝"Not this time. No 'copy that.'"；#135–136 Bryan "Copy that."／阿福 "You don't have to say 'copy that.' 'Okay' is fine." **其他 part 有「收到」請跟 Copy that** |
| 好（阿福回老闆／組員） | "ok"／"ok."（細楷，似手機訊息） | op_wake／opf_wake 句號梗 |
| 區域經理 | Regional Manager | 龐總職銜 |
| 入職湯 | onboarding soup | |
| 全棧村長 | Full-Stack Village Chief | |
| 陳主任（陳不辦）／何處長／錢總管／Dato' 冥局長／糯婆吳主任 | Director Chan／Director Ho／Controller／Director-General Dato' Ming／Director Ng（Granny Sticky） | 跟 glossary D；吳＝Ng（粵拼） |
| 陰間拆遷及重建辦事處 | OFFICE OF UNDERWORLD DEMOLITION & REDEVELOPMENT | 跟 glossary D |
| 陰間新聞台／主播／記者 | Underworld News／Anchor／Reporter | |
| 遊魂甲乙丙 | Wandering Soul A／B／C（講者標籤） | |
| 槐林分村／甘榜分村 | Pagoda Grove Branch Village／Kampung Branch Village | |
| 學霸（組員叫女主） | genius | 群組語氣 |
| 頭七 | the seventh night | |
| 糯米雞 | lo mai gai—sticky rice chicken | 首次出現帶意譯 |
| 饕餮／犼／酒吞童子 | Taotie／Hou（跟 batch2）／Shuten-doji | |
| 圖鑑名鬼 | 鬼火 Ghost Fire、狐妖 Fox Spirit、白毛殭屍 White-Haired Jiangshi、不化骨 Unrotting Bones、鬼打牆 Ghost Wall、畫皮 Painted Skin、雨女 Ame-onna、蛇精 Snake Spirit、天狗 Tengu、替死鬼 Scapegoat Ghost、骨女 Hone-onna、木乃伊 Mummy、紙紮手機 Paper Phone、陰司快遞員 Underworld Courier、紙紮大屋 Paper Mansion、陰司審批官 Underworld Approvals Officer、投胎辦事處職員 Reincarnation Office Clerk、夜冷村保安／推銷員 Bargain Bin Village Security Guard／Salesman、畢方 Bifang、窮奇 Qiongqi、年獸 Nian Beast、蜃 Shen, the Mirage Clam、魍魎 Wangliang、聶小倩 Nie Xiaoqian、紙紮馬 Paper Horse、落頭民 Luotoumin、鬼揞眼 Eye-Covering Ghost、鬼食泥 Mud-Eating Ghost、拍膊頭鬼 Shoulder-Tap Ghost、搭的士鬼 Taxi-Hailing Ghost、魔神仔 Mo-sin-a、鎌鼬 Kamaitachi、塗壁 Nurikabe、垢嘗 Akaname、枕返 Makuragaeshi、百々目鬼 Dodomeki、雲外鏡 Ungaikyo、人面犬 Jinmenken、牛鬼 Ushi-oni、貓又 Nekomata | 日本妖怪 Hepburn ASCII；中國神獸音譯 |
| counter 敵群名 | 餓鬼坑幫 Hungry Ghost Pit Gang 等 23 個，地名跟 batch1（Boulder Gorge、Shipwreck Beach、Estuary、Coffin Home、Abandoned Rubber Factory、Old Cinema、Car Park、Old Village Well…）；橫死組＝Untimely-Death Crew；頂樓機房＝Rooftop Machine Room（DECISIONS 7） | |
| 工坊 | 紙寮 Paper Hut、破篾棚 Bamboo-Splitting Shed、刨椰寮 Coconut-Grating Hut、膠片房 Rubber Sheet Room、搓繩棚 Rope-Twisting Shed | |
| 雜兵 | 骷髏兵 Skeleton Soldier、橫死新鬼 Untimely-Dead Newbie、紅衣女鬼 Woman in Red、跑腿鬼 Errand Ghost、山精 Hill Spirit、水猴子 Water Monkey、陰差 Underworld Constable、紙馬 Paper Horse | |

沿用 batch1／batch2：Ghostique、Bargain Bin Village、Officer Stamp、Sister Ceiling、Ms. Seen、Lui Chair、Paper Doll Boss、Patched Paper Clothes、Sighing Steamer、Self-Turning Millstone、Mochi、Plain Bun、Nasi Lemak、Kampung Night Road、Rubber Estate、Overworked Ghost Market、Paper Mansion（DECISIONS 11）、Ghost Street Night Market（DECISIONS 13）、Boss Wong／Boss Chan（DECISIONS 10）、Chan Tai Fook。

## 換梗
1. **「落魄村」牌坊掉咗「魄」字**（#285 `story.fb8292ec1c`、#332 `story.7a6135f7a0`）：中文梗＝魄（魂魄）跌咗（呼應魂飛魄散）。英文改成牌上 "ROCKBOTTOM VILLAGE" 跌咗 "ROCK"，剩低 "BOTTOM VILLAGE"——一樣係殘缺招牌，又一樣有「跌到底」意味。女主 #333 "The archway's missing letters." 跟住成立。
2. **金匾錯字 企業家→企業象**（#713/#717/#718/#714/#723）：跟 batch2 已定 **Tycoon → Typhoon**；牛頭 "...Typhoon."。
3. **死而後已**：跟 pilot prologue_sys "until your dying breath"；#116 黃總口頭禪清單用同一說法。
4. **福報**：唔用 blessed（宗教詞），改 privilege（企業講「加班是一種榮幸」嘅語感）。
5. **做鬼要有夢想**（#983）："Dear, every ghost needs a dream~"（做人要有夢想 變奏）。
6. **收到／不收到**：見上表。

## 難處理／請統籌留意
1. **lore 入面有開發備註**（玩家會睇到？）：#404 `story.6b4481389c` Jembalang「原擬 Orang Minyak，因其傳說核心涉性侵犯，已換掉」、#408 `story.e03fdd8957` 犼「（出處待美術出圖前再核對原文）」、#417 `story.1d1b4b5596` 龐總「立繪用老闆原有的圖（定案之前先用暫代圖）」。我照原文譯咗，但呢啲似內部備註，**建議中文組確認係咪要喺正式版刪走**，刪咗英文跟刪。
2. **女主名**：#296 `story.82aaf30920` 白無常讀「陳大福，女，十八歲」——背景資料寫女主叫陳嘉慧，但中文原文用陳大福，英文照原文 "Chan Tai Fook. Female, eighteen."。如屬筆誤請中文組改，英文跟改 Chan Ka Wai。
3. **#896／#897** 兩個標題（著返件衫／穿回衣服）係同一意思嘅粵／中版本，英文都係 "Dressed Again"。
4. **#562** codex SAY_FB.afu 中文欄本身係粵語（「收工？未得，仲有一場。」），照意思譯 "Clock out? Not yet. One more round."
5. **#563** 小紙 fallback 台詞固定叫「少爺」，女主版都會出？如有女主版請程序揀 Miss。
6. **#223** 群組頭像單字「組」→ "G"（Group），請程序組睇吓頭像圈放唔放得落其他字。
7. #757／#758 kpi_nuo_caught 有 m／f 標記（男版「我的包子……」、女版筆記），已各自照譯。
8. 系統句有少數一句兩個 dear（例如 #641、#672 前後兩句各一個），每句仍然最多一個，符合 style。

## 要老闆拍板
- 靈／煞／凡（codex 等級）英文顯示名：建議 Spirit／Fiend／Common（現時 dict_key 照留中文，顯示層要另外對應）。
- 三更嬸 = Auntie Midnight、抬棺鬼 = Coffin-Bearer Ghost（新角色名，屬「提」）。
