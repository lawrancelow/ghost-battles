# 第八批 A（dict_key 顯示譯名）英文獨立審稿

- 審稿對象：`en/batch8/dictkey.json`（152 條）；原檔備份 `en/batch8/dictkey_before_review.json`。
- 審後：152 條，0 空，全部 ASCII，條數不變。
- 依據：DECISIONS 1–38、`en/glossary.md`、`en/style.md`、batch1 names_item（保安／夜班護士）、batch2–7 全庫已譯句、遊戲現行檔 `/home/claude/wt/int/godot/`（逐條睇 refs 對應嘅 .gd 用法）。

## 1. 改動（6 條）

| key | 中文 | 前 | 後 | 理由 |
|---|---|---|---|---|
| story.9cedb8bebc | 飛（MECH 機制名） | Flying | **Airborne** | glossary J1 MECH 明定「飛 Airborne」，K2 頭頂狀態都用 Airborne；同一機制嘅 warn 句（浮空：…）已譯 "Airborne: melee deals only 45%…"、飄字 飛起＝Airborne。機制徽章同警告句要同一個詞 |
| ui.5bfbc419da | 飛行（ab_icon fly／st_fly 名） | Flying | **Airborne** | 同上：ALIAS 飛／飛行 都係正名 fly，INFO.n 同 st_fly.n 顯示「飛行」，要同 MECH 飛一致。句子內「打飛行 Anti-Air」「hits fliers」唔受影響 |
| ui.a6a32cd34d | 吹氣（嚇法） | Breath | **Blowing** | 同一張卡／敵人說明入面嘅 why 句已譯 "Fears blowing: …"（×4）、"Unfazed by blowing: …"（×3），全庫冇用 breath 做嚇法名。模板 "Fears %s · Dazed"／"Unfazed by %s" 出嚟會變 "Fears Breath" 同下一行 "Fears blowing" 唔一致 |
| ui.6cfb0238cf | 陰間日常 | Underworld Life | **Underworld Daily** | 同一功能嘅標題已譯：menus 說明頁 `<h4>陰間日常</h4>`＝Underworld Daily、「陰間日常：<b>」＝Underworld Daily:（batch6）。skits.gd 標籤／presence 比對同一個字，顯示要對返 |
| ui.0593c10334 | 打卡（RTS 頭頂蓋章飄字） | Punched In | **Clocked In** | 全庫打卡多數用 clock：打卡下班 Clock Out、打卡下班～ Clocked out~、冼小姐：打卡 Ms. Sinn: Clocking In。Punch 只用喺物品名（Punch Clock、Punch-Clock Gun），飄字跟動詞用法 |
| ui.951e1e5ce3 | 窰工鬼（quest 講者） | Kiln Ghost | **Kiln Worker Ghost** | 窰工＝窰嘅工人；全庫「窰工宿舍」＝Kiln Workers' Dorm。同批其他職業鬼都帶職業（Dockhand／Fisherman／Rubber-Tapper／Ticket-Seller Ghost），Kiln Ghost 會誤讀成「窰本身成精」 |

其餘 146 條照譯者版本，逐條核過：

