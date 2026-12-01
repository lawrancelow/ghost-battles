# 英文第四批 part 2 獨立審稿（review_p2）— 2026-12-02

範圍：`batch4/in_2.json` 1147 條（bonds_data：BOND_FEUDS 18 組＋BOND_RECRUIT；chatter_data：arch.egui 8 種性格、arch.shuigui[0–4]），逐條對照繁中／粵語、講者（含 feud A／B 實際係邊隻鬼、R 輪替應答者）、DECISIONS 1–32、glossary v4、batch1／batch2／batch3 叫法、batch4 其他 part。

備份：`chatter_p2_before_review.json`；工作檔備份 `work_p2/_review_bak/c01–c07.py`。改動已同步寫入 `work_p2/c0*.py`（由 build.py 重建，結果同直接改一致）。

## 總評
- 必改 **38 條**（10 類問題）；建議 **8 項**（未改）；要老闆拍板 **0 項**。
- 整體質素高：口吻、笑點、換梗大致到位，雙模式（粵／中）行一致，{N} 全用 they，Bro 只畀 Bryan，餓鬼王「細過針」照底本，中暑鬼凍檸茶用 lemon（D18）正確。主要問題係兩條 DECISIONS 32 未跟（唐伯、米其林）同建築專名大小寫／叫法未跟 batch1 同其他 part。

## 必改（已改入 chatter_p2.json）

| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 1 | chatter.48e70dcd0d | 有，街口賣糖水的唐伯。 | Yes. Old Uncle Tang, who sells sweet soup at the end of the street. | Yes. Uncle Tong—same surname, Cantonese spelling. He sells sweet soup at the end of the street. | D32：唐伯＝Uncle Tong（part 4 已用）。白骨精問「姓唐」，加半句說明 Tong＝Tang 粵拼，保住唐僧梗（style §3 不加括號、台詞內講清） |
| 2 | chatter.2a1c83548b | 米其林三星？陰間沒有。我自己發… | Michelin stars? Not down here. So I hand out my own… | Three stars from some fancy food guide? Not down here. So I hand out my own: one star means "edible," three stars means "is there more?" | D32：唔用真 Michelin。又因遊戲內有「冥其林指南／Michelgrim Guide」（part 1），唔可以寫「陰間冇 Michelgrim」，故改泛稱 |
| 3 | chatter.e606a22117 | 唧唧唧唧唧唧唧唧唧唧！ | Chirrup-chirrup-chirrup-chirrup-chirrup! | Chirp chirp chirp chirp chirp chirp chirp chirp chirp chirp! | 同場 lines[0]（part 1）同所有 Pelesit 句都係 "Chirp chirp!"；統一擬聲，十個唧對十個 chirp（譯者筆記交統籌第 2 項，已處理） |
| 4 | chatter.368a747cf4 | 我在想這個紅包袋多少錢… | …this red envelope cost… | …this red packet cost… | 同場上一句 #774 用 red packet；batch3、part 5 亦一律 red packet |
| 5 | chatter.76df5486eb | 他在 buffet，我就在 buffet。 | Wherever there's a buffet he's at, I'm at that buffet. | If he's at a buffet, I'm at that buffet. | 原句語序生硬、讀唔順 |
| 6–7 | chatter.af1ccc8461／22e62731cf（粵／中） | 他在廁所，我也要在廁所門口等著／守著。 | Wherever he's in the bathroom, I'm waiting outside the bathroom door. | If he's in the bathroom, I'm waiting right outside the door. | 同上；兩模式同步 |
| 8 | chatter.4f92dd8b1a | 你好陳先生，你生前信用卡還欠四千二 | Your credit card from when you were alive still owes four thousand two hundred | Hello, Mr. Chan. You still owe four thousand two hundred on the credit card you had when you were alive | 「信用卡欠錢」英文要人做主語，原譯唔自然（群組訊息格式，照舊無句號） |
| 9–22 | 14 條（見下） | 包子鋪 | bun shop | **Bun Shop** | batch1 建築名 Bun Shop、batch2 任務、batch4 part 1／3／4／5／6 共 41 處都大寫；本 part 14 處小寫 |
| 23–33 | 11 條（見下） | 香蕉園（村內 Pontianak 地盤） | banana grove | **Banana Plantation** | batch1 建築名 Banana Plantation，batch3 p1、batch4 p3／p6 跟用；「in a banana grove」改 "in the Banana Plantation" |
| 34–36 | chatter.3ef0071f02、6f2504583c、4e6c0b42d7 | 棺材鋪 | coffin shop | **Coffin Shop** | batch1 建築名；batch4 p3／p4／p6 大寫 |
| 37–38 | chatter.0c5bfc4d81、a202b1e402 | 伐木場 | lumber yard | **Lumber Yard** | batch1 建築名；batch4 p3／p5 大寫 |

