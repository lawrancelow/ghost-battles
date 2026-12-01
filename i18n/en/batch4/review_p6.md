# 英文第四批 part 6 獨立審稿（chatter_p6）— 2026-12-02

- 範圍：`batch4/in_6.json` 1302 條（Pocong／Pontianak／天花姐／Toyol／小紙 named 線、pair 0–21、存在感系統 PRES_*、24＋18 頭目 taunts、6 組 raid、招募首句、tavern 口頭禪／死因梗／姓名碎片／有名字鬼生平／燒錢寄件人）。
- 逐條對照繁中、粵語、speaker、refs（pair 角色配對同 PRES_TXT 講者查咗遊戲現行檔 `chatter_data.json`、`presence_data.gd`）；對照 DECISIONS 1–32、glossary v4、style、batch1 names、batch3 story／CONSOLIDATE。
- 備份：`chatter_p6_before_review.json`；工作檔備份 `work_p6/_before_review/c01–c05.tsv`。必改已同步寫入 `work_p6/c0*.tsv`，用譯者 `merge.py` 重新合併。
- **總評：必改 20 條、建議 6 條、要老闆拍板 0 項。** 整體質素高：口吻分得清（龐總官腔、Bryan Bro、老殭 this official、孟婆 this old woman、系統 dear~），D22／D27／D32 全部守住，換梗（五個字、jump、no conflict, all interest、I do）處理得好。必改主要係同前批叫法不一致（Pontianak 笑聲、香蕉園、刨椰寮、保安阿伯）同幾句直譯腔。

## 必改（已改入 chatter_p6.json 同工作檔）

| # | key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|---|
| 18 | chatter（pontianak[14]） | Bryan 問我電話號碼。我給了他——香蕉園的地址。 | ...I gave him one—the address of the banana grove. | Bryan asked for my number. I gave him something better—the address of the Banana Plantation. | 香蕉園 batch1／batch3 定 **Banana Plantation**；"gave him one" 對住 number 唔通 |
| 26 | pontianak[19][0] | 龐總走過香蕉園，走得很快…… | ...walked past the banana grove... | ...walked past the Banana Plantation very fast... | 同上，地名統一 |
| 27 | pontianak[19][1] | 同上（國語版） | 同上 | 同上 | 同上 |
| 33 | pontianak[9] | 天黑了，香蕉園是我的舞台。 | The banana grove is my stage. | Night's fallen. The Banana Plantation is my stage. | 同上 |
| 133 | pair[13] B（Hantu Galah） | 我站在地上都看得到你。 | I can see you standing on the ground. | I can see you without even leaving the ground. | 錯譯：原意係「我腳踏地都望到你（我夠高）」，舊譯讀成「我見到你企喺地上」，笑點冇咗（A＝轆轤首伸頸到二樓） |
| 365 | PRES_TXT.redeem[2] | 昨晚那個保安阿伯，跟他女兒說…… | Last night that old security guard told his daughter... | Last night, Security Uncle told his daughter, "..." He remembers me. | glossary：保安阿伯＝**Security Uncle**（統籌 12-02） |
| 470 | zb_chengsi.lose[2] | 我一口一盤，你一回一輸。 | I clear a plate a bite. You lose a round a try. | A plate a bite for me. A loss a round for you. | "a round a try" 唔通；改成對稱節奏，笑點留句尾 |
| 549 | zb_huang.lose[1] | 你的 KPI，我看了都不想看。 | I looked at it, and I didn't want to look. | Your KPI? I took one look and wished I hadn't. | 直譯腔、意思自相矛盾 |
| 606 | zb_laojiang.idle[4] | 本官的俸祿呢？……你這麼窮，算了。 | ...You are this poor? Never mind. | Where is this official's stipend? ...Poor as you are? Never mind. | "You are this poor?" 唔自然；保留老殭書面腔 |
| 741 | zb_pontianak.defeat[0] | 呵……（笑聲停了）…… | Ho... | Hee... | Pontianak「呵呵呵」batch1／batch3 一律 **Hee hee hee**（story.2a1568fc9b、c35d2d9058、5ff51fef9b 等）；"Ho ho ho" 英文係聖誕老人笑聲，出戲 |
| 742 | zb_pontianak.defeat[1] | 呵呵…… | Ho ho... | Hee hee... | 同上 |
| 743 | zb_pontianak.idle[0] | 呵……呵……呵…… | Ho... ho... ho... | Hee... hee... hee... | 同上 |
| 746 | zb_pontianak.idle[3] | 今晚又要留下來加班了？呵呵呵。 | ...Ho ho ho. | Staying late for overtime again tonight? Hee hee hee. | 同上 |
| 751 | zb_pontianak.lose[0] | 呵呵呵……就這樣？ | Ho ho ho... | Hee hee hee... that's it? | 同上 |
| 752 | zb_pontianak.lose[1] | 呵呵呵，你又說「走不開」？ | Ho ho ho. | Hee hee hee. "Couldn't get away" again? | 同上 |
| 755 | zb_pontianak.lose[4] | 笑聲很遠，代表我很近。呵呵。 | ...Ho ho. | The laughter is far, which means I'm near. Hee hee. | 同上 |
| 758 | zb_pontianak.lose[7] | 呵呵呵呵……別回應我…… | Ho ho ho ho... | Hee hee hee hee... don't answer me. You can't afford to answer. | 同上 |
| 759 | zb_pontianak.rematch[0] | 呵呵，這次終於準時了？ | Ho ho. | Hee hee. On time for once? | 同上 |
| 927 | cap.1.A.idle[2] | 刨椰寮？你連椰樹都爬不上去。 | A coconut-grating shack? | A Coconut-Grating Hut? You can't even climb a palm tree. | 刨椰寮 batch3 定 **Coconut-Grating Hut** |
| 1045 | raid.3[2] | 把你的蕉葉糯米卷全弄濕！ | ...banana-leaf sticky rice rolls! | Let's soak all your Banana-Leaf Sticky Rice Rolls! | 物品名 batch1＝Banana-Leaf Sticky Rice Rolls，台詞引用物品名用大寫（同 Travel Packs、Misty Valley Tea 一致） |

