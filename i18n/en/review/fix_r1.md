# 英文 pilot：r1 改稿記錄（fix_r1）— 2026-11-30

- 依據：review/review_r1.md（7/10，有條件通過），以及統籌的 5 條指示
- 備份：v1 原稿在 /tmp/en_pilot_v1_bak/
- 改後版本：pilot/*.md v2、glossary.md v2、style.md v2

## 1. P0（10 條，全部改了）

| # | 場／句 | 改前 | 改後 |
|---|---|---|---|
| P0-1 | prologue_sys #3 | Which means no dying breath, which means no clocking out, dear! … Finish and earn good reviews~ | And you've already had yours, dear! So nothing can stop you now~ … Complete it for good reviews~ |
| P0-2 | joss_reopen #5 | green smoke bursts out with a WHOOMPH | a plume of blue-grey smoke bursts out with a WHOOMPH |
| P0-2 | joss_reopen_f #5 | green smoke bursts out. | a plume of blue-grey smoke bursts out. |
| P0-3 | joss_reopen_f #10 | …Here's the bubble tea we promised you. Sorry it took so long. — Ah Sze | …Here's the bubble tea we always said we'd buy you. Took us long enough. —Ah Sze |
| P0-4 | hui_meet #1 | came to a few hundred | came to several hundred |
| P0-4 | hui_meet_f #1 | came to a few hundred | came to several hundred |
| P0-5 | hui_meet_f #4 | (doubled over, coughing) Hack, hack— pardon me, pardon me, burned it a bit hot... Whoa, gorgeous! | (doubled over, coughing) ...Whoa, gorgeous!（照原文，刪掉增譯） |
| P0-6 | hui_meet #7（女版共用） | who'd have the nerve to sell junk like this? | who's got the nerve to sell craftsmanship like this? |
| P0-7 | hui_meet #23（女版共用） | Sorry, dear, that word isn't in the System's vocabulary~ | Sorry, dear, I didn't quite understand the question~ Would you like to rate this chat? |
| P0-8 | hui_meet #31（女版共用） | Tap "All Resources" in the top bar | Tap "All" in the top bar（短版，待程序組量寬度） |
| P0-9 | 全 pilot | "— "、" — " 混用 | 台詞內一律無空格 "—"：hui #3/#4/#6/#7/#15/#18、hui_f #4/#20、兩張媽媽紙條、阿詩紙條、郵政印章 "OVERDUE—UNCLAIMED" |
| P0-10 | glossary D | Chan Pending / Ho Dozalot / Chin Pinchpenny / Yan Sellswell | Pending Chan / Director Ho "the Big Sleep" / Watertight Chin / Bestseller Yan；整表標「待老闆拍板」，加說話者標籤、被叫名兩欄 |

## 2. P1（10 條，全部採用）

| # | 場／句 | 改前 | 改後 | 採用理由 |
|---|---|---|---|---|
| P1-1 | joss_reopen #2 | The living? | Up there? | "The living?" 讀起來像在問「活人？」；"up there" 是 glossary 定譯 |
| P1-2 | joss_reopen_f #3 | …scope, dear. | …scope, dear~ | 照 style §2 固定句式 |
| P1-3 | joss_reopen_f #6 | have been here three months! | have been sitting around for three months! | 包裹在倉庫，不在「這裡」 |
| P1-4 | joss_reopen_f #7 | a box of paper bubble tea | a whole carton of paper bubble tea | 奶茶以杯計，「一盒」＝整箱 |
| P1-5 | hui_meet #4 | burned it a bit hot | came in a little hot | 雙關成立（衝太猛＋燒太熱），只用在男版 |
| P1-6 | hui_meet #5 | Are you human or ghost? | Are you human, or a ghost? | 補冠詞 |
| P1-7 | hui_meet_f #5 | Are you human or ghost? | Are you human, or a ghost? | 同上 |
| P1-8 | hui_meet #12 | That's called art. | That's character. | 避免和 #20 "It's called recycling." 同句式 |
| P1-9 | hui_meet #18 | you look pitiful, so here's a deal | seeing as you're down on your luck, here's a deal | 推銷員是假裝同情；順便呼應 Rockbottom |
| P1-10 | hui_meet #19 | And how much do you sell them for up there? | And once you burn them back up, how much do you sell them for? | 補回漏譯的「燒回去」，交代世界觀 |

沒有不採用的 P1。

## 3. P2（審稿列為可改可不改，本組判斷如下）

| 場／句 | 處理 | 改後／理由 |
|---|---|---|
| prologue_sys #0 | 採用 | "Ding! One (1) qualified worker soul detected!"：對應「一枚」的商品點數感 |
| prologue_sys #1 | 採用 | 加 "and give their all"，為下一句的歪理鋪墊 |
| prologue_sys #11 | 採用 | "no next life to look forward to~"：招聘文案語氣 |
| joss_reopen #11 | 採用 | "just flicker the lights"：更像媽媽說話 |
| joss_reopen_f #11 | **不採用** | 保留 "...A B."。改成 "...B." 會失去重拍；畫面上的字距請 UI 測試時確認 |
| hui_meet #2 | 採用 | 一句只留一個 "~" |
| hui_meet #14 | 採用 | (eyes on the sky) |
| hui_meet #28 | 採用 | "shoves a business card at him"；女版用 her，所以女版 #28 單獨列出 |
| hui_meet #30 | 採用 | "Which way's out of the village?" |

## 4. 統籌指示的其他項目
- **考核官命名**：已改成綽號在前、姓在後，glossary D 標「待老闆拍板」。冼小姐刪掉 Miss Sin，改為「待」，備選 Ms. Seen 或給她英文名。style §4 加了命名規則和宗教詞禁用表。
- **按鈕短版**：glossary B「全部資源」暫定 "All"（備選 Items／Stock），附註請程序組量寬度。style §6 加了按鈕先用最短版的規則。
- **ASCII 鬼名**：Chochin-obake、Nopperabo；glossary E2 加了字型規定。我自己用 fontTools 查過，sans_r、sans_b、serif_b 三個字型都有 — · ~ 【】，所以 em dash、間隔號、波浪號、方頭括號可以照用。
- **女版 #4**：已刪掉增譯的咳嗽句。**幾百**：男女兩版都改成 several hundred。
- **糯米**：glossary B 新增 sticky rice，標「待老闆拍板」。
- **hui_meet_f #19**：審稿確認不是缺譯（原句已是書面中文），撤回之前要文案組補 zh 的請求。

## 5. 仍待其他組
- 程序組：「全部資源」按鈕英文寬度；onboard/need.gd 的提示要用同一個字串。
- 文案組：女版 #4 刪掉咳嗽句是否刻意；「幾百」能否給一個實數。
- 老闆：考核官命名、遊戲英文商店名、糯米 → sticky rice。
- 下一步：交 r2 快速審稿（要由獨立審稿 agent 來做）。
