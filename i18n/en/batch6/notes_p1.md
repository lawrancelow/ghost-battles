# 英文第六批（介面 ui）part 1 譯者筆記 — 2026-12-02

- 輸入：`batch6/in_1.json`（1370 條，約 1.4 萬字）；輸出：`en/batch6/ui_p1.json`（1370 條，key 次序同輸入）。
- 工作檔：`en/batch6/work_p1/`（chunks/c*.py 逐段譯文、build.py 合併、prior.json 前批中英對照、view.py／fn.py／g.py 查上下文工具）。核對：`en/batch6/check_p1.py`。
- 核對結果：條數 1370＝1370、0 漏 0 空、%s/%d 次序逐條一致、{x}／[標籤]／\n／<b> 一致、CJK 殘留＝0（照留中文的 35 條除外）、勿用詞 0。
- 全程冇用 Fable，冇 git commit，冇動其他 part。

## 一、照留中文（35 條）
- dict_key／internal_cmp 短鍵（29 條）：主、吹氣、黑影、紙、燈、怪聲、鬼臉、凍（codex sc）、輕／重／巧（裝備類別鍵）、精英、戰／輔／坦／射／法／醫（CLS 鍵）、主角／傳說／王牌（TIER 鍵）、清潔安娣、小晴、主播、斬殺、驅散、陳婆婆、保安伯、洗衫嬸、雜貨店伯。顯示層請程序組映射（建議：輕 Light／重 Heavy／巧 Finesse；戰 Fighter／輔 Support／坦 Tank／射 Ranged／法 Mage／醫 Healer／刺 Assassin；主角 Protagonist／傳說 Legendary／王牌 Ace；精英 Elite；陳婆婆 Granny Chan、保安伯 Security Uncle、洗衫嬸 Laundry Auntie、雜貨店伯 Sundry Shop Uncle；斬殺 Execute、驅散 Dispel；主播 Anchor）。
- codex `LIST[].reg`「中」（D33 查表鍵）。
- 程序內部搜尋字串（冇 flag 但唔可以譯，4 條）：
  - `陳大`（core/db_impl.gd:106 keep()，插零寬字防改名，純內部）
  - `阿仔／阿女`、`孩子`（game/joss/joss.gd:114 `.replace()` 嘅搜尋 token；「孩子」同時係預設值，同一 key 唔分得開）→ 程序組要另設英文 token。顯示值「阿女」my girl、「阿仔」my boy 已譯。
  - `{少爺}`（kpi_ui.gd:32 佔位符 token）。「少爺」Young Master、「大小姐」Miss 已譯（D30）；注意 db_impl.gd:44 NAME_RESERVED 同 :96 女主替換都用呢兩個字串，英文版要用英文字串做替換／保留字，否則玩家英文名含 "Miss" 會被擋。

## 二、flag 標錯、已照譯（6 條）
`RES_NAMES.buns/coins/planks/rice/wood/troops` 嗰 6 條（#19–24）flag 係 dict_key／internal_cmp，但 zh 其實係 native/game.gd:1664 `RES_HELP` 嘅**值**（點資源彈出嘅說明 toast），玩家睇得到，所以照譯。check_p1.py 已白名單。請統籌／程序組確認抽字器把 key 嘅 flag 錯配咗畀說明句。