- 講者／角色（阿福、小紙 Paige、龐總、黃總 Boss Wong、冼小姐 Ms. Sinn、輝哥、牛頭、孟婆、老殭、餓鬼王、系統 SYSTEM、天花姐、遊魂阿強、媽 Mom、小晴、保安伯）全部同 glossary C／G／H 表一致。
- 鬼名（窮鬼、賭鬼、孤寒鬼、討債鬼、無頭鬼、白骨精、山魈、笑死鬼、車禍鬼、推磨鬼、苦力鬼 Dockhand Ghost、伯伯鬼、趕屍匠 Corpse Driver）同 glossary E／G／H3、batch1 一致；苦力鬼冇用 coolie。
- 品級單字 凡／靈／煞／王：refs 係 codex pin、bm_recruit PIN、soul_codex 品級篩選掣、soul_data「%s品・職級」（已譯 "%s tier · Rank: %s"）。pin_label 另有全名（Common Soul…），單字位用短稱 Common／Spirit／Wraith／Ghost King 合 D34；出嚟 "Common tier"、"Ghost King tier" 通順。
- 職業單字 坦／戰／射／法／輔／醫＝Tank／Warrior／Marksman／Mage／Support／Healer，合 glossary K2。
- 系 屍／魂／紙紮／妖／厲／使／官／橫＝Corpse／Soul／Paper／Monster／Vengeful／Familiar／Official／Untimely：模板 "%s type"、"%s-type Essence" 都通；紙紮用 Paper 正確（joss.gd 同一 key 做物品前綴，glossary I3 規定 Paper X）。
- 機制、應對標籤說明（TAGW）、ab_icon 別名、飄字（Execute／Shell Broken／Interrupt／Grounded）同 glossary H4／J1／K2 同全庫飄字（Execute!、Shell Broken!、Grounded!）一致。
- 主／主角＝Protagonist（介面已有 Protagonist Lv%d）；名＝Famous；精英 Elite；傳說 Legend（避開裝備 Legendary）；王牌 Ace；閒著 Idle（全庫已有）。
- limbo／燒貨講者（陳婆婆 Granny Chan、洗衫嬸 Laundry Auntie、雜貨店伯 Sundry Shop Uncle、靚姨 Auntie Leng、林師傅 Master Lam、清潔安娣 Cleaning Auntie）同全庫句內多數一致。

## 2. 亂葬崗（GY_JOBS）校驗

- `en/batch6/work_p4/gycheck.py` 重跑：28 碑文 × 46 碎片＝1288 對，**bad 0**；英文碑文唯一。
- 另加職業名校驗（14 個職業，連 batch1 保安＝Security Guard、夜班護士＝Night-Shift Nurse）：職業×職業、職業×碑文／碎片／last 句嘅包含關係，中英逐對一致，**0 不符**；14 個英文名（大小寫不敏感）互不相同、互不包含（Lorry Driver／E-hailing Driver 都唔包含對方，冇單獨 "Driver"）。
- 本批冇改任何亂葬崗相關 key。

## 3. 要入 glossary 嘅新譯名

照譯者 notes §2 全部收，以下按審稿改：
| 中文 | 英文 | 備註 |
|---|---|---|
| 飛／飛行（機制、圖示、頭頂狀態） | **Airborne** | 同 J1 MECH、K2 狀態、浮空 warn 一致；勿用 Flying 做機制名（句子入面 flyers／fliers 照用） |
| 嚇法 吹氣／燈／凍／怪聲／紙／鬼臉／黑影 | **Blowing**／Light／Cold／Strange Sounds／Paper／Funny Faces／Shadows | 勿用 Breath（同 why 句 "Fears blowing" 對齊） |
| 陰間日常 | **Underworld Daily** | 勿用 Underworld Life |
| 打卡（飄字） | **Clocked In** | 打卡下班＝Clock Out；Punch 只留畀物品名 |
| 窰工鬼 | **Kiln Worker Ghost** | 跟 Kiln Workers' Dorm |
| 系 屍／魂／紙紮／妖／厲／使／官／橫 | Corpse／Soul／Paper／Monster／Vengeful／Familiar／Official／Untimely | 模板 "%s type" |
| 品級單字（pin） 凡／靈／煞／王／主 | Common／Spirit／Wraith／Ghost King／Protagonist | 全名仍用 D34 六階 |
| 雜鬼品質 藍／紫／名 | Blue／Purple／Famous | |
| roles TIER 精英／傳說／王牌／主角 | Elite／Legend／Ace／Protagonist | |
| 裝備類 重／輕／巧 | Heavy／Light／Finesse | "%s gear" |
| 怕／不怕（標籤） | Weak／Unfazed | 要整句模板，見 §4 |
| 其他講者 | 收據鬼 Receipt Ghost、擺渡鬼 Ferryman Ghost、割膠鬼 Rubber-Tapper Ghost、漁夫鬼 Fisherman Ghost、宵夜檔老闆 Supper Stall Owner、售票員鬼 Ticket-Seller Ghost、客棧掌櫃鬼 Innkeeper Ghost、榴槤鬼 Durian Ghost、婆婆鬼 Granny Ghost、總部員工鬼 HQ Staff Ghost、陳婆婆 Granny Chan、洗衫嬸 Laundry Auntie、雜貨店伯 Sundry Shop Uncle、靚姨 Auntie Leng、林師傅 Master Lam、清潔安娣 Cleaning Auntie、主播 Streamer、旁白 Narrator | |
| 亂葬崗職業 | Accountant、Delivery Rider、Tutor、Kopitiam Barista、Property Agent、Lorry Driver、Cashier、Bank Teller、Office Clerk、E-hailing Driver、Hawker、HR Officer（＋batch1 Security Guard、Night-Shift Nurse） | 依賴鎖：改任何一個要重跑 gycheck |

