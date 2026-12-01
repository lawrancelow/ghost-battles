# 英文第四批 part 2 譯註（notes_p2）— 2026-12-02

範圍：`batch4/in_2.json` 1147 條（bonds_data.json 986 條：BOND_FEUDS 18 組吵架劇本＋BOND_RECRUIT 入村短劇；chatter_data.json 161 條：arch.egui 8 種性格＋arch.shuigui[0–4]）。
輸出：`en/batch4/chatter_p2.json`（1147 條，key 次序同輸入）。工作檔：`en/batch4/work_p2/`（c01–c07.py 逐段譯文、build.py、dump/show.py 上下文工具、check_p2.py）。

## 核對結果（check_p2.py，亦複製到 en/batch4/check_p2.py）
- 條數 1147＝輸入；漏 0、空 0；佔位符（{N}）逐條一致；CJK 殘留 0；非 ASCII 只有 — · ~。
- 同一場景／同一組（同一 feud、同一 recruit、同一 arch 性格）唔同位置出現相同英文：0（粵／中雙版本同一句除外，見下）。
- flags：本 part 冇 internal_cmp／dict_key／concat_fragment。

## 結構注意（交程序組／審稿）
1. **粵／中雙版本行**：feud 嘅 `end.*[n]` 同 chatter 嘅 `lines[n]` 係 [講者, 粵, 中] 或 [粵, 中] 結構，抽字時 `[n][1]`（粵版）同 `[n][2]`（中版）變成兩條 key。英文一律**同一句英文**（同一講者同一句台詞嘅兩個語言模式），唔算「兩個角色講同一句」。
2. **R 講者**：BOND_RECRUIT 入面 `R` 係輪替應答者（r 列表：小紙、餓鬼王、阿福、老殭、Pontianak 等），所以 R 台詞寫成中性口吻，冇用 Young Master 之類稱呼；底本寫「阿福，牠選了香蕉」照寫 Ah Fook。
3. `{N}`（新鬼名）英文用 they／their 避開性別。

## 跟定譯
- 冼小姐＝Ms. Sinn，「親愛的同事～」＝Dear colleague(s)~，一式三份＝In triplicate；Bryan「兄弟」＝Bro／Bros；其他鬼叫「兄弟」＝Brother（撐死鬼對 Bryan、Tikbalang）；系統「親」＝dear＋~。
- 老殭自稱 this official；黑白無常 Black／White Impermanence，「一見生財」＝Fortune at first sight；冥街＝Ghost Street；陰間新聞台＝Underworld News；陳大福＝Chan Tai Fook；壽包＝longevity bun；糯米田＝sticky rice paddy；牌坊＝memorial archway；冷氣＝aircon；外賣＝takeout；伯＝Old Uncle（唐伯＝Old Uncle Tang）。
- 鬼名全部跟 glossary E 表（Broke Ghost、Cheapskate Ghost、Gambler Ghost、Debt-Collector Ghost、Died-Laughing Ghost、Headless Ghost、Shanxiao、Sister Ceiling、Hungry Ghost King 等）。
- 餓鬼王「我的喉嚨細過針」照底本譯 thinner than a needle（D21）；技能名 Thin-Throat Food Grab 唔涉及。
- 中暑鬼／旱魃嘅凍檸茶同 Mae Nak 無關 → iced lemon tea（D5／D18）。

## 換梗／處理
| 位置 | 原梗 | 英文處理 |
|---|---|---|
| R.n30_yecha #937 | 夜叉嘅「叉」＝叉燒嘅「叉」 | 喺句內解釋：in Chinese he's "ye-cha," and that "cha" is the same "char" as in char siu. Turns out his name is edible.（無括號） |
| F10 #31 | 沒臉見（冇面＝丟臉／冇塊面） | Today I faced ten clients. Without a face. |
| F10 #38 | 比我還沒臉 | That's even less face than I've got. |
| F6 rb #534 | 最有電 | I'm the one with the most juice!（juice＝電／勁） |
| F2 #379 | 打卡 | That's called content creation. |
| F3 #418 | 套現 | cashing out |
| F3 #437–438 | 紅油「還錢」→紅色好意頭 | "PAY UP." / Red? Lucky color! |
| F11 #91/#76/#79 | 三打一，我一隊 → 原來三個包括 Bryan 自己 | Three on one—I'll be the one. … The two of us, plus you. |
| F13 #134/#161 | 越吊越痛 | what hurts more the longer it hangs? |
| F8 | 裂口女「我漂亮嗎」、般若妒忌 | Am I pretty? / Why does she get it and I don't?! |
| R.n30_diaosi #743 | 舌頭太長口齒不清 | Hewwo, evewyone, I'b da... Hang... Hangeb Ghosht. |
| R.n30_kuchisake #828 | 還好啦 | You're okay, I guess.（#831 引用同步） |
| chatter 名牌仿冒 | Gambargram、LinkedOut | 照留（本身已係英文諧仿） |
| 大馬食物 | 貓山王、D24、炒粿條、肉骨茶、椰漿飯／參巴／江魚仔、米粉 | Musang King、D24、char kway teow、bak kut teh、nasi lemak／sambal／ikan bilis、bee hoon（借此介紹文化） |
| Pontianak | sayang、Alamak | 照留馬來口頭語 |

## 拿不準／交統籌
1. **河童入村 #817「初次見面，請多多指教」**：D31 鬼首次講家鄉話要原句＋字幕，但底本係中文（冇日文原句），所以英文跟底本譯普通英文："Pleased to meet you! I humbly ask for your kind guidance!"。如統籌要加日文羅馬字（Hajimemashite, yoroshiku onegaishimasu）請通知。
2. **Pelesit #860「唧唧唧…」**：譯 Chirrup-chirrup…；lines[0]（唧唧！唧唧唧！）唔喺本 part，請合併時對齊 part 1 寫法。
3. **#829 等 recruit 少咗嘅行**（例如 kuchisake lines[2]「……」、vetala lines[2]、hannya lines[2]「你。」）喺其他 part 或共用 key，本 part 冇譯；已查原檔確認上下文接得上。
4. 小紙入村 #983 底本「少爺」：男主版照譯 Young Master；女主版由程序 `{n}` 替換機制處理（chatter.gd qa54），唔使另譯。

## 新詞（建議補 glossary）
- 調解會＝mediation session；team-building 照用；工傷＝workplace injury；墊付＝advance（the money HR advanced）；插座＝power outlet；排位賽＝ranked match；宵夜＝supper／midnight snack；替身（水鬼）＝replacement。
