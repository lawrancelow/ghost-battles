# 英文第四批 跨 part 統一記錄（CONSOLIDATE）— 2026-12-02

範圍：`en/batch4/chatter_p1–p6.json`（6008 條），對照並按需要改動第三批 `en/batch3/story_p1–p4.json`、`story_pb.json`、第二批 `en/batch2/quest.json`；對照 batch1 names_ghost／names_item、DECISIONS 1–32、glossary v4、review_p1–p6「交統籌／建議」、notes_p1–p6 新定譯名。

- 備份：第四批 `chatter_pX_before_consolidate.json`；第三批 `story_pX_before_b4consolidate.json`、`story_pb_before_b4consolidate.json`（第三批原有 `_before_consolidate` 係上一輪，冇覆蓋）；第二批 `quest_before_b4consolidate.json`；`en/glossary_before_b4consolidate.md`、`en/style_before_b4consolidate.md`。
- 改動腳本：`_consol/apply.py`（每次由備份重做，可重跑）；完整 diff：`_consol/changes.json`；核對：`_consol/verify.py`；查詞工具：`_consol/g.py`、`_consol/load.py`。
- 冇重跑任何譯者 build／merge 腳本。注意：各 part 工作檔（work_pX）**未同步**本輪改動，之後如重跑 build 會蓋走，請以 json 為準。

## 總結
- 改動 **177 條**：第四批 117（p1 15、p2 22、p3 29、p4 25、p5 0、p6 26）；第三批 53（p1 21、p2 4、p3 12、p4 11、pb 5）；第二批 7。
- 全部 12 個檔：條數不變、key 次序不變、**0 空**、佔位符（%s/%d、{x}、[標籤]、\n）逐條同改前一致、新增非 ASCII 字元 0。
- 各 part 核對腳本重跑：batch4 p1–p6、batch3 p1–p4／pb、batch2 **錯誤全部 0**；提示同改前一樣（p3 兩句老學究偏長、p6 premises 誤報、batch3 括號白名單、batch2 拼接位尾隨空格），冇新增。
- 同一中文原文跨 part 異譯：key 由 zh 雜湊出，所以同字原文全庫只有一條；另用「去標點／語氣詞」近似比對掃出 21 組近似句，逐組睇過：除 Banana Plantation 大小寫、Pelesit 連字號兩組已改，其餘係唔同場景／唔同講者嘅短句（「你說什麼？」「你怎麼知道？」等），按語境各譯屬正常，唔改。
- 要老闆拍板：**0 項**。

## 統籌清單落實
| 項目 | 結果 |
|---|---|
| Pontianak 笑聲 Hee hee hee | batch3 p4 `fem.00dbed631e`、`fem.f6de9f20bb` Ho ho ho → Hee hee hee。全庫 "Ho ho"＝0（Director Ho 唔計） |
| 黑無常暱稱 Inky → Impy | p4 審稿已改（chatter.b58ee34255／57c1ee4d9c）；全庫 Inky／Blackie／Whitey＝0；glossary 標 Inky 勿用 |
| 黑白無常互稱 Old Black／Old White | p1、p3、p4、p6 已全部係 Old Black／Old White。另 p6 raid 黑白無常台詞嘅講者標註（白）（黑）19 條由 "(White)"／"(Black)" 改 **(White Impermanence)／(Black Impermanence)**，舞台指示「一白一黑」改 "One in white, one in black"——避免單獨 Black／White 被讀成膚色（D32 精神） |
| 唐伯＝Uncle Tong | p2、p4 已係；全庫 Uncle Tang／Old Uncle Tang＝0（notes_p2 舊寫法作廢，glossary 已標） |
| banana grove → Banana Plantation | p6 `chatter.f8aadbefd0` 最後一處 banana grove 改；p3 兩處細楷 banana plantation 大寫；batch2 筆記頁標題大寫。**注意**：batch1 有兩個唔同地方——香蕉園＝Banana Plantation（村內 Pontianak 地盤）、蕉園＝Banana Grove（資源區 A／河口蕉園 Estuary Banana Grove 地圖）。第三批 p3 嘅「蕉園」係後者，所以保留 Banana Grove，只係改大寫（4 條）。全庫 "banana grove" 細楷＝0 |
| 建築名跟 batch1 | Bun Shop、Coffin Shop、Lumber Yard、Warehouse、Sticky Rice Paddy、Banana Plantation、Joss Furnace、Coconut-Grating Hut 作村內建築專名時一律大寫（見下「大細楷規則」） |
| 糯米田、夜市大細楷規則 | 定規則：建築／遊戲地名作專名時大寫，泛指先細楷。糯米田 21 條→Sticky Rice Paddy；遊戲內夜市 12 條→Night Market（「以前這裡也有夜市」泛指保留細楷）。規則寫入 glossary §I1 |
| 「年輕人」Young man → Young one | 全庫 24 條改 Young one（包括第三批孟婆、窯工鬼、雜貨店伯、婆婆鬼、漁夫鬼、天花姐、Hantu Galah、白骨精，同第二批酒鬼）；小鬼「你叫我年輕人？」同 toast 一齊改 "young one"。剩 2 條 "a young man" 係第三人稱講某個明確男性（孟婆 skit 嘅男客、股票 standup「他說」），唔係稱呼，保留 |
| 倀鬼「擦鞋」＝bootlicker | p4 `chatter.9aaea9177f`：I'm a world-class bootlicker. I used to polish the tiger's claws. Now I polish Boss Pong's shoes. |
| Michelgrim | 指南名 Michelgrim Guide、稱號 Michelgrim Starred（p1）；讚語「陰間米其林」由 "Underworld Michelgrim Guide" 收成 "the Michelgrim Guide"（同指南名一致）；講陽間真米其林嗰句（p2 `chatter.2a1c83548b`）已係泛稱 "Three stars from some fancy food guide"。全庫 Michelin＝0 |
| glossary 第四批新節 | glossary v5 新增 §I（I1 建築地點大小寫規則＋地名、I2 人物稱呼、I3 系統梗物品），已廢譯法列「勿用」；B 表化寶爐改「村內建築 Joss Furnace／泛指 joss furnace」 |
| style.md 自稱表 | style v3 新增 §9 自稱／稱呼表（系統、小紙、老殭、孟婆、老學究、殭屍兵、長輩、黑白無常、Bryan、餓鬼王、倀鬼、Hantu Raya、輝哥、冼小姐、龐總、黃總、白骨精、新鬼 they） |

