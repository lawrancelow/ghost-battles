# 英文第六批（介面 ui）part 3 譯者筆記 — 2026-12-02

範圍：`batch6/in_3.json` 1191 條（rebuild/rb、rts 全套、scare、settings、sortie、soul 全套、station、tavern、tower、village、yinbing、zone、native/battle、bonds、chatter、daily_*、game、ghoststreet）。
輸出：`en/batch6/ui_p3.json`（1191 條，key 次序同輸入）。工作檔：`en/batch6/work_p3/`（chunks/c00–c13.py 以輸入序號做 key，build.py 合併）。核對：`en/batch6/check_p3.py`。

## 核對結果
- 條數 1191＝1191，0 漏、0 空，key 次序一致。
- %s／%d／%.1f／%02d／%% 逐條次序一致；\n、[b]/[color]/[font_size] BBCode、HTML 標籤（含屬性）逐條一致。
- CJK 殘留＝0（照留中文嘅 21 條除外）；非 ASCII 只有 — · ~ 【】★（★ 係原句已有，程式亦會自己拼 ★／☆）。
- 勿用詞（glossary 勿用欄＋D7）＝0。
- 照留中文 21 條：dict_key 15＋internal_cmp 2（「不怕」「打卡」）＋程式 ID／比較用 4（見下「照留」）。

## 新定譯名（請補 glossary，UI 批）
| 中文 | 英文 | 備註 |
|---|---|---|
| 品（凡魂／靈鬼／煞鬼／鬼王／冥君／幽皇） | Common Soul／Spirit／Wraith／Ghost King／Nether Lord／Shadow Emperor | 框色灰藍紫金；鬼王＝王牌 ace |
| 下品／中品／上品 | Low／Mid／High（grade） | 「每品分下中上」＝Low, Mid and High grades |
| 職業 坦克／戰士／刺客／射手／法師／輔助（醫） | Class: Tank／Warrior／Assassin／Marksman／Mage／Support（Healer） | 短描述：Tanks for the team／Melee brawler／Dives the back row／Ranged picks／Ranged AoE／Buffs / control／Heals & revives |
| 陣容／一鍵上陣／陣容預設 | Lineup／Auto Team／Lineup Presets | |
| 軍師／王牌／王牌技 | Strategist／Ace／Ace Skill | 天生王牌＝born ace |
| 羈絆／隊伍組成／應對度 | Bonds／Team Mix／Coverage | |
| X系（屍／魂／紙紮…） | X type | 「同系」＝same-type |
| 連嚇／失神／追嚇 | Chain Scare／Dazed／Follow-up Scare | 對路＝Effective |
| 魂魄／散魂／精魄／冥火 | Souls／Stray Souls／Essence／Netherfire | 主魂／副魂＝Primary／Secondary；本鬼魂魄＝own souls |
| 祭壇（招魂台） | Altar (Summoning Platform) | 招降＝Recruit；升職＝Promote；融合＝Fuse；突破＝Breakthrough；分解＝Dismantle；招雜鬼（分頁）＝Commons |
| 主技／副技／被動／專長一二 | Main Skill／Secondary Skill／Passive／Specialty 1／2 | 三圍＝Stats |
| 職級 試用／正式／主任／合夥人 | Temp Ghost／Permanent Ghost／Team Lead／Partner Ghost | 跟 glossary I3（經理、總監喺其他 part） |
| 入職通知書／升職信／落魄村印 | Offer of Employment／Promotion Letter／Village Seal | 勞工假＝Labor Day off |
| 怨氣（據點每日） | grudge（full／half／spent） | 同陣營素材「怨念 Grudge」同字根，意思唔撞 |
| 據點／駐點辦事處／主任（駐點） | Stronghold／Field Office／Office Head | 圈＝Ring；近郊／荒野／深處／絕地＝Outskirts／Wilds／Deep Wilds／Deadlands |
| 抄功課 | Copy Homework | 掃蕩功能，保留梗；印章「已抄」＝Copied |
| 王座重遊 | Throne Rematch | |
| 出擊／攻佔／親征（親自出征）／迎擊／守村／王戰 | Sortie／Capture／Lead Assault／Intercept／Defend Village／Boss Fight | 迎戰鬼潮＝Face the Ghost Tide；惡鬼＝Evil Ghosts；凱旋＝Victory |
| 鬼力／戰力／出擊兵力 | Ghost Power／Power／sortie strength | 建議戰力＝Recommended Power |
| 陰兵 單位「隊」 | ghost troops，squads | 遊魂兵＝Wandering Soul troops（J2）；名鬼帶隊＝Famous Ghost Leads |
| 陰兵階級／編制 | Grunt／Soldier／Guard／Elite Guard；Formation：Balanced／Shield-Heavy／Bow-Heavy／Medic-Heavy | 兵器檔＝Weapons Stall |
| 冤家／和好／死對頭／同仇敵愾 | Frenemies／Made Up／Archrivals／United Front | |
| 回陽間（地標）／夜班嚇人／樓裡有鬼／陰陽交界 | Back to the Living World／Night Shift Scares／Ghost in the Building／Between Worlds | 陽間站崗跟 batch1＝Living-World Patrol |
| 無名義山／破塔樓／紙錢陣 | Nameless Burial Hill／Ruined Tower／Hell Money Maze | 跟 batch1 地標名 |
| 地府科技／小鬼（夜市）／收藏家 | Underworld Tech／Imp／Collector | |
| 普通包子 | Plain Bun | 跟 batch1 |
| 嚇人力（站崗）／怕（樓，怕意） | Scare Power／Dread | |
| 二級廠 | Tier 2 Workshop | |
| 戰鬥狀態（頭頂）| Rooted、Slow、Vulnerable、Armor Break、Wounded、Fleeing、Guard、Fear Locked、Burn、Poison、Clawed、Yin Energy、Airborne、Dazed、ATK Up／Down、Swift、Fortified、Heal Boost、Taunting／Taunted、Sluggish、Weak in the Knees、Fright Leap、Charmed | 腳軟、嚇彈起跟 glossary J1 |
| 屬性短寫 力／智／武 | STR／INT／MGT | 全寫跟 J1 Strength／Intelligence／Might |

