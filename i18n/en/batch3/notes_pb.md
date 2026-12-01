# 英文第三批 補譯 batch3b 譯註（notes_pb）— 2026-12-02

- 輸入：`batch3/in_b.json`（943 條）；輸出：`en/batch3/story_pb.json`（943 條，key 次序同輸入）。
- 工作檔：`en/batch3/_work_pb/`（c01–c10 分段譯稿、`ctx.py` 上下文工具、`merge.py` 合併）。
- 核對腳本：`en/batch3/check_story_pb.py`（由 check_story_p2.py 改路徑；〔〕計作括號）。
- 已讀：DECISIONS 1–30、REVIEW_BRIEF_b1、style.md、glossary v4（H 節）、CONSOLIDATE.md、batch1 名稱、batch2 quest、story_p1–p4。

## 一、核對結果
- 條數 943＝943；漏譯 0、空值 0、多出 key 0。
- %s／%d、{x}、[標籤]、\n：逐條一致（本批原文冇佔位符）。
- CJK／全形殘留 0；非 ASCII 只有 — · ~（字型已確認有）。
- 括號差 6 條，全部人手核對、已加白名單：
  - 〔（…）〕雙層括號英文併成一層：牛鬼 `story.77a64dad7c`、塗壁 `story.3d0fe27de3`、紙紮跑車 `story.9dc53a862e`、木乃伊 `story.811bf92654`、Teke Teke `story.88bade2b00`。
  - Kapre lore `story.91154f36bf`：「（本作不畫任何品牌）」按 D30 刪（同 p 舊譯一致）。
- 自查：Ah Fook 台詞冇感嘆號；fem 場景小紙一律 Miss、男主場景一律 Young Master；男女共用旁白冇用 he/she 指阿福（例：Genderuwo 開場改寫成「missing the Village Chief's head」、竹篙鬼「the neck locks」）；勿用詞（Noted、Got it、blessed、bro、queue、rubbish、takeaway 等）＝0。

## 二、做法同一致性
- 男女版：先譯男主場景，再對照譯女主 *_f；共用句只譯一次（同一 key），女主只改差異句。女主阿福用學霸口吻（數字、邏輯、「根據／按規矩／照你算法」），例：「By your own count, your win rate is zero.」「Probability-wise, you can flip till dawn and it's still fifty-fifty.」
- 已有舊譯（底本更新但意思同）一律照抄舊譯，唔另譯：Mae Nak 凍青檸茶 5 句、河口蕉園開攤、Kapre 稱號／trait／lore／技能、聶小倩 trait、鎌鼬 lore、塗壁 trait／lore、垢嘗 trait、牛鬼 trait、Hantu Bonceng lore、Pelesit 支線開場（跟 batch2 `quest.8b9e7efbc7`）。
- 鬼名跟 batch2 quest／glossary：Scaredy Ghost、Klutz Ghost、Chain-Smoker Ghost、Drunk Ghost、Hanged Ghost、Yaksha、Hanba（名欄用短版）、Millstone Ghost（推磨鬼，跟 batch2）、Tiger's Thrall、Broke Ghost、Debt-Collector Ghost、Cheapskate Ghost、White Bone Demon、Ghost Bride；竹篙鬼場景標題 `story.ee2e616d5f`＝**Hantu Galah**（跟 p4「I'm Hantu Galah, the pole ghost」）。
- 收到＝Copy that（Hantu Raya、煙鬼）；親＝dear＋~；陰間酒館＝Underworld Tavern；義莊＝Coffin Home；衣箱＝Wardrobe；化寶爐＝joss furnace；嚇人訓練班＝Scare School；禾稈坡＝Straw Slope；斷橋渡口＝Broken Bridge Crossing；古道＝Old Road；紙紮大屋＝Paper Mansion；冷氣＝aircon；「哦」＝"k."；蜃「不包產權」＝Title deed not included（跟 p3）；輝記限量版 1/1。

