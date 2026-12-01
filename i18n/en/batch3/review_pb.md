# 英文第三批 補譯 batch3b 獨立審稿（review_pb）— 2026-12-02

- 範圍：`batch3/in_b.json` 943 條 ↔ `en/batch3/story_pb.json`；逐條睇（講者、男女版、上下文對照 `story_v2.json` 現行檔）。
- 對照：DECISIONS 1–31、glossary v4（H 節）、style v2、CONSOLIDATE.md、story_p1–p4（已審統一）、batch2 quest。
- 備份：`story_pb_before_review.json`；p4 因 D31 連帶改 1 條，另備份 `story_p4_before_review_pb.json`。

## 總評
- 必改 **6 條**（pb 5、p4 1）；建議 **9 條**（未改）；要老闆拍板 **0 項**。
- 整體質素高：笑點大多放句尾，男主／女主版結構對得齊（女主學霸口吻、Miss／Young Master 0 錯配），家鄉話「原句＋(語言: 意思)」格式統一，文言線用仿古英文符合 D31，舊譯照抄一致（同 p1–p4 同一中文原文 0 異譯、同位置 0 異譯）。

## 必改（已改入）
| key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|
| `story.087fc2742e`（Hantu Bonceng lore） | …令「夜晚電單車後座多咗一位」呢個講法街知巷聞；本作據此演繹。 | …known to everyone; this character is based on it. | …known to everyone. | **D31**：「本作據此演繹」屬團隊備註，各語言刪 |
| `story.6ddeae6417`（**p4**，同一 lore 舊底本） | 同上 | 同上 | 同上 | D31 連帶：p4 舊譯同句一齊刪，保持兩批一致（譯者 notes 七-1 亦建議） |
| `story.bbdffbfcbf`（gi_hanturaya_f，阿福女） | 做。複習。 | Yes. I'd revise. | Yes. Studying. | D7 美式：revise 喺美式＝修改文稿；溫書＝study（同 p2 #215、p4 #715/#837 審稿處理）；並修正同小紙問句 "Do you work?" 嘅時態錯配 |
| `story.87c53484bb`（gi_hanturaya_f，Hantu Raya 扮女主） | 做，複習兩遍。 | Yes. I'd revise everything twice. | Yes. Going over everything twice. | 同上；保留「比本人多做一倍」嘅一拍 |
| `story.6c876c7e11`（gi_galah 男主專用） | （嚇得整個人彈起來）……這根竹子會說話。 | (Jumps out of their skin) ...This bamboo talks. | (Jumps out of his skin) ...This bamboo talks. | 男主專用句（只喺 gi_galah），用 their 唔自然；中性寫法只係男女共用句先需要 |
| `story.1ea21f364d`（join_nw_paakbok／_f，小紙） | 他已經去拍第七個了。他說：歡迎他自己加入。 | He's already off tapping his seventh. He says: welcome to himself, for joining. | He's already off tapping his seventh. He says he's welcoming himself aboard. | 原譯似機翻（welcome to himself, for joining）；改成自然英文，梗不變 |

## 建議（未改，譯者／統籌參考）
1. `story.87062679e8` 夜叉「何人敢過此橋？」→ "Who durst cross this bridge?"：durst 係 dare 嘅過去式，現在式仿古應寫 "Who dareth cross this bridge?"（或 "Who dares…"，但會同括號意思重複）。唔影響理解。
2. `story.202d156f32` Genderuwo 開場「椰子自己從樹頂飛下來」：遊戲現行檔係「個椰自己由樹頂飛返落嚟」＝同一個椰被掟返落嚟；譯 "another comes flying down" 少咗「飛返」。可改 "…the coconut comes flying right back down from the treetop—missing the Village Chief's head by an inch."（男女共用句，無代詞問題）。
3. `story.f7bba43132` 般若 "(Japanese: Why does only he get one!)" → "(Japanese: Why does he get one and not me?!)" 較順。
4. `story.afd6617ee2` 女版 Vetala「你一定念過」→ "you must have been a student" 同男版 "you must have done it" 唔對稱；可改 "you must have done plenty."
5. `story.5aff3eb685`（男女共用）「為什麼今天這麼重？」→ "Why am I so heavy today?" 女主版易讀成體重梗；可改 "Why's everything so heavy today?"
6. `story.59ad13e774` 聶小倩 "Pray, will anyone…"、`story.1178f1e948` 畫皮 "Pray, grant me…"：pray 喺仿古英文＝please，冇宗教義；如想完全避開 style §4 宗教詞，可改 "Prithee"／"I beseech you"。
7. `story.595828d601` 趕屍匠 "stand aside— One, two, three..."、`story.61126e9983` 笑死鬼 "Hahahaha— sorry"：style §6 破折號無空格，可改 "aside—one, two, three..."、"Hahahaha—sorry"。（破折號後接括號舞台指示嘅幾條唔使改。）
8. `story.dfdd42345a`（gag）"bench" vs `story.a7f0658694`／`d2f56651ee` "chair"：原文本身櫈／椅子兩樣，英文可統一 "chair"（或 "stool"）。
9. 譯者 notes 第四節新定寫法（NEW MEMBER JOINED、Workplace translation、Ancient-to-modern、language pack、join clip、corpse driver 小寫、This king 等）建議統籌補入 glossary H 節；講者標籤（Taxi Driver Ghost、Sedan Bearer Ghost、Sublandlord、Sold Ghost、???）交程序組。

## 要老闆拍板
- 無。（譯者 notes 七-1 Bonceng 已按 D31 處理；七-2 文言線仿古英文符合 D31「仿古英文＋括號意思」；七-3 聶小倩稱號沿用舊譯，意思吻合。）

## 核對（改後重跑）
- `check_story_pb.py`：943＝943，錯誤 0（漏 0、空 0、多出 0；%s/%d、{x}、[標籤]、\n、括號逐條一致；CJK／非 ASCII 殘留 0）；提示 6＝已白名單雙層括號／Kapre 刪品牌備註。
- `check_p4.py`（p4 改 1 條後）：1059＝1059，錯誤 0。
- 補充掃描：同一中文原文 vs p1–p4 異譯 0；同一遊戲位置 vs p1–p4 異譯 0；fem 句（大小姐→少爺）同男版譯文（Miss→Young Master）逐條一致 0 差；女主專用句 Young Master 0、男主專用句 Miss 0；男女共用旁白無 he/she 指阿福；阿福台詞驚嘆號 0；有「親」嘅系統句 dear 各 1、冇「親」嘅 0；收到＝Copy that ×3；Mae Nak 青檸線全 lime，旱魃「冰檸檬茶」非長臂梗用 lemon（D18 正確）；revise 殘留 0；Noted／Got it／blessed／bro／queue／rubbish／takeaway 0。