## 4. 交程序組／統籌事項

1. **職業單字徽章**：roles.gd:165 `l.text = str(CLS[c].zh)` 係圓形單字徽章，英文 Marksman／Warrior 等放唔落。建議英文用獨立縮寫表（例：T／W／A／M／Mg／S／H，或 TNK／WAR／ASN／MKS／MAG／SUP／HLR），唔好直接用本批 dict_key 譯名。
2. **系／品級篩選掣**：soul_codex.gd:113–118 掣寬係 minimum（52／60／72px），英文會撐闊並換行，唔會裁字；但 Vengeful／Familiar／Ghost King 一行放唔晒，請程序組實機睇排版。
3. **王（chatter.c7b16c7c46）一 key 兩用**：品級 PIN＝Ghost King；tavern NAME.sur[11] 係姓。同 D34 同音姓問題（黃／王都係 Wong），英文姓氏要用獨立表（建議 王＝Ong），唔好用呢個 key。
4. **怕／不怕 拼接**：abil.gd:1379、rts_sim.gd:244、rework.gd:249 `"不怕"+嚇法字` 會出 "UnfazedBlowing"；sc_select.gd:69 "名 怕 嚇法"、scare.gd:884「發現：X怕Y！」要改整句模板（Unfazed: %s／%s fears %s／Found it: %s fears %s!）。station.gd:560 "嚇法・tag −dmg" 出 "Light · Weak −12" 可接受。
5. **紙紮前綴**：joss.gd:425 `T("紙紮")+nm` 英文要加空格；kpi_ui.gd:245 `.replace("紙紮","")` 對英文名無效。
6. **燈／輕 都係 Light、紙／紙紮 都係 Paper**：分屬嚇法同裝備類／系，介面唔同位，暫時冇撞；如果將來同一畫面並排（例：codex 詳情「Scare: Paper (Paper type)」），可以接受，但程序組如加嚇法篩選要留意。
7. **TAGW 同 TAGS 名唔一**：eq_ui.gd TAGW（定驚、範圍、斬召喚、收屍變）同 abil.json TAGS.n（企定定、全體、單體爆發、收屍）唔同字；英文 TAGW 係括號內說明，標籤正名跟 J1（Steady／Sweep／Pierce／Seal）。請統一。
8. **群＝G**：只係 WhatsApp 頭像單字，跟「黃＝W」做法；圈夠位可改 Group。
9. **其他批次發現（唔喺本批，冇改）**：`en/batch6/ui_p1.json` ui.51cb535d28「坦、戰」＝"Tank, Fighter"、ui.f0b7083e95「刺、射」＝"Assassin, Ranged"，同 glossary K2（Warrior、Marksman）同本批單字譯名唔一致，建議統籌合併時改做 "Tank, Warrior"、"Assassin, Marksman"。