## 三、內部鍵（dict_key，照原文留中文）— 6 條
`story.6c07b5b95a` 賭鬼、`story.3833a7e51d` 討債鬼、`story.89977234be` 無頭鬼、`story.f160d5667e` 白骨精、`story.4d79abe875` 山魈、`story.edf7c7910b` 推磨鬼（core.json GHOSTS.*.name）。顯示名建議程序組對應：Gambler Ghost、Debt-Collector Ghost、Headless Ghost、White Bone Demon、Shanxiao、Millstone Ghost。
- 冇 internal_cmp、冇 concat_fragment。

## 四、新定寫法（建議補 glossary H 節）
| 中文 | 英文 | 備註 |
|---|---|---|
| 職場翻譯（系統口頭禪，名鬼招募場景） | **Workplace translation:** "…" | 全批統一 |
| 古翻今（系統） | **Ancient-to-modern** | |
| 語言包 | **language pack**（陰間標準語言包＝Underworld Standard Language Pack；試用版＝Trial Version） | |
| 新成員加入（加入畫面字幕） | **NEW MEMBER JOINED** | 枕返倒轉梗寫 "DENIOJ REBMEM WEN"；冒失鬼「加」字＝"JOINED"。**程序組**：加入畫面如有英文橫額字，請用同一句 |
| 加入片段 | join clip | |
| 生人迴避（趕屍） | Living folk, stand aside | 趕屍匠全句：Dead folk on the road, living folk stand aside— |
| 趕屍匠（台詞內） | corpse driver（小寫） | 顯示名仍係 Corpse Driver |
| 本王（餓鬼王自稱） | This king（第三人稱） | 對應老殭 this official |
| 東主有喜（跌打招牌） | CLOSED FOR A HAPPY OCCASION | 對 glossary「東主有事＝Closed for personal reasons」 |
| 跌打館 | bone-setter's clinic | |
| 冥婚合約／婚書 | Ghost Marriage Contract／Marriage Certificate | |
| 被嚇體驗官 | Scare Experience Tester | |
| 冥幣分期 | Hell Money Installment Plan | |
| 十連開 | 10x Pull | 抽卡用語 |
| PTPTN 學貸 | your PTPTN student loan | 大馬國家高教貸款，保留藉此介紹文化 |
| SPM 馬來文 A+ | an A+ in SPM Malay | 大馬中學會考 |
| 湯圓 | sweet rice ball | |
| 簸箕 | winnowing basket | |
| 花轎／轎夫鬼 | bridal sedan chair／(sedan) bearers | |
| 二房東 | （講者）Sublandlord；梗：I'll subdivide it for you | 劏房梗 |
| 長度 | 十丈＝a hundred feet；兩丈＝twenty feet（跟舊譯）；兩吋／一吋照 inch；十二公分照 centimeters | |

講者標籤（唔喺本批輸入，但英文版要有）建議：的士司機鬼 Taxi Driver Ghost、轎夫鬼 Sedan Bearer Ghost、二房東 Sublandlord、被賣鬼 Sold Ghost、？？？ ???。

