# 英文第四批 part 5 譯註（chatter_data.json 名鬼閒聊，n30_kasaobake → pocong）

- 輸入 `batch4/in_5.json` 832 條（31 隻鬼，每隻約 20 句：日常 0–8、夜／晨、地點 p:、win、lose、new、boss、arc 三連、hr、rival）。
- 輸出 `en/batch4/chatter_p5.json` 832 條；工作檔 `en/batch4/work_p5/`（tr_a–d.py 譯文、build.py 組裝、groups.json 分組）；核對 `en/batch4/check_p5.py`。
- 同一句（同一 index）嘅 [0] 粵語版 key 同 [1] 國語版 key 用同一英文（英文只有一個模式）。`chatter.b710d76075`（Mae Nak 贏咗「今晚加菜」）同 gen[14] 共用，一個譯法。
- 核對：條數 832＝832、0 空、佔位符（{N}）逐條一致、CJK 殘留 0、非 ASCII 0（只准 — · ~）、跨鬼完全相同句 0。

## 譯名（全部跟 glossary，冇新定專名）
- 鬼名跟 E 表／H3：Kasa-obake、Kuchisake-onna、Lightning-Rod Ghost、Durian-Bonk Ghost、Mae Nak、Klutz Ghost、Nopperabo、Pelesit、Phi Am、Polong、Broke Ghost、Rokurokubi、Shanxiao、Snakebite Ghost、Food-Poisoning Ghost、Debt-Collector Ghost、Tikbalang、Vetala、Headless Ghost、Elephant-Flattened Ghost、Died-Laughing Ghost、Scared-to-Death Ghost、Chain-Smoker Ghost、Yaksha、Choked-on-Dinner Ghost、Coconut-Bonk Ghost、Yuki-onna、Heatstroke Ghost、Selfie-Fall Ghost、Penanggal、Pocong。
- 台詞內被提到：Scaredy Ghost、Gambler Ghost、Cheapskate Ghost、All-You-Can-Eat Ghost、Frostbite Ghost、Rage-Quit Ghost、Short-Circuit Ghost、Chochin-obake、Kappa、White Bone Demon、Black Impermanence、Hanba、Hungry Ghost King、Meng Po、Sister Ceiling、Paige、Banshee、Pontianak、Bryan、Boss Pong、Ms. Sinn。
- 地點／物品：Bun Shop、Warehouse、Lumber Yard、Sticky Rice Paddy、Overworked Ghost Market、coffin boards、Longevity Buns、ghost troops、Hell Money；湯圓＝tangyuan（跟第三批）、豆花＝tofu pudding（跟第三批）；aircon、lift 照大馬特色詞（D7）；普通凍檸茶＝iced lemon tea（非 Mae Nak 梗，D18）。
- **小新定（台詞用，唔係圖鑑名）**：蛇咬鬼條蛇「阿青」＝**Ah Ching**（粵拼，跟 Ah Fook／Ah Sze 格式）；Pelesit「唧」＝Chirp（跟第三批）；Phi Am 打鼾「呼——」＝(Zzz...)。

## 換梗（原梗 → 英文）
| 鬼 | 原梗 | 英文 |
|---|---|---|
| Kasa-obake boss | 未雨綢繆（終於有人講到我） | save for a rainy day |
| Kasa-obake hr | 擋雨／擋事 | keep the rain off people. And the blame. |
| Kasa-obake arc3 | 我已經在天堂 | paradise（避開 heaven，style §4 宗教詞） |
| Lightning-Rod 7 | 晴天霹靂 vs 雨天霹靂 | a bolt from the blue → mine came from a storm cloud |
| Lightning-Rod boss | 打鐵趁熱（唔好講「打」） | strike while the iron is hot（don't say "strike"） |
| Lightning-Rod hr | 我冇食煙，係我自己冒緊煙 | I don't smoke. I'm just smoking. |
| Klutz Ghost 4 | 大頭蝦／粗心大鬼 | not a walking disaster, a haunting one |
| Nopperabo 2／rival | 冇面唔驚冇面；冇面見人 vs 兩副面 | losing face；too ashamed to show my face → at least I'm not two-faced |
| Polong boss | 跳出框框（冇框得樽口） | think outside the box → no box, just a bottleneck |
| Broke Ghost boss | 開源節流 | grow income, cut spending → only the second |
| Rokurokubi 5／boss | 伸長頸等；眼光放遠 | crane my neck and wait；look further ahead |
| Shanxiao 2／boss | 過年 vs 過關；兩條腿走路 | celebrate vs survive the New Year；every strategy needs two legs to stand on |
| Food-Poisoning 6／9 | 不乾不淨食咗冇病；同宵夜有仇 | a little dirt never hurt anyone；midnight snacks and I have beef |
| Debt-Collector 8 | 債多不愁 | once you owe enough, you stop worrying. You stop. I start. |
| Headless 8／boss | 冇頭冇腦；抬起頭做人 | lost my head (just in the wrong place)；hold your head high → raised my hand |
| Elephant-Flattened boss | 壓縮成本 | squeeze costs → already squeezed |
| Died-Laughing 6／7 | 「哈」字：哈密瓜、哈欠、哈利波特；笑一笑十年少 | Hamburgers. Hats. Harry Potter.；laughter is the best medicine → overdose |
| Scared-to-Death 8 | 嚇死人咩→會 | "You could scare someone to death!" "You can. Trust me." |
| Chain-Smoker 2／rival | 煙鬼 vs 香鬼；借火 vs 借功勞 | incense enthusiast；you don't want my light, you want other people's spotlight |
| Yaksha 9 | 夜叉個名有「夜」 | In Chinese, my name literally starts with "night."（借機介紹文化） |
| Choked-on-Dinner 8／lose／boss | 食得是福；喉嚨塞（情緒）；食得落 | good appetite is good fortune（避 blessed）；all choked up；swallow this job |
| Yuki-onna 7／boss | 人肉冷氣→鬼肉冷氣；冷靜處理 | walking aircon → haunting aircon；keep a cool head |
| Heatstroke boss | project 好「熱」 | this project is really hot right now |
| Selfie-Fall 3 | 真鬼唔係殭屍粉 | Real ghosts, not ghost followers（英文 ghost followers＝死粉，同義換梗） |
| Penanggal 5／7／rival | 接生→接訂單；身首異處＝彈性上班；冇腳仔 | delivered babies → deliver orders；hybrid work；don't have a leg (body) to stand on |
| Pocong hr | 出勤→跳勤 | attendance record → "Hopped in." |

## 處理說明
- {N} 新鬼入村：中文用「他」，英文用 they／them（新鬼可能係女鬼）。同一事件會有多隻鬼同時反應，所以 new 句開頭逐隻換（{N}'s here? / {N} moved in? / A newcomer named {N}? …），避免同場一模一樣。
- 數字照 style §6：台詞內用英文單詞（three thousand、forty-five-degree、twenty-six degrees）。
- Yaksha rival「佢改摸自己個波」：英文 "touched his own ball" 有歧義，改 "went back to dribbling his basketball"。
- Mae Nak「OT」→ overtime（英文讀者較清楚）；裂口女 boss「OK 啦」保留 "OK lah"（大馬味，梗靠佢）；榴槤「熱氣」＝heaty（大馬英文通行）。
- 椰子砸死鬼「力道等於一台鼠鹿」：照直譯 one whole mouse deer（大馬動物，荒謬感保留）。
- 冇 internal_cmp／dict_key／concat_fragment 條目。

## 要拍板
- 無。
