# 英文第七批（第一、二批增量 84 條）譯註 — 2026-12-02

輸出：`en/batch7/delta.json`（84 條齊、0 空、0 重複；全 ASCII，只用 · 一個例外字元）。

## 一、沿用舊譯（按 refs 對返 source_v1 舊 key／舊原文搵到）— 共 50 條

- quest 4 條：全部沿用 batch2 舊譯微調。
  - 「霧谷茶葉沖枯井水…」舊譯已經寫 lime（檸檬→青檸只係中文改字），照用。
  - 「一片生膠片…凍青檸茶」：舊譯 iced lime tea 改大寫 **Iced Lime Tea**（跟商品名 m_ningmengcha，D18）。
  - 兩條 RULES（recipe／unlock）：舊譯照用（× ÷ 照 batch 慣例寫成 * /；工作台＝workbench；移動村喺呢句跟舊譯細楷 moving village）。
- 技能／天賦名 37 條（skills2 PERK/SUB、abil、patrol STY）：舊譯係按粵語原文譯，新原文只係轉書面語（冇→沒、唔→不），意思無變，全部沿用（例：伸手執青檸＝Reaching for a Lime、我漂亮嗎＝Am I Pretty?、你是不是這個樣子＝Did It Look Like This?、沒臉見人＝No Face to Show）。
- 長臂凍青檸茶＝Long-Arm Iced Lime Tea、凍青檸茶＝Iced Lime Tea（D5／D18，舊譯已係 lime）。
- 收了的攤位＝Closed-Up Stall；小腳印・床底搶東西＝Tiny Footprints · Snatching from Under the Bed。
- names_ghost 11 條（稱號＋看場鬼＝Bouncer Ghost＋站過來＝Close Ranks）：全部沿用，笑位保留（「哦」＝"k."、排了三十年的隊＝In Line for 30 Years 等）。

## 二、新譯 — 34 條（市集貨品 3 條＋攤位名 31 條）

貨品名（新 key 係舊貨品名去咗括號副題）：
| 原文 | 英文 | 依據 |
|---|---|---|
| Duckson 紙紮吹風機 | Duckson Paper Hair Dryer | 舊「Duckson Paper Hair Dryer (Dries Long Hair)」去括號 |
| Neckflip 陰間串流年卡 | Neckflip Underworld Streaming Annual Pass | 舊帶括號版去括號 |
| 簽到打卡槍 | Punch-Clock Gun | batch1「Punch-Clock Gun (Clock-In Stamp)」去括號 |

攤位名規則：**貨品英文名＋Stall**，貨品字詞一字不改（跟 batch1 既有「Lui Char Corpse Convoy Tote Stall」格式）；只有複數貨品做定語時改單數（英文語法）：Banana Fritters→**Banana Fritter Stall**、Red Shoe Buckles→**Red Shoe Buckle Stall**。品牌 Duckson／Neckflip／Lui Char／Tehlah 照留英文。

其餘攤位：Dockworker's Singlet Stall、Paper Kebaya Stall、Banana-Stem Shield Stall、Iron-Nail Neck Guard Stall、White Flower Hair Clip Stall、Duckson Paper Hair Dryer Stall、Lui Char Tropical Edition Stall、Plain Congee with Salted Egg Stall、Sarong Stall、No-Tie Shroud Stall（貨品「No-Tie Shroud (Zip-Up)」攤位去括號）、Broken-Glass Jar Stall、Thorn Fence Stall、Grave-Finder Sachet Stall、Flying-Head Neck Collar Stall、Neckflip Annual Pass Stall（原文攤名本身縮成「Neckflip 年卡攤」，照跟 skits 既有 Neckflip annual pass）、Staff Meal Voucher Stall、Overtime Bento Stall、Promotion Formalwear Stall、Document-Folder Shield Stall、Punch-Clock Gun Stall、Staff ID Lanyard Stall、Promotion Badge Stall、Lui Char Boardroom Limited Stall、Tehlah Company Car Stall、Tehlah Paper Electric Sedan Chair Stall。

## 三、建議入 glossary
- 攤位名格式：「X 攤」＝「<X 貨品英文名> Stall」（複數貨品做定語轉單數）。
- 三件貨品短名：Duckson Paper Hair Dryer／Neckflip Underworld Streaming Annual Pass／Punch-Clock Gun（帶括號副題版照舊）。

## 四、交統籌事項（唔使老闆拍板：0 條）
1. **移動村英文未統一**：庫內同時有 Moving Village（joss_ui、main.gd）、Mobile Village（chain_bld、chain_panel、mv_scene）、traveling village（native/game.gd）。本批 RULES 句跟舊譯細楷 moving village；建議 glossary 定一個（傾向 **Moving Village**），由統籌合併時統一。
2. Plain Congee with Salted Egg Stall 較長（34 字元），如攤位牌位置窄，程序組可用短版 Congee & Salted Egg Stall。
3. 兩條 RULES（chain.json RULES.recipe／unlock）似係寫畀開發者嘅公式說明，請程序組確認玩家睇唔睇到；如唔顯示可唔使譯。