**偏離 glossary（請統籌定）**：J1 寫「迷魂 charm」。但 ab_icon 有兩個狀態：迷魂（亂走亂撞）同 迷惑（轉頭打自己人）。我譯 迷魂＝**Confused**、迷惑＝**Charmed**，應對說明「免疫光環、迷魂」＝immune to auras and confusion。建議 J1 改「迷魂 confuse／迷惑 charm」。

## 換梗／難處理
1. #1078/1079 留聲機：《夜上海》斷弦聽落似《夜加班》→ "Shanghai Nights" sounds like "Overtime Nights"。
2. #1161「冇週末，只有週七」→ "We don't even get weekends, just Workday Seven."
3. ab_icon 嘅「ch」一字圖示（生、散、召、反、壓、霸、變、襲、迷、神、疾…）：圖示圓圈只容一個字，英文暫用單一字母／符號（+、S、M、T、F、U、R、A、C…），有重複字母。建議英文版用貼圖（ab_icon.gd 已支援 res://art/ab/<key>.png）。
4. #1168「MC 被退回」：美國人唔識 MC，改 medical certificate。
5. #602/666「冇勞工假」→ No Labor Day off。
6. （佔位）對白（rb.gd:703–706）照譯成 "(Placeholder) ..."，等正式稿。

## 照留中文（非 flag，但係程式 ID／比較用，請程序組處理）
- #436 so_data.gd:100 `"出擊·"+key`：sid，RTS.op_for 用嚟搵行動。
- #485 soul2.gd:291 `"王座·"+k`：同上。
- #909 zone_data.gd:259 `L("分區")+"·"+nm` 寫入 `s.cleared[sid2]` 做**存檔鍵**——切語言會令存檔對唔上。建議 ID 唔好經 L()，顯示另用譯文。
- #844 landmark.gd:174 `lk.contains("第一章")`：字串比較。
- 另外 internal_cmp：#250「不怕」+wd（abil.gd:1379 顯示＋比較共用）、#344「打卡」（rts_view.gd:454 顯示 L("打卡")）——建議拆顯示鍵：不怕%s＝Unfazed by %s（同 #908 一樣）、打卡＝Clocked In。

## 同一中文鍵被兩處共用、意思唔同（必須拆 key）
| 字 | 用處 A | 用處 B | 我嘅取捨 |
|---|---|---|---|
| 分 | ab_icon clone 圖示字 | st_street.gd:81「+N/分」每分鐘 | min |
| 快／慢 | ab_icon 攻速／減速圖示字 | prefs.gd:13 SPEED_NAME | Fast／Slow |
| 盾 | ab_icon st_shield 圖示字 | chain_panel.gd:27 SLOT_N 盾牌短名 | Shield |
| 手 | rts_view.gd:861 手動徽章 | chain_panel.gd:27 SLOT_N 手持短名 | M（手持格會錯）|
| 攻 | ab_icon st_atk 圖示字 | eq_ui.gd:17 STW atk | ATK |
| 升職 | soul_fx 印章 | soul_ui TABS 分頁 | Promote |