## 三、新定譯名（建議補 glossary §K 第六批）
| 中文 | 英文 | 備註 |
|---|---|---|
| 陰兵兵營 | Ghost Troop Barracks（簡稱 Barracks） | |
| 防衛隊長／清剿隊長／兵營隊長 | Defense Captain／Sweep Captain／Barracks Captains | |
| 野外清剿／待命／攻佔 | Wild Sweep／Standby／Takeover | |
| 委任／撤下／換人 | Appoint／Remove／Replace | |
| 分村／分村駐守／前線 | branch village／Branch Village Garrison／front line | 跟 H1 X Branch Village |
| 管事／幫工 | Head／Helper | 避開職級 Manager |
| 孤魂（分村偷嘢） | Stray Soul(s) | 同 Wandering Soul 分開 |
| 過路鬼 | Passing Ghost | |
| 冥通快遞／冥通急件車／Pocong 速遞 | Netherlink Express／Netherlink Rush Truck／Pocong Express | 新梗名 |
| 交更簿／分村日誌／補給線／存糧倉 | Shift Log／Branch Village Log／Supply Line／Granary | |
| 招牌（升級稱號） | signboard | |
| 子時（高峰） | Witching Hour（審稿改，跟 batch1 子時＝Witching Hour） | |
| 加工／訂製／回收 | Refine／Order／Recycle | |
| 名品／絕品／專屬物／王牌技 | Famous (gear)／Legendary／Signature／Ace Skill | 跟 J1 品級 |
| 同聲同氣（裝備） | Kindred Scare | |
| 套裝 N 件 | 【set】N pcs | 跟 J1 |
| 一級／二級／三級／四級以上（資源分頁） | Tier 1／Tier 2／Tier 3／Tier 4+ | 跟 G1 物料等級 |
| 原料／加工料／成品／貨幣．兵力 | Tier 1 · …／Processed／Goods／Currency · Troops | |
| 全部資源（頁標題） | All | 跟 B 表暫定短版 |
| 祭品模式 | Offering Mode | 跟第二批 |
| 加速卡／收益×2卡 | Speed-Up Card／Income x2 Card | |
| X大包裹（清明／七月鬼節／冬至／新年／生日） | Qingming／Ghost Festival／Winter Solstice／New Year／Birthday Mega Pack | 跟 J2 大包＝Mega Pack |
| 紙紮收藏櫃／舊信 | Paper Offerings Cabinet／Old Letters | |
| 移動村 | Moving Village | |
| 打點／請喝茶 | grease palms（bribe）／Tea time | KPI 考核 |
| 都市傳說等級 | The 23rd Floor Is Haunted／All Over the Office Group Chat／Viral Online／Made the News／Citywide Urban Legend | |
| 熱度／爆點／穿崩／走佬 | Heat／big scare／busted (spotted)／Fled | 嚇人玩法 |
| 靈探 KOL | Ghost-Hunter KOL | |
| 死對頭 | Archrival | |
| 二十三樓 | 23rd Floor | |
| 鬼力 | Ghost Power | 跟前批 ghost power |
| 力／智／武 | Strength／Intelligence／Might | J1 |
| 卡到陰／鬼拉腳／投擲／氛圍 | Possessed／Ankle-Grab／Throw／Aura（審稿改，跟 batch1） | 街道角色圖示 |
| limbo（陰陽交界）：陳婆婆、洗衫嬸、雜貨店伯、老張 | Granny Chan、Laundry Auntie、sundry shop uncle、Old Cheung | 保安伯＝Security Uncle |
| 長手鬼／拉腳鬼／冥界牢／陽氣／怨灰 | Long-Arm Ghost／Ankle-Grabber／Netherworld Prison／Yang (yang energy)／Grudge Ash | |
| 陰陽交界 | Between Worlds | |

## 四、換梗／處理
- 白骨精笑聲「呵呵呵」＝"Ohohoho"（避開 Pontianak 嘅 Hee hee hee 同勿用 "Ho ho"）。
- 賭鬼「發發發」＝"Huat huat huat"（大馬福建話「發」，本地通行）。
- 老闆招式「扣／工／資」三個字逐個彈出 → "DOCK" "YOUR" "PAY"。
- 數字 一～十、零、兩（COUNT 等）譯 One…Ten／Zero／Two（浮字數數用）；kpi_ui cn_num() 同 scare_squad CN[] 用嚟砌句，英文建議程序直接用阿拉伯數字。
- 「×」一律改 x（字型 ASCII 規定）；保留原文自帶嘅 → ▶ ▾ ★ 同全形空格（原檔已用、CJK 字型有）。
- Mae Nak 待機動作「伸手摘芒果」：遊戲現行檔寫芒果，照譯 "Reach for a Mango"（D26 跟現行檔）。如老闆要對返青檸傳說，中文同英文一齊改。
- Vetala「（屍鬼最愛出謎題）」、Banshee「（傳說她拿著梳子）」屬玩家可見動作說明，保留。
- vfx_cat.gd 顏色描述（暗紫／骨白邊 等 20 幾條）係美術規格，照 D33 照譯，交程序組確認唔顯示。
- 粵語底本句（zh 欄係粵語、冇另一欄，例如 #1122、#1143、#1157、#1178）同對應書面句譯成同義英文。