Bun Shop 14 條：06f69b2d64、14294002f4、dfaf4579b1（孟婆入村；順手跟 batch3 女主版 fem.8c26fafc33 句式統一為 "Young man, starting today this old woman is helping out at the Bun Shop. Anything you don't know, ask me."）、32a9705c41、e0b93b5329、ca10e7d74e、73395ca512、cdf65d0222、943d0f44ce、6f446257f0、67fa2729fb、cb650821d3、bdeaec36be、6a1bdd958f。

Banana Plantation 11 條：970378bbaf、becc2e43ce、51f9a9dccd、99b49cd4c2、e935356d1c、2caec24c41、f2f503bcb5、98498930b7、057c0047c6、4e47b0af0a、972f0636cb。

## 建議（未改，留畀譯者／統籌）
1. **chatter.0fcdef1b1f／003c72d732**（起碼有帳可算）"At least the numbers add up." 意思偏咗（add up＝對得上），可改 "At least there's a tally."／"At least it's a number."。
2. **chatter.47131011c1**（米很貴，所以不用花錢買別的）譯成 "can't afford" 變咗合理邏輯，原句係歪理笑位；可改 "Rice is expensive, so I never need money for anything else."。
3. **chatter.b6c7850b47** "set … as the group photo"：通訊 app 慣用 "group icon"，同 feud 10 嘅「大合照 group photo」亦避撞。
4. **chatter.88b4ed3578**（已讀）"Orang Bunian has seen this" → 系統訊息式 "Seen by Orang Bunian"。
5. **chatter.1b74a154e0／beb161421f**（Mae Nak 老公 OT）英文 "OT" 美國讀者都明，但 "working overtime"／"way too much overtime" 更自然；屬風格，唔改都得。
6. **chatter.6632d9648f**（feud 4 united[1] 粵版）"I don't even have a salary." 同中版（共用 s1.x 嘅 key，"I don't have a salary."）多咗 even。因中版 key 喺同一 feud 出現兩次，粵版加 even 正好避開重複，保留。
7. 糯米田 sticky rice paddy（batch1 名 Sticky Rice Paddy）、夜市 night market（batch1 Night Market）全庫大細楷混用，本 part 跟多數小寫；建議統籌合併時一次過定規則（建築／地點名做專名時大寫）。part 6 仍有 1 處 "banana grove"，合併時跟 Banana Plantation。
8. notes_p2.md「唐伯＝Old Uncle Tang」已過時（D32＝Uncle Tong），以本審稿為準。

## 譯者「拿不準」項處理（按 DECISIONS，唔使交老闆）
1. 河童 #817「初次見面，請多多指教」：底本係中文，冇日文原句，D31 唔適用；照現譯（刻意生硬嘅日式禮貌係笑位），唔改。
2. Pelesit #860：已同 part 1 "Chirp chirp!" 對齊（必改 #3）。
3. recruit 缺行（kuchisake／vetala／hannya lines[2] 等）：查遊戲現行檔 `data/nat/bonds_data.json`，缺行係其他 part 或共用 key，上下文接得上，無問題。
4. 小紙入村 #983「少爺」：batch3 已有女主版 fem key（筆記分類版），男主版 Young Master 正確。孟婆入村同理（fem.8c26fafc33＝Young lady），男主版 "Young man" 正確。

## 抽查講者／代名詞（全部無誤）
用現行 bonds_data.json 對 18 組 feud 嘅 end.friends／rivals／united 講者逐格核對：天花姐（her）、Vetala、Hanba（she）、龐總摸腰（多出嘅骨係佢）、Bryan 講 Bros 嘅行全部確係 Bryan、撐死鬼叫 Bryan 用 Brother（D27）等均正確。

## 核對（改後重跑）
- `python3 -I check_p2.py`：entries 1147、errors 0。
- key 次序同輸入一致；0 漏、0 空；{N} 佔位符逐條一致；非 ASCII 只有 — · ~。
- 改動 38 條＝before_review 對比 38 個 key，冇誤改其他條。
- 禁用詞掃描：queue／rubbish／takeaway／colour／grey／blessed／Noted／Michelin／Old Uncle Tang＝0；Bro 只出現喺 Bryan 行。
