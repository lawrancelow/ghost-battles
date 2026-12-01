# 英文第四批 part 4 譯註（chatter_data.json 名鬼閒聊，838 條）— 2026-12-02

範圍：`batch4/in_4.json` 838 條，全部係 `data/nat/chatter_data.json` 的 `CHAT_DATA.named`（餓鬼王尾 8 條、黑無常、老殭、孟婆，同 n30_* 共 28 隻名鬼：Aswang、白骨精、Banshee、Orang Bunian、倀鬼、車禍鬼、撐死鬼、提燈妖、Churel、打機猝死鬼、膽小鬼、電死鬼、吊死鬼、凍死鬼、賭鬼、餓者髑髏、Genderuwo、孤寒鬼、鬼新娘、旱魃、般若、Hantu Galah、Hantu Raya、Jenglot、Hantu Jerangkung、酒鬼、河童、唐傘妖頭幾句）。
輸出：`en/batch4/chatter_p4.json`；工作檔 `work_p4/`（`tr/c1–c5.txt` 逐條譯文、`build.py`、`dump.py`）；核對 `check_p4.py`。

## 核對結果
- 條數 838＝輸入 838；0 漏 0 空；`{N}` 佔位符逐條一致；CJK 殘留 0；非 ASCII 只有 — · ~；（冒煙）等舞台指示括號數一致。
- 不同原句譯成同一英文：0（腳本按「鬼＋句號」查）。
- 冇 internal_cmp／dict_key／concat_fragment flag。

## 做法說明
- 原檔每句係 [粵語, 中文, 標籤]；抽字後 `[i][0]`（粵語轉寫的中文）同 `[i][1]`（中文）係**同一隻鬼同一句的兩個版本**，唔係兩個角色。意思相同就用同一英文；兩版意思唔同就各自照譯（例：孤寒鬼 [9] 「生出小錢」vs「偷偷變少」、Aswang [17]「最佳特技」vs「最佳特效」、餓者髑髏 [16]、Jerangkung [19] 單複數）。
- 標籤（夜／晨／win／lose／new／boss／rival／hr／arc／p:xxx）用來定語境：new 句的 `{N}` 一律用 they/them（新鬼性別不定）。
- 「{N}進村？」原文 28 隻鬼同一開頭；英文換咗多種開頭（moved in / is here / just arrived / New player {N} has joined! 等，貼角色口吻），避免機械重複。同理「冼小姐說／龐總說」開頭亦做咗變化。
- 角色口吻跟 batch3：老殭＝this official（第三人稱，全條）；孟婆＝this old woman（同 batch3 p1）；黑無常極短句、無感嘆號；倀鬼叫阿福「Boss」；Hantu Raya 叫主人「Master」。
- 名詞跟 glossary：Bun Shop、Coffin Shop、Sticky Rice Paddy（句中小寫 the sticky rice paddy）、warehouse、Foreman、joss furnace、Hell Money、Underworld Bank、Ms. Sinn、Boss Pong、Paige、Sister Ceiling、aircon、LRT、teh tarik、longevity buns、Tiger's Thrall（「為虎作倀」＝Leads prey to the tiger）、圖鑑鬼名（Kasa-obake、Chochin-obake、Rokurokubi、Nopperabo、Yuki-onna、Kappa、Tikbalang、Shanxiao、Jenglot、Toyol、Pontianak、Hanba、Hungry Ghost King、Died-Laughing Ghost、Broke Ghost、All-You-Can-Eat Ghost、Heatstroke Ghost、Frostbite Ghost、Lightning-Rod Ghost、Water Ghost）。同村鬼互相稱呼當人名用，唔加 the。

## 新定譯名（建議補 glossary H 節）
| 中文 | 英文 | 備註 |
|---|---|---|
| 唐伯（糖水） | Uncle Tong | 白骨精句；糖水＝sweet soup |
| 老白（黑無常叫白無常） | Old White | **part 3 有白無常叫「老黑」，請統籌對齊**：建議老黑＝Old Black |
| Bryan 叫黑無常「小黑」→「黑哥」 | "Inky" → "sir" | 避開 Blackie 等英文膚色貶稱；笑點保留「暱稱降格→即刻改尊稱」 |
| Mukabuku（孟婆） | Mukabuku | 照留（馬來文 muka＋buku＝face book，本身係梗） |
| Zoom-bie | Zoom-bie | 照留 |
| 大老二／鋤大D | Big Two | 英文通行名 |
| 步操隊 | drill team | |
| 宵夜 | late-night supper | |
| 掛機（打機猝死鬼） | AFK → "permanently AFK" | 中文掛機／掛了雙關，換成英文 AFK 梗 |
| 最佳員工獎 | Employee of the Month | |

## 換梗／難處理
1. 白骨精「人家說我是妖。我說：我叫『精』，有執照的」：妖／精分別英文冇對應 → "People call me a monster. Excuse me, the title is 'Demon.' It's on my license."（借圖鑑名 White Bone Demon）。
2. 白骨精「怎樣遮骨／怎樣露骨」：露骨雙關 → "How to Cover Your Bones" / "Bare to the Bone"。
3. 骷髏鬼「瘦到見骨／骨到見瘦」倒裝 → "People say someone's 'all skin and bones.' I skipped the skin."
4. 餓鬼王「民以食為天。我的天五百年沒開過」：避開 heaven（style §4 禁宗教詞）→ "food is the people's whole world. My world's been closed for five hundred years."
5. 旱魃「人家說求雨，我是反面教材」：避開 pray → "People do rain dances. I'm the reason they have to."
6. 凍死鬼「冷到／冷死」→ "freezing to death. I actually did."；「冷靜」→ "chill out. I'm already chilled. To death."
7. 打機猝死鬼「升級了——升天」：避開 heaven → "leveled up—all the way up."
8. 吊死鬼「少說兩句」→ "hold my tongue"；「咬字不清」→ "not tied. Bitten."；「感染力」→ "very infectious"（被口水噴到）。
9. 河童「小黃瓜卷」→ 用日文 kappa maki（河童卷，順便介紹文化）。
10. 鬼新娘「我已經過了一百年」（粵：過咗時候一百年）→ "I'm a hundred years past 'about time.'"
11. 餓者髑髏「精簡架構／淨低骨架」→ "lean, bare-bones structure... down to the bones."
12. Hantu Galah 自稱竹竿（galah＝竹竿）→ "I am the bamboo pole."
13. 孤寒鬼 #581「有人借我錢，我會馬上還，他不會借第二次」：原文邏輯本身有歧義，照字面譯，冇加料。

## 要統籌／中文組留意（唔使老闆拍板）
1. **旱魃性別**：#457 [0] 寫「他」、[1] 寫「她」；batch3 劇情英文旱魃係 he（"His eyes well up"）→ 兩版都譯 him。如中文組定女性，英文跟改一處。
2. **小紙性別**：提燈妖 #294 [0]（粵轉中）寫「他自己的衣服」，[1] 寫「她」；小紙係女，英文兩版都用 her。
3. 白無常／黑無常互稱（老白／老黑）同黃金拍檔句喺 part 3，請合併時對齊 Old White／Old Black。
4. Bryan「掉了球」喺 Aswang、膽小鬼兩隻鬼都出現（原文就係），英文膽小鬼版改寫成 "His ball went flying, though." 免同句。