## 其他跨 part 統一（review 交統籌／腳本掃出）
- **大細楷規則**（glossary §I1）：倉庫 58 條→Warehouse（排除郵局倉庫 2 條、泛指「擴倉」1 條）；化寶爐 8 條→Joss Furnace（排除地府銀行「化寶爐手續費」泛指、向外國鬼解釋「這裡是化寶爐」概念句）；殭屍兵 9 條→Jiangshi Soldier（p3 審稿建議 2）；棺材鋪 1、包子鋪 2 條大寫；女主版 fem 村長句 2 條 Village Chief（跟男主版）。
- 保安阿伯＝Security Uncle：p6 `chatter.16ab679b24`（國語版，粵語版審稿已改）＋第三批 fem 同句 2 條。
- 刨椰寮：batch3 p3 `story.3b2a6b6c08` coconut-grating shack → Coconut-Grating Hut。
- 白無常帽錯印梗「一見就收」：p1 Collected → **Reaped at First Sight**（跟 p3）。
- Pelesit：p6 "Chirp-chirp-chirp-chirp!" → "Chirp chirp chirp chirp!"（全庫寫法）。
- 紙紮車牌：p4 兩條 "paper driving test" → "paper-car license"（p4 審稿建議 4：避免同下一句 written test 撞）。
- review 其他「建議」（非跨 part 嘅用字微調，例如 p1 holiday→day off、p5 Mae Nak won't let go 等）屬單 part 風格，本輪唔郁，留畀各 part 譯者日後處理。

## 核對過、唔使改
- Bro：全庫只出現喺 Bryan 行（p2 feud／p6 PRES Bryan 嘲諷／batch3 Bryan）同 batch3 "gym bro" 形容詞；Dude／Yo 已用喺衝浪水鬼、投資殭屍、DJ 遊魂。
- Copy that、privilege、Long-Arm Iced Lime Tea／普通 iced lemon tea、Ms. Sinn、Boss Wong／Boss Pong、Presence／Fade-Out Processing、{N}＝they：全庫一致。
- 跨 part 對白銜接（notes_p3 §6）：gen[14]（p5 "We won! Extra dishes tonight!"→p3 "Extra what?"）、feud upside（p2 "My back."）、height rivals（p6 "Look up."／p3 "Look down."）、diva friends（p2 husband 問句→p3 "Tomorrow. Yours?"）、bones rivals 全部接得上。
- 冥街夜市＝Ghost Street Night Market、冥街＝Ghost Street、過勞鬼市集＝Overworked Ghost Market、紙紮大屋＝Paper Mansion：全庫一致（泛指港式紙紮祭品「paper mansions」細楷屬正常）。

## 交中文組／程序組（唔使老闆拍板）
1. **work_pX 工作檔未同步**：本輪改動只寫入 json；之後任何 part 唔好重跑 build.py／merge.py，否則會蓋走（審稿同統籌改動）。
2. **女主模式**：PRES_TXT 小紙台詞寫死「少爺」（英文 Young Master），同 chatter 紙紮管家句 12 條：程序組英文版要做 Young Master → Miss 替換（D30）；主角改名 Ah Fook／Brother Fook 替換。
3. **一 key 多用**（notes_p6 §4）：「好」（稀有度 Good＋名字碎片）、「關」（姓 Kwan＋設定開關 Off）要拆 key；「美」「陳」「何」頭像單字另給英文字母；酒館名字拼接「阿」+名要加空格、{g} 句尾中文句號程序改 ". "。
4. **dict_key／internal_cmp** 照留中文（孟婆、小紙、旁白、冼小姐、晨、夜、寄件人、主旨、內文、系統、王、藍、紫）：顯示層程序組映射（Meng Po、Paige、Narrator、Ms. Sinn、From、Subject、SYSTEM、Wong）。
5. **影響力**（p6 raid.1 "influence"）：UI 批定咗「影響力」英文名後要跟（建議 Influence）。
6. **旱魃性別**：第四批跟現行檔 bonds_data（她）；chatter_data named 旱魃句 [0]「他」[1]「她」英文暫用 him（跟 batch3）。中文組定性別後英文跟改，屬機械改動。
7. 鬼宅：glossary A 定 the haunted house（細楷，刻意平凡），batch1／batch2 UI 名 Haunted House 大寫——兩者並存係設計，唔使改。

## 改動明細（177 條）
| 批／part | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
