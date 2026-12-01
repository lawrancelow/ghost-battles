# 英文第五批 part 1 獨立審稿（data，754 條）— 2026-12-02

審稿依據：BRIEF_REVIEW.md、REVIEW_BRIEF_b1.md、DECISIONS 1–33、en/glossary.md v5、en/style.md v3（§9 自稱表）、batch3／batch4 CONSOLIDATE.md、batch1 名、batch2 quest、遊戲現行檔 /home/claude/wt/int/godot/data/（查 ENEMY、N30_SITES 上下文）。
備份：`data_p1_before_review.json`。必改已同步寫入 `work_p1/chunks/c00–c03.json` 同 `.py`（用 chunks 重組結果同 data_p1.json 逐條相同，重跑 build 唔會蓋走）。

## 總評
- 754 條逐條睇過（台詞、lore、trait、技能、機制警告、市集材料、裝備說明、場景標題、雜鬼名）。
- **必改 7 條**、**建議 8 條**、**要老闆拍板 0 項**。
- 整體質素高：聲線自然、笑點多數放句尾，數值／秒數／百分比逐個對過冇錯；同 batch1–4 已有譯法完全一致（譯者用 prior.json 精確對照，0 條偏離）。問題集中喺少數大小寫專名同代名詞。

## 必改（已改入 data_p1.json）
| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 61 | data.5031f5803d | 不怕電話：自己會玩的把戲不怕 | Unfazed by phones: it's his own trick | Unfazed by phones: it's their own trick | 呢條同時用喺 ENEMY.huang（黃總）同 ENEMY.pg_ex（前女友鬼，女），his 套落前女友鬼係錯；共用字串改中性 |
| 92 | data.2a5968bcb9 | 等級決定雜鬼名額。村裡有地方住，遊魂就會自願當陰兵… | …wandering souls volunteer as ghost troops… | …Wandering Souls volunteer as ghost troops… | glossary I1／H3：遊魂（兵種）同 Hungry Ghost、Imp 一樣大寫 Wandering Soul |
| 293 | data.e32421ed2e | 「賭鬼」是對嗜賭的人的俗稱；本作把這個說法變成一隻真的鬼。 | "Gambling ghost" is… | "Gambler ghost" is… | 鬼名 glossary E3＝Gambler Ghost；同組 lore（Scaredy／Drunk／Klutz／cheapskate ghost）都對返鬼名，玩家先睇得出係講呢隻鬼 |
| 375 | data.79ec66a225 | 「煙鬼」是對煙癮很大的人的俗稱；本作把這個說法變成一隻真的鬼。 | "Smoke ghost" is… | "Chain-smoker ghost" is… | 同上，鬼名 glossary E3＝Chain-Smoker Ghost |
| 630 | data.db3097ae73 | 糯米＋斑蘭葉（甘榜竹林副產） | …(Kampung bamboo grove by-product) | …(Kampung Bamboo Grove by-product) | 甘榜竹林係資源區專名（batch1：Resource Zone C: Kampung Bamboo Grove），I1 專名大寫 |
| 693 | data.e6fe22adb0 | 各種死法的意外鬼（本作原創）：每日路口輪流有兩隻，亂葬崗也偶然碰到。 | …two take turns at the crossroads each day, and you may run into them at the mass graves. | …two take turns at the Fatal Crossroads each day, and you may run into them at the Mass Graves. | 查現行檔：呢條係 N30_SITES.death（地點名＝橫死路口＝Fatal Crossroads，D27）；亂葬崗 batch1＝Wild Zone: Mass Graves。兩個都係地點專名 |
| 731 | data.5082269f71 | 照一照，躲起來那隻立刻現形，接著問它要員工證。 | …Then it asks for their staff ID. | One sweep and whatever's hiding is exposed on the spot. Next, you ask to see its staff ID. | 舊譯代名詞亂（it 問 their），讀成「躲起來嗰隻問人要員工證」；原意係用手電筒照完再問佢攞員工證 |

