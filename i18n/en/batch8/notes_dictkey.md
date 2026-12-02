# 第八批 A（dict_key／internal_cmp 顯示譯名）英文譯註

- 輸入：`batch8/in_dictkey_en.json`（152 條）；輸出：`en/batch8/dictkey.json`（152 條，0 空，全部 ASCII）。
- 依據：DECISIONS 1–38、`en/glossary.md` v7、`en/style.md` v4；glossary 冇嘅參考全庫已譯句（batch2–7）同遊戲現行檔（/home/claude/wt/int/godot/）實際用法。

## 1. 跟 glossary／DECISIONS 照用（無新定）
- 講者／角色：阿福 Ah Fook、小紙 Paige、龐總 Boss Pong、黃總 Boss Wong（D10）、冼小姐 Ms. Sinn、輝哥 Brother Fai、牛頭 Ox-Head、孟婆 Meng Po、老殭 Old Jiangshi、餓鬼王 Hungry Ghost King、系統 SYSTEM、天花姐 Sister Ceiling、遊魂阿強 Ah Keung the Wanderer、媽 Mom、小晴 Siu Ching、保安伯 Security Uncle、趕屍匠 Corpse Driver。
- 鬼名（refs 係 GHOSTS.name／ENEMY_T／quests 講者，跟鬼名）：窮鬼 Broke Ghost、賭鬼 Gambler Ghost、孤寒鬼 Cheapskate Ghost、討債鬼 Debt-Collector Ghost、無頭鬼 Headless Ghost、白骨精 White Bone Demon、山魈 Shanxiao、笑死鬼 Died-Laughing Ghost、車禍鬼 Car-Crash Ghost、苦力鬼 Dockhand Ghost（禁 coolie）、伯伯鬼 Old Uncle Ghost。
- 品級（D34 六階短稱）：凡 Common、靈 Spirit、煞 Wraith、王 Ghost King（refs：codex pin／bm_recruit PIN；pin_label 全名都係呢四個）。凡、名同裝備品級 Common／Famous 一致。
- 職業（K2）：坦 Tank、戰 Warrior、射 Marksman、法 Mage、輔 Support、醫 Healer；王牌 Ace；投胎辦職員 Reincarnation Office Clerk（H1）。
- 機制 MECH（J1／K1）：飛 Flying、隱 Stealth、殼 Shell、再生 Regen、散骨 Bone Scatter、召喚 Summon、反傷 Thorns、嚇氣光環 Fear Aura、霸體 Unstoppable、屍變 Reanimating、突襲 Ambush、迷魂 Confused（D34）、分身 Clone。
- 飄字／狀態（跟 batch6 已譯同義字串）：斬殺 Execute、殼破 Shell Broken、擊落 Grounded、打斷 Interrupt。