## 五、拼接碎片（concat_fragment 47 條）同建議改整句模板
已照碎片譯，令拼出嚟英文通順（加前後空格、去全形標點）。以下位置程序拼接會出問題，建議改模板：
1. `game/econ/store_view.gd:241-242`：`"來自 " + "、".join(src)` → 英文要用 ", " join；建議模板 `From: {list}`。
2. `game/market/mk_ops.gd:703`：`nm + "（少產 " + "、".join(parts) + "）"` → 收尾全形「）」寫死喺程式；建議模板 `%s (less output: %s)`。
3. `game/game_impl.gd:413` 離線收益 `"離線收益：" + "，".join(...)`：英文用 ", "。
4. `game/limbo/lb_run.gd:1204/1214/1216`：`"造（" + cost + "）"`、`"包好玻璃瓶 ×2（" + … + "）"` 收尾全形括號寫死；建議模板 `Make (%s)`、`Wrap Glass Bottles x2 (%s)`、`Hook Up Battery x1 (%s)`。
5. `native/scare_squad.gd:213`：`"、".join(names)` 填 {n} → 英文用 ", "。
6. `native/scare_squad.gd:423`：「傳說升級！」+ LVTWIST 直接黐埋 → 英文「Legend leveled up! 」已加尾空格；建議模板 `%s %s`。
7. `ui/battle_select/bt_select.gd:57`：`"Lv%d・%s%d"`（鬼力後面冇空格）→ 英文會變 "Ghost Power120"；建議 `Lv%d · %s %d`。
8. `native/scare_squad.gd:410-413`：`{v} 千人睇過`／`{v} 萬瀏覽`／`{v} 萬人討論` 嘅 v 係「千／萬」單位小數，英文冇「萬」：暫譯 "{v}K views"、"{v} x 10K views"、"{v} x 10K people talking"；**建議程序按語言換算成完整數字**（例 12.3萬 → 123K）。
9. `ui/scare_select/sc_select.gd:143`、`native/scare_squad.gd:492`：「最多帶{n}隻」{n} 填中文數字（_cn／CN）→ 英文要填阿拉伯數字。
10. `native/scare_squad.gd:405`：room 預設「二十三樓」填入「{who}話喺{room}見到嘢」→ 英文 "on 23rd Floor" 缺 the；該句（其他 part）譯時請寫 "on the {room}" 或程序填 "the 23rd floor"。
11. `game/kpi/kpi_ui.gd:314-324`：tx 逐段 `+=`，已喺各段句尾加空格（Bribe failed: gift returned. 等）。
12. `game/barracks/bk_data.gd:297`、`bk_ui.gd:95`：「清剿隊長・」+ 區名 → "Sweep Captain · " 已含空格；`bk_data.gd:191` trim_prefix("野外區") 用中文前綴去頭，英文區名前綴係 "Wild Zone: "（G1），程序要改用英文前綴。
13. 純開發除錯訊息（mk_fun_ui.gd:314-320「牌出界 %s」等 5 條）：照譯，建議唔入翻譯表。

## 六、要拍板／交程序組（唔使老闆拍板嘅已自行處理）
- 要老闆拍板：0 項（芒果／青檸一項屬中文組可順手確認）。
- 交程序組：上面第一節映射、第二節 flag、第五節模板 13 項；全形空格／★ 等符號字型確認。
