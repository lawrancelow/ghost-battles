# 第七批：第一、二批增量補譯（統籌 2026-12-02）

12-02 重抽原文後，quest +4、names_item +69、names_ghost +11 條係舊譯冇覆蓋嘅（新貨品／攤位名、名鬼技能天賦名、軍團鬼稱號等；有啲係舊句改字，例如「冇→沒」「青檸」）。共 84 條，輸入 `batch7/in_delta.json`（每條有 key、cat、zh_hant、yue、refs、flags、zh_hans_draft）。

## 讀
DECISIONS_20261201.md（34 條，最高權威）、`<語言>/glossary.md`、`<語言>/style.md`（如有）、`<語言>/batch1/names_item.json`、`names_ghost.json`、`<語言>/batch2/quest.json`、第三至六批相關譯文（鬼名、技能、市集貨品）。

## 做
1. 每條先搵舊譯有冇近似原文（只係改字）→ 沿用舊譯並按新原文微調；冇就新譯。
2. 攤位名＝貨品名＋「攤」：要同貨品譯名一致（例如 Duckson 紙紮吹風機 ↔ Duckson 紙紮吹風機攤）；品牌諧音（Duckson、Neckflip、Lui Char、Tehlah）保留英文品牌，日韓可加片假名／諧音但要全批一致；冥街夜市相關名按 DECISIONS 13。
3. 名鬼技能／天賦名（skills2.json PERK/SUB）要同該名鬼喺第三至六批嘅譯名、民俗出處一致（Mae Nak、Kuchisake-onna、Nopperabō、Vetala、Kappa、Phi Am、Bunian、Toyol 等用最廣為人知寫法）；短、有梗。
4. 名鬼稱號（title）係一句搞笑副題，保留笑位。
5. 青檸＝lime（DECISIONS 18）。簡中：按 DECISIONS 2–4、19、23（檔／攤跟原文，code-mixing 轉普通話）。
6. 唔好改其他批檔案。

## 輸出
- `<語言>/batch7/delta.json`：`{key: 譯文}`，84 條齊、0 空。
- `<語言>/batch7/notes.md`（中文）：沿用邊條舊譯、新定譯名（要入 glossary 嘅）、交統籌事項。
中文回覆統籌：條數、新定譯名、有冇要老闆拍板（盡量 0）。唔好用 Fable，唔好 git commit。