## 2. 新定譯名（請補 glossary）
| 中文 | 英文 | 依據／備註 |
|---|---|---|
| 系（sys）屍／魂／紙紮／妖／厲／使／官／橫 | Corpse／Soul／Paper／Monster／Vengeful／Familiar／Official／Untimely | 介面模板係「%s type」「%s-type Essence」，所以用單字。橫＝橫死（glossary Untimely Death）；使＝倀鬼、Pelesit 類使役鬼＝Familiar；妖唔用 Demon（避開魔王 Demon King、白骨精 Demon）同 Spirit（＝品級靈）。 |
| 主（q／pin／sys，阿福）／主角（TIER） | Protagonist | pin_label 主→主角，兩個一致；介面已有「主角 Lv%d＝Protagonist Lv%d」。 |
| 名（q 名鬼）／藍／紫 | Famous／Blue／Purple | 名鬼＝Famous Ghost；藍紫係雜鬼品質色。 |
| 精英／傳說（roles TIER、legion role） | Elite／Legend | 傳說唔用 Legendary，避開裝備絕品 Legendary。 |
| 嚇法 吹氣／燈／凍／怪聲／紙／鬼臉／黑影 | Breath／Light／Cold／Strange Sounds／Paper／Funny Faces／Shadows | 跟全庫「Fears light／cold／strange sounds／funny faces／shadows」；吹氣句中舊譯有 blowing，標籤用 Breath（code 名 breath）。電話 Phone 唔喺本批。 |
| 裝備類 重／輕／巧 | Heavy／Light／Finesse | 模板「%s gear」→ Heavy gear 等。 |
| 應對標籤說明（eq_ui TAGW，補標籤「X」（說明）） | 遠程 Ranged、拉落地 Grounds Flyers、範圍 Area Attack、破殼 Breaks Shells、斬召喚 Kills Summoners、停回血 Stops Regen、吸血治療 Lifesteal & Healing、現形 Reveals Hidden、定驚 Resists Fear、收屍變 Stops Reanimation | 標籤正名照 J1（Ranged／Pull／Sweep／Break／Pierce／Sap／Heal／Reveal／Steady／Seal）；呢十條係括號內嘅功能說明，刻意寫成動詞短語，同正名分開。 |
| ab_icon 別名／PN | 飛行 Flying、硬殼 Shell、隱身 Stealth、分裂 Split、恐懼光環 Fear Aura、免控 CC Immune、群攻 AoE、照妖 Reveal、收魂 Banish、驅散 Dispel、定神 Steady、返生 Revive | 同義別名跟正名同一譯法。 |
| quests 講者 | 窰工鬼 Kiln Ghost、收據鬼 Receipt Ghost、擺渡鬼 Ferryman Ghost、割膠鬼 Rubber-Tapper Ghost、漁夫鬼 Fisherman Ghost、宵夜檔老闆 Supper Stall Owner、售票員鬼 Ticket-Seller Ghost、客棧掌櫃鬼 Innkeeper Ghost、榴槤鬼 Durian Ghost、婆婆鬼 Granny Ghost、總部員工鬼 HQ Staff Ghost、推磨鬼 Millstone Ghost | 跟全庫句內已用譯法（ferryman ghost、rubber-tapper ghost、Millstone Ghost…）；宵夜檔跟 K2 Supper Stall。 |
| limbo／燒貨講者 | 陳婆婆 Granny Chan、洗衫嬸 Laundry Auntie、雜貨店伯 Sundry Shop Uncle、靚姨 Auntie Leng、林師傅 Master Lam、清潔安娣 Cleaning Auntie | 跟全庫句內多數。 |
| 亂葬崗職業（GY_JOBS） | Accountant、Delivery Rider、Tutor、Kopitiam Barista、Property Agent、Lorry Driver、Cashier、Bank Teller、Office Clerk、E-hailing Driver、Hawker、HR Officer | 照 batch6 notes_p4 建議顯示表（模板已寫成唔使冠詞）。外賣員跟 glossary delivery rider。比對全用中文，唔影響唯一解；14 個英文名互不相同。 |
| 其他 | 旁白 Narrator、我 Me、寄件人 From、主旨 Subject、內文 Body、閒著 Idle、等級 Level、新 New、主播 Streamer、夜 Night、晨 Morning、陰間日常 Underworld Life、打卡 Punched In、閃退 Crashed、閃退兩次 Crashed twice、群 G、怕 Weak、不怕 Unfazed | 見下面疑問。 |

## 3. 有疑問／交程序組
1. **王（chatter.c7b16c7c46）一 key 兩用**：主要係品級（bm_recruit PIN），我譯 Ghost King；但 tavern NAME.sur[11] 係姓（英文應 Wong／Ong）。tavern 名係中文拼接（sur＋title／nick＋sur），英文本來就要另設生成表，建議程序組姓氏用獨立 key／英文姓表，唔好用呢條。
2. **怕／不怕（concat_fragment）**：譯做標籤 Weak／Unfazed（跟日文 苦手／平気 思路）。但 abil.gd／rts_sim.gd／rework.gd 係「不怕」＋嚇法字直接拼，sc_select.gd 係「名 怕 嚇法」，scare.gd 係「發現：X怕Y！」——英文要改整句模板（例：Unfazed: %s／%s fears %s／Found: %s fears %s!），否則會出 "UnfazedLight"。
3. **紙紮＝Paper**：joss.gd:425 `T("紙紮") + nm` 直接拼物品名，英文要加空格（Paper + " " + name）；kpi_ui.gd:245 `.replace("紙紮", "")` 對英文名無效，交程序組。
4. **群＝G**：只見 WhatsApp 頭像字（av[0]），跟現有頭像「黃＝W」做單字母；如果頭像圈夠位可改 Group。
5. **羅里司機＝Lorry Driver**：lorry 屬大馬／英式用詞，D7 保留清單冇佢；美國玩家都睇得明，所以保留大馬味。如統籌要純美式就改 Truck Driver（只影響顯示，唔影響推理）。
6. **系／類單字按鈕寬度**：soul_codex.gd:118 系篩選掣 52px（紙紮 72px），英文 Vengeful／Familiar／Official 等會超寬；roles 職業單字徽章同理（Marksman 最長），請程序組量寬度或改短版（例 Veng.／MM），我唔自行縮寫。
7. **TAGW 說明與遊戲現行名不一**：eq_ui.gd TAGW 用「定驚」「範圍」「斬召喚」「收屍變」，但 abil.json／codex.json TAGS 現行 n 係「企定定」「全體」「單體爆發」「收屍」。本批照輸入字串譯；兩邊 n 欄顯示請程序組統一用 J1 正名。
8. 閃退／閃退兩次只係 SelfTest boot 結果內部比較，大概唔會顯示，照譯。