## 五、家鄉話台詞（鬼第一次出場）格式
- 原則照老闆定：原文照留＋意思。英文版格式統一為：**原文（非拉丁字母轉羅馬字）＋空格＋(語言: 英文意思)**；中文〔〕在英文一律寫 ( )（字型冇〔〕，join_view 只會把全形（）變灰字，ASCII ( ) 由程序組同舞台指示一齊處理）。
- 羅馬字：日文 Hepburn 去長音符（Hottoite kure、Ashimoto, terashimasho ka?）；泰文 RTGS（Hio mai?、Bin dai na!、Phi Mak kha、Kho nang paep nueng na）；印地語（Ek paheli suno、Main aa gayi!）；韓文 RR（Geum nawara, ttukttak!）；台語白話字去調號（Lai, tsiah ke-thui!）——字型冇 ō é 等字母，見 style §6。
- 馬來／印尼／菲律賓／德／愛爾蘭／爪哇文本身係拉丁字母，照原文。語言標籤：菲律賓語＝Filipino；愛爾蘭語＝Irish；台語＝Taiwanese Hokkien。
- **文言／明清白話／話本白話**（夜叉、山魈、白骨精、鬼新娘、倀鬼、推磨鬼、落頭民、聶小倩、窮奇、畢方、旱魃等）：英文冇辦法「照留中文」（CJK＝0 規定），改用**仿古英文**（thou／ye／durst／-eth）表示古語，括號跟中文〔〕一樣放現代意思，例：「Who durst cross this bridge? (Classical Chinese: Who dares cross this bridge?)」。系統「古翻今」梗照常成立。
- 旱魃《詩經》「赫赫炎炎，云我無所」：唔加括號（原文冇〔〕），仿古英文 "Fierce the heat and blazing; nowhere is there place for me."，之後系統每分鐘一個字慢慢「翻」成白話，梗不變。

## 六、換梗／難處理
1. **Genderuwo 外包鏈**：原文「外包給馬來語供應商，再外包給中文供應商」→ 英文改「…to a Malay vendor, who has outsourced it to an **English** vendor」，因為英文版玩家睇到嘅係英文字幕，梗（層層外包、慢）不變。
2. **枕返**：「入加員成新」倒寫 → "DENIOJ REBMEM WEN"（英文橫額字母倒寫）。
3. **鬼食泥**（粵語「講鬼食泥」＝語無倫次）：英文寫成冇內容嘅填充詞串 "here, like, just, you know, all that, you get me..."，系統「原文本身沒有意思」照譯。
4. **鬼揞眼**（粵語＝明明喺面前都搵唔到）：照字面演出（雙手遮住阿福眼）＋「Your keys are on the table」補梗，英文玩家睇得明。
5. **裂口女五星**：★ 唔喺已確認字型字元內，改寫 "five stars"。
6. **前女友鬼「哦」**：跟 glossary 用 "k."。男版「你連系統都這樣對待？」＝You treat even the System like this?；女版「你連系統都不理？」＝You ignore even the System?
7. **夜叉二十種語言**：最後一句「……不准過。」英文已經講過 "No passing"，改用 "...None shall pass." 收尾（古語感、唔重複）。
8. **Hantu Raya 女版**「做。複習。」＝"Yes. I'd revise." /「做，複習兩遍」＝"Yes. I'd revise everything twice."（男版加班梗對應換成溫書）。
9. **Jenglot 馬來 vs 印尼**：照直譯，系統解釋「像兩兄弟，很多字一樣，不過不是同一種語言」保留（介紹文化）。
10. **吊死鬼**：溫情位照 style §1 收、句子短；舞台指示「沒有問他為什麼在這裡，只是坐下來」男女共用，英文用無主語分詞句避免性別代詞。
11. **鬼新娘**「古式吉祥話」標籤寫 Old-style wedding greeting（避開 blessing，style §4 宗教詞）。

## 七、交統籌／拍板（均唔阻上線，按現稿可用）
1. **Hantu Bonceng lore「本作據此演繹」**：舊譯（p 系列，已審）譯成 "this character is based on it"，本批照跟以保持一致。若統籌認為屬 D30「本作如實註明」同類開發備註，請連舊譯一齊刪（英文刪 "; this character is based on it" 即可）。
2. **家鄉話格式**（第五節）：文言線用仿古英文係本批新做法，p1–p4 未有同類句可對照；如統籌／老闆想統一改成「拼音＋括號意思」，可再改（約 20 句）。
3. **聶小倩稱號「朽骨想遷葬」**：沿用舊英文 "Bones Awaiting Reburial"（意思吻合，老闆已定中文），未另改。