## 建議（未改，留畀統籌／譯者決定）
1. #74 `MECH.霸體.warn`「Immune to weak in the knees, fright leap and fright knockback」：狀態名夾喺句中讀落似文法錯，可考慮狀態名大寫（Weak in the Knees／Fright Leap／Fright Knockback），但要同戰鬥 UI 狀態名一齊定（glossary H4 已交程序組對齊），所以未郁。
2. #295 Gashadokuro lore 開頭「A yokai, the Gashadokuro, that only spread…」語序稍拗，可改「The Gashadokuro, a yokai that only spread in Japan's Showa era (the 1960s): …」。
3. #583、#586 第 2 章市集攤「小鬼」譯細楷 imp／imps：語境係泛指偷錢嘅 Toyol 類（同 #584、#585 直接講 Toyol），同 batch4「a Toyol is an imp」泛指寫法一致，可接受；如統籌要嚴跟 I1「an Imp」大寫，兩條改 Imp／Imps 即可。
4. #580 `system.st_daka`「Ch. 6 overworked-trading item」：「過勞營業」係市集 M2 模式名，如介面有正式譯名（例如 Overworked Trading）應跟介面大寫。
5. #617 打卡槍「One shot, one stamp. Even a minute late won't rub off.」可再清楚啲：「One shot, one stamp. Clock in a minute late and it never rubs off.」
6. #743 西裝「30% less conscientious」→「30% less conscience」更貼原文「少三成良心」，笑點更直接。
7. #719 `sys.橫.why.phone`「A phone is what killed him」：橫死類係一整類鬼，用 them 更準；但 batch3／4 已有「Unfazed by phones: a phone is what killed him」，要改就兩批一齊改，所以未郁。
8. #401 二房東 lore「36-degree heat」：美國讀者會當華氏；可寫「36-degree (Celsius) heat」。字型冇 °，唔好用度數符號。

## 拍板項處理（按 DECISIONS，無需交老闆）
- 譯者 notes 第 5 點（KS08／KS111／KS115 去留）：**D33 已定**——老闆自己嘅系列，屬玩家可見出處，照譯保留。現譯 "From the dark supernatural stand-up KSxx, "標題": …" 符合；batch1–4 冇呢三個標題嘅舊譯，照現譯。
- #315 Hantu Jerangkung「散骨、裝骨等情節是本作演繹」已刪：符合 D33／D31。
- codex `LIST[].reg` 7 條照留中文：符合 D33。
- 雜鬼名 阿豪＝Ah Hou：符合 glossary I2（避開 Ho）。
- 裝備品級 凡／名（唔喺本 part）：譯者建議 Common／Famous，交統籌同其他 part 對齊，唔屬老闆拍板。

## 其他核對（無問題）
- DECISIONS：加班是福＝OVERTIME IS A PRIVILEGE（D22）、二房東自動回覆「收到」＝Copy that（D22／D30）、Mae Nak 青檸＝lime（D5／D18）、材料「茶葉＋井水＋青檸」＝Lime（D18）、新成員加入＝NEW MEMBER JOINED（D31）、前女友鬼「哦」＝k.（G3）、年輕人＝Young one（I2）、Hantu Raya 叫 master、倀鬼、白無常帽梗等全部符合。
- 美式拼寫、line（唔用 queue）、takeout、bathroom、lift／aircon（大馬保留詞）：勿用詞掃描 0。
- 同 batch1–4 精確同句：0 條偏離；近似句（例如「怕黑影：以為聻來了」「怕怪聲：爆竹嚇走山臊」）意思同用詞一致。
- 數字逐個對：只有應有嘅轉換（一成→10%、三成→30%、十二公分→12 cm、五百→RM500、一千五百錢→1,500、第N章→Chapter N、九點／十點→9 a.m.／10 p.m.），冇錯數。

## 改後核對
- `check_p1.py`：條數 754＝754、0 漏 0 空、key 次序一致、佔位符一致、CJK 殘留只有 7 條查表鍵、非 ASCII 只有 — · ~ 【】；**errors 0**，warnings 3（同審前一樣：屍變補「once」、Nopperabo 刪假名括號、吊繩粵／國兩條同義同譯，均屬合理）。
- chunks 重組 == data_p1.json：True。