（# ＝ in_6.json 序號＝工作檔行號。）

## 建議（未改）

1. **#587／#590 老守墓伯「年輕人」＝Young man**：頭目台詞對住玩家，女主版都會見到；可改 Youngster／Young one。batch3 CONSOLIDATE 已有 "Young man, fight first..." 先例，所以唔列必改，交統籌睇要唔要全庫統一。
2. **#1031 raid.0「包場」＝booking out**：偏英式，美式可寫 "We're taking over the whole Overworked Ghost Market!"。
3. **#405「公司群組裡的一個成員」**："one of the members in the company group chat" 略囉嗦，可寫 "I feel like a member of the company group chat. There, but nobody ever tags me."
4. **#1038 raid.1「影響力」＝influence**：遊戲 UI 有「影響力 −%d」資源詞（strings_ui，未譯）；UI 批定咗英文名之後，呢句要跟（例如 Influence）。
5. **#513 古道餓鬼「你輸死在峽口」＝You're losing to death at the pass**：對仗保住但略生硬，可考慮 "You'll lose yourself to death at the pass."
6. **跨批（非本 part）**：batch3 `en/batch3/story_p4.json` 嘅 `fem.00dbed631e`、`fem.f6de9f20bb`（女主版 Pontianak「呵呵呵」）仍寫 "Ho ho ho"，同男主版／其他 Pontianak 嘅 Hee hee hee 唔一致，建議統籌合併時一齊改 Hee hee hee。
（另：PRES_TXT 小紙台詞寫死「少爺」，女主玩到存在感危機會見到 Young Master；中文底本同 presence.gd 都冇女主替換，屬程序／中文組事項，英文跟底本。）

## 譯者筆記覆核
- notes_p6 第 3、4 節（dict_key／internal_cmp 照留中文：寄件人、主旨、內文、系統、王、藍、紫；「好」「關」一 key 多用；姓名拼接次序；Hoh／Hou 避開 Ho；{g} 句號）全部核實合理，屬程序組事項，同意。
- 新定譯名（Presence、Fade-Out Processing、grace period、go permanent、Legend Buzz 等）同 D32 一致，建議統籌補入 glossary。
- 譯者自報「要老闆拍板：無」——同意。

## 要老闆拍板
- 無（0 項）。

## 改後核對
- `merge.py` 重新合併：1302／1302。
- `check_chatter_p6.py`：來源 1302、譯文 1302、**錯誤 0**、提示 1（`premises` 被 -ise 拼寫規則誤報，原句無改，屬正常）、同組撞句 0。
- 另跑：key 次序同改前一致；改動 20 條；全部條目 {n}/{N}/{d}/{list}/{c}/{g} 佔位符同改前一致；空值 0；非 ASCII 字元（— · ~ 【】以外）0。
