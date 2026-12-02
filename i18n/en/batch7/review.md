# 英文第七批獨立審稿（一二批增量 84 條）— 2026-12-02

審稿對象：`en/batch7/delta.json`（原文 `batch7/in_delta.json`）。備份：`en/batch7/delta_before_review.json`。
結果：84 條齊、0 空、key 同原文完全對應；全 ASCII（只有 `·` 一個例外字元，跟庫內「Ch. 5 · Flying Heads and Shrouds」等慣例）。

## 一、改咗 1 條

| key | 改前 | 改後 | 理由 |
|---|---|---|---|
| quest.887e97bfc9（chain.json RULES.unlock） | ...the moving village must reach... | ...the **Moving Village** must reach... | D36：移動村＝Moving Village（專名大寫，跟 I1 建築／地點大寫規則）。譯者跟舊譯細楷，D36 已定，照改 |

## 二、逐項核對（無需改）

1. **攤位名＝貨品名＋Stall**：31 個攤位逐個對返庫內現行貨品英文名（Banana Fritters、Dockworker's Singlet、Paper Kebaya、Banana-Stem Shield、Iron-Nail Neck Guard、White Flower Hair Clip、Red Shoe Buckles、Lui Char Tropical Edition、Plain Congee with Salted Egg、Sarong、No-Tie Shroud (Zip-Up)、Broken-Glass Jar、Thorn Fence、Grave-Finder Sachet、Flying-Head Neck Collar、Staff Meal Voucher、Overtime Bento、Promotion Formalwear、Document-Folder Shield、Staff ID Lanyard、Promotion Badge、Lui Char Boardroom Limited、Tehlah Company Car、Tehlah Paper Electric Sedan Chair (Doesn't Hop)），字詞全部一致；複數做定語轉單數（Banana Fritter Stall、Red Shoe Buckle Stall）、括號副題攤名去掉（跟中文攤名本身冇副題一致）——同意。格式同既有 Lui Char Corpse Convoy Tote Stall 一致。
2. **品牌**：Duckson／Neckflip／Lui Char／Tehlah 保留英文，全批一致。Neckflip 年卡攤＝Neckflip Annual Pass Stall，跟 story 既有「Neckflip annual pass」一致。
3. **三件新短名貨品**：Duckson Paper Hair Dryer／Neckflip Underworld Streaming Annual Pass／Punch-Clock Gun＝舊帶括號版去括號，一致。
4. **青檸（D5／D18）**：長臂凍青檸茶＝Long-Arm Iced Lime Tea、凍青檸茶＝Iced Lime Tea、quest 兩句 lime／Iced Lime Tea、Mae Nak 天賦 Reaching for a Lime——全部 lime，冇殘留 lemon。
5. **名鬼技能／天賦名（37 條）**：逐條對 batch1 舊譯（以粵語原文為 key），全部沿用，新原文只係書面化（冇→沒、唔→不），意思冇變。民俗梗保留：Kuchisake-onna「Am I Pretty?」、Nopperabō「Did It Look Like This?」／「No Face to Show」、Kappa「Won't Stop Till the Dish Is Dry」、Vetala「Can't Answer? Be Afraid」、Phi Am「Can't Breathe／Back Every Night」、Bunian「Unseen by Mortals」、Nian「Not Afraid of Red」、Dodomeki「Stole Till Eyes Sprouted」——同第三至六批鬼名寫法一致。
6. **稱號（names_ghost 11 條）**：全部沿用舊譯，笑位保留（"k."＝G3／I3 前女友鬼「哦」；Bouncer Ghost 同庫內一致）。
7. **glossary 勿用詞**：knocked up、Mobile Village、Michelin、queue、rubbish、Blackie、blessed、Pallbearer 等——0 殘留。

## 三、交統籌事項（0 條要老闆拍板）

1. **建議入 glossary（en）**：
   - 攤位名格式：「X 攤」＝「<X 貨品英文名> Stall」；複數貨品做定語轉單數；貨品括號副題攤名唔帶。
   - 三件貨品短名：Duckson Paper Hair Dryer／Neckflip Underworld Streaming Annual Pass／Punch-Clock Gun；Neckflip 年卡攤＝Neckflip Annual Pass Stall。
2. **移動村庫內殘留**：譯者 notes 報庫內仲有 Mobile Village（chain_bld、chain_panel、mv_scene）、traveling village（native/game.gd）——D36 已定 Moving Village，請合併時全庫統一（本批已改）。
3. 同意譯者兩項交程序組：Plain Congee with Salted Egg Stall 如攤牌位窄可用短版 Congee & Salted Egg Stall；chain.json RULES.recipe／unlock 似開發者公式說明，請程序組確認玩家睇唔睇到。
4. 小觀察（唔改，供參考）：前女友鬼稱號「交往七年，他只會回『哦』」現譯 "...and All He Sent Was "k."" 係過去式，原文「只會」係慣性；如要更貼可改 "All He Ever Sends Is "k.""。但呢句係 batch1 舊譯沿用、庫內其他地方或有引用，為一致性暫不改，交統籌決定（唔使老闆拍板）。