## 建議改整句模板（拼接唔通／標點寫死）
1. ab_card.gd:277 `"、".join(wn)`；abil.gd:463/467、soul_codex.gd:359/365、zone_battle.gd:777–778、soul2.gd:358、so_view.gd:130 等大量 `"、".join` → 英文要 ", "。so_data.gd:353–354 `"，".join`、soul_data.gd:681 `"；".join` 同理。
2. ab_card.gd:336 `"✘ %s：%s%s → %s"`（全形冒號＋"／".join）→ 模板 `"✘ %s: missing %s → %s"`。我把「缺」譯 "missing "（帶尾空格）。
3. ab_card.gd:330 `"%s（%s%s）"` 全形括號 → `"%s (%s%s)"`。
4. sc_ops.gd:68/149 `L(name)+" "+L("的手機／的電腦")` → 英文變 "Ah Ken 's Phone"。建議模板 `"%s的手機"`＝"%s's Phone"、`"%s的電腦"`＝"%s's Computer"。
5. sc_ops.gd:117 `"・"+L("算「")+word+"」"` 尾「」」寫死 → 模板 `"算「%s」"`＝`counts as "%s"`。
6. sc_ops.gd:114、sc_run.gd:233 `L("冷卻")+" %d "+L("秒")`；sc_fast.gd:82 `str(n)+"秒"` → 模板 `"冷卻 %d 秒"`＝"Cooldown %ds"。我把「秒」譯 "s"。
7. sc_tag.gd:40–41、native/scare.gd:1534 `"%d人望緊"`、`"冇人信×%d"`：未包 L，而且用 ×；英文 "%d watching"／"Nobody believes x%d"。
8. abil.gd:1570 `name+"碎"` → " Shard"（已帶前置空格）。
9. tv_gen.gd:39/77 `"阿"+名字單字`：英文需要羅馬拼音名池（glossary J3 NICKS），唔可以「Ah 」+中文字。
10. soul_codex.gd:315 `【%s】` 填 ci.zh（坦／戰…中文單字）→ 英文應填職業全名或縮寫。
11. soul_data.gd:384、soul_fx.gd:128 傳入 "½"／"¼"（非 ASCII）→ 英文傳 "1/2"／"1/4"。
12. tw_run.gd:333 `"%s 樓｜%s%s｜𨋢內 %d 人%s"`＋`"｜去 "`（全形｜；我改 " | "）；tower 一系列句（tw_logic、tw_draw、tw_run 狀態）未包 T/L，要包先會顯示英文。
13. ghoststreet.gd:600 `"燒好了！"+e.eff+"。"` 尾全形句號寫死 → 模板 `"燒好了！%s。"`＝"All burned! %s."。
14. ghoststreet.gd:194/786 `eff.replace("下一場出征：","")`：英文 eff 前綴我統一 "Next battle: "（#1075、1125、1128、1131），replace 鍵要同步用英文。
15. rts.gd:580 `tx.begins_with("提示")` 比較中文字面；英文 "Tip" 會失效 → 改用旗標。
16. rts_view.gd:160/183、soul_* 多處句首全形空格（　）：英文已改兩個半形空格。
17. ab_icon「ch」一字圖示（見上「難處理 3」）。
18. native/*.gd（battle、bonds、game、ghoststreet、chatter…）大量字面字串未經 L()/T()，程序組要包先會出英文。
19. abil.gd:95–102 SYS[].why 原因短句（#246、247、282–290）：未見顯示位，照譯；#247 跟 J3 用 "A phone is what killed them"。

## 交中文組
1. #639 同 #727 突破說明矛盾：#639「★1、★3、★5 主技升級；★2、★4 副技升級；★3 換進階立繪」，#727「★1 主技、★2 副技、★3 換立繪、★4 副技再升、★5 主技再升」（★3 有冇主技升級？）。英文照各自底本譯。
2. rb.gd:703–706 仲係（佔位）對白。

## 要拍板
1. 品級六階英文名（Common Soul／Spirit／Wraith／Ghost King／Nether Lord／Shadow Emperor）——要同 part 1–2、4–6 對齊。
2. 迷魂＝Confused／迷惑＝Charmed（改 J1）。
3. 4 條 ID 字串照留中文（見上），定請程序組改程式。
