# 英文第四批 part 4 獨立審稿（chatter_data.json 名鬼閒聊，838 條）— 2026-12-02

## 總評
- 838 條逐條睇晒（餓鬼王尾段、黑無常、老殭、孟婆、Aswang 至唐傘妖頭幾句共 31 隻名鬼）。
- **必改 1 項（2 條 key）**；建議 4 項（未改）；要老闆拍板 0 項。
- 整體質素高：口吻貼 batch3（老殭全條 this official、孟婆 this old woman 同 batch3 一樣夾 I/me、黑無常極短句無感嘆號），換梗大多好笑又自然，笑點放句尾；DECISIONS 32 條、glossary 用詞（Ms. Sinn、Boss Pong、Bun Shop、sticky rice paddy、Uncle Tong、new 句 {N}＝they、Bro 冇出現喺非 Bryan 角色）全部符合。

## 必改（已改入 chatter_p4.json，並同步 work_p4/tr/c1.txt 第 17 行；第 18 行係 ^ 跟住變）

| key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|
| chatter.b58ee34255（heiwu[15][0]）／chatter.57c1ee4d9c（heiwu[15][1]） | Bryan 叫我「小黑」。我看了他一眼。他之後改叫我「黑哥」。 | Bryan called me "Inky." I looked at him. Once. Now he calls me "sir." | Bryan called me "Impy." I looked at him. Once. Now he calls me "sir." | 違反 DECISIONS #32（黑無常相關稱呼避開任何膚色貶義）。美國黑人俚語有 inky-dink／inky-dinky 指「膚色特別深的人」，帶負面含意（Green's Dictionary of Slang）；黑無常立繪係黑面，"Inky" 會被讀成膚色花名。改用 Impy（由 Impermanence 縮出嚟，帶 imp 小鬼仔味），保留「暱稱降格 → 一眼之後即刻改尊稱 sir」嘅笑點，同顏色無關。 |

> 譯者 notes_p4.md「新定譯名」表仲寫住 "Inky"，合併／寫 glossary 時請跟本審改做 Impy。

## 建議（未改，統籌決定）
1. **chatter（mengpo[3]）孟婆「年輕人，少喝點拉茶」／（laojiang[6]）老殭「年輕人，走路要兩隻腳一起」**：現譯 "Young man"。閒聊可能喺女主版出現，原文「年輕人」冇性別；建議改 "Young one,"／"Youngster,"，避免女主版變「年輕男人」。
2. **heiwu[4]**「話少不代表沒話說。代表說完你會怕。」現譯 "Saying little doesn't mean I have nothing to say. It means once I say it, you'll be scared." 對黑無常（極短句）偏長，可收成 "Few words doesn't mean nothing to say. It means you won't like hearing it." 或 "Quiet isn't empty. It's a warning."
3. **n30_changgui[6]**「我最會擦鞋」：粵語「擦鞋」＝拍馬屁，英文 shoe-shiner 冇呢層。建議 "I'm a world-class bootlicker. I used to polish the tiger's claws. Now I polish Boss Pong's shoes."
4. **n30_chehuo[15]**「我考緊紙紮車牌」：現譯 "I'm taking my paper driving test." 容易讀成「筆試」，而下一句正正講 written test，會撞。建議 "I'm going for my paper-car license."

## 唔使老闆拍板，留意事項（同譯者筆記一致，我覆核過）
- 旱魃代詞：底本 [0]「他」、[1]「她」，英文兩版用 him，跟 batch3 一致；中文組定性別後再跟。
- 提燈妖句小紙代詞：英文用 her（小紙係女），正確。
- 黑白無常互稱：part 4 黑無常叫白無常 Old White，part 3／part 6 白無常叫 Old Black，已對齊 DECISIONS #32。

## 核對（改後重跑 check_p4.py ＋ build.py）
- 條數 838＝輸入 838；0 漏 0 空；{N} 佔位符逐條一致；CJK 殘留 0；非 ASCII 只有 — · ~；舞台指示括號數一致；不同原句撞同一英文 0。
- 用詞掃描：冇 queue／rubbish／takeaway／trolley／sweets／英式拼寫；冇 bro／dude／buddy／pal 誤用；冇 heaven／pray／blessed（只有 glossary 帽字 Peace Under Heaven）；冇 Hell（Hell Money 以外）。
- 改動 diff：只有上面 2 條 key。備份：chatter_p4_before_review.json。
