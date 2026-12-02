# 日文第五批（data p1–p4）跨 part 統一記錄 — 2026-12-02

- 範圍：ja/batch5/data_p1–p4 之間統一；同時對齊 batch4（chatter_p1–p6）、batch3（story_p1–p4、pb）、batch2（quest）、batch1（names_item／names_ghost）。
- 依據：DECISIONS_20261201（1–33）、ja/glossary.md、ja/style.md、batch5 review_p1–p4（「交統籌」「建議」「跨 part」節）、notes_p1–p4、統籌清單。
- 結果：**共改 22 條**（batch5 13 條：p1×1、p2×1、p3×4、p4×7；batch3 5 條；batch4 2 條；batch2 1 條；batch1 1 條）。**要老闆拍板：0 項。**
- 冇重跑任何譯者 build 腳本；冇 git commit；冇用 Fable。

## 一、備份
| 檔 | 備份 |
|---|---|
| ja/batch5/data_p1–p4.json | data_pN_before_consolidate.json |
| ja/batch4/chatter_p1–p6.json | chatter_pN_before_consolidate_b5.json |
| ja/batch3/story_p1–p4／pb.json | story_*_before_consolidate_b5.json |
| ja/batch2/quest.json、quest_f.json | quest_before_consolidate_b5.json、quest_f_before_consolidate_b5.json |
| ja/batch1/names_item.json、names_ghost.json | *_before_consolidate_b5.json |
| ja/glossary.md、ja/style.md | glossary_before_consolidate_b5.md、style_before_consolidate_b5.md |
| 譯者工作檔（下面第五節） | work_cons/work_bak/ |

工作檔：`ja/batch5/work_cons/`（lib.py、grep.py 全庫按譯文／原文查、samezh.py 同原文異譯掃描、namechk.py 已定名稱掃描、terms.py glossary 術語掃描、apply.py 改動（有 assert）、changes.json／changes_table.md 全部改動、reapply.py 重放、ro_check.py 唯讀核對）。

## 二、統籌清單（全部做咗）
| 項目 | 處理 | 條數 |
|---|---|---|
| 開場能量＝戦闘開始時エネルギー | p1（審稿已改）、p2 已係；p4「開戦時のエネルギー +25」→戦闘開始時エネルギー +25。同一原文「開場＋動作」p4 兩條「開戦時、」→「戦闘開始時、」（跟 p2 裝備）。全庫 0「開幕エネルギー／開戦時のエネルギー」。batch3 LINK 句原文係「開戰」＝開戦時，照留。 | 3 |
| 遊魂兵統一 | 定「さまよう魂の兵」（p4 yinbing CLASSES／技能說明，對稱冥兵）；p3 台詞「さまよう魂の兵士だ」→「さまよう魂の兵だ」。 | 1 |
| 國家銀行＝中央銀行 | p3 Hantu Galah 台詞「国家銀行」→中央銀行（跟 p1 圖鑑、batch3 story_p4）。全庫 0「国家銀行」。 | 1 |
| POSTS「次第」漢字 | p4 三條「（知力／パワー／武力しだい）」→次第（跟 p1 七條）；p2 裝備「信念しだい」→次第。batch3 劇情台詞嘅「しだい」（男女版一對、印章句）係舊批台詞，唔郁。 | 4 |
| 阿福哥＝アフク兄さん；阿福其他漢字 | p3 INTEL（審稿已改）、p4 阿Ken 六條已一致。另：batch4 p3「Fu 哥，幫個忙」嘅「アフクさん」→「アフク兄さん」（唔另起第三種叫法）；batch1 物品名「阿福的斧頭」＝「アフクの斧」→「阿福の斧」（本名漢字）。而家全庫片假名「アフク」只出現喺「アフク兄さん」。 | 2 |
| 散骨→骨分裂 | p1 TAGS 說明（審稿已改）、p2 軍團 theme 已係骨分裂。batch3 story.a4e98ecbaf「散骨」係 **dict_key**（MECH.散骨.n／ENEMY.mech 查表鍵），原文照留唔改；顯示名交程序組查表做「骨分裂」（見第六節）。 | 0（+交程序） |
| 黒白無常 | p3「白黒無常の当直室」審稿已改；全庫 0「白黒無常」。「白黒写真」係普通名詞照留。 | 0 |
| コピティアム | p4 審稿已改 6 處；全庫 0「茶餐室」（日文）。 | 0 |
| 一式三部 | p3 兩條審稿已改。全庫台詞再統一 5 條：batch3 p1「三部ご用意ください」→一式三部ご用意ください；p3「（三部複写）」→（一式三部）、「三部複写だった」→一式三部だった；pb「見積書を3部」→見積書を一式三部；batch4 p6「三部提出だ」→一式三部だ。物品名「一式三份表格＝三枚複写の申請書」（batch1）同 quest 物品說明照留。 | 5 |
| 白黒コンビ→黒白コンビ | p3 PAIRS[0].line。 | 1 |
| glossary 第五批節（含ブラック怪談スタンダップ） | 已加，見第四節。 | — |

## 三、腳本掃描後另外統一（判斷後處理）
1. **同一原文異譯**（samezh.py，batch1–5 全庫按 zh 分組）：涉及第五批嘅 0 組（抽字已去重）。粵／普雙槽同一譯文屬正常。
2. **已定名稱掃描**（namechk.py：batch1 名 + batch2–4 短名，檢查第五批原文包含該名時譯文有冇用返）：94 個命中逐條睇過，絕大部分係誤報（dict_key、普通詞、語境不同），真不一致只有：
   - 「隔夜包子籠」站名＝一晩おいた中華まんのせいろ（batch1），p3 提示句、batch2 quest、batch3 p1 劇情寫「一晩たった」→統一「一晩おいた」（3 條；p3 審稿建議 2）。
3. **glossary 術語掃描**（terms.py，323 個詞）：命中 130 條逐條睇過，真不一致：
   - p4「冷氣控制」譯「空調設定」→「エアコン設定」（glossary 冷氣電器＝エアコン；p4 審稿建議 2）。「冷氣機房＝空調機械室」係建築設備正式講法，照留。
   - 其餘（收到＝受け取った〔收貨意思〕、自拍鬼「打卡＝チェックイン」跟 batch4、尖叫句「腳軟＝脚に力が入らない」、龐總舊表列 等）屬語境正確，唔改。
4. **NICKS 阿娟**：「アキュン」→「アギュン」（人名規則①：粵 g＝濁音，同 アギット／アグワイ；p1 審稿建議 5）。阿玲＝アレン（避開阿蓮アリン撞名）照留。
5. **其他 review 建議（判斷後唔改）**：p1 建議 1–4（個別句子口味）、p2 S2–S4／S6／S7（口味／細節）、p3 建議 1／4／5、p4 建議 1／3–6——屬單一 part 內句子潤色或要中文組確認，唔係跨 part 事項。p2 S5 喜餅：台詞「祝い菓子」、物品名「紙細工の結婚祝い菓子」兩者並存合理，已寫入 glossary。

## 四、glossary／style 更新
- glossary.md 加「第五批（data p1–p4）新定譯名＋跨 part 統一」節：統籌清單定案 14 項、システム・戦闘説明 35 項、場所・物・人物 34 項、NICKS 21 名；已廢譯法標「勿用」（開幕エネルギー、開戦時のエネルギー、さまよう魂の兵士、国家銀行、しだい〔UI 短句〕、阿福先輩、アフクさん、散骨〔顯示名〕、白黒無常、白黒コンビ、茶餐室、三部複写／三部提出、一晩たった、無縁墓地、唐装、路地の入口、映画の切符、黒い水のまとわりつき、餓鬼のお椀投げ、オカルト研究会、古い間借り人、陰門、アキュン）。ブラック怪談スタンダップ＝黑色靈異脫口秀（KS08／KS111／KS115 標題）已寫入。
- style.md 加「脇役・幽霊の自称 追加（第五批）」表：二房東、前女友鬼、軍團敵兵（わし／本将／朕／本王／本官／チンピラ俺）、水閘鬼婆、食屍鬼母、紙人客人、遊魂客人、雜鬼 FODDER_PERS 6 類×4 性格、賭鬼 beat、阿Ken。

## 五、核對結果（改後）
| 檔 | 條數 | 本次改動 | 結果 |
|---|---|---|---|
| batch5 data_p1 | 754＝754 | 1 | ro_check：key 次序同 in_1、0 空、佔位符 0 差、「」『』【】成對 |
| batch5 data_p2 | 437＝437 | 1 | 同上；另跑譯者 check.py（唯讀）：problems 0 |
| batch5 data_p3 | 879＝879 | 4 | 同上；譯者 check.py（唯讀）只列粵／普雙槽同譯（正常） |
| batch5 data_p4 | 1010＝1010 | 7 | 同上 |
| batch4 chatter_p3／p6 | 1041／1302 不變 | 1／1 | 0 空、佔位符 0 差、成對 OK |
| batch3 story_p1／p3／pb | 1058／1059／943 不變 | 2／2／1 | 同上 |
| batch2 quest | 780 不變 | 1 | 同上 |
| batch1 names_item | 1642 不變 | 1 | 同上 |

**工作檔已同步**：第五批 13 條改動已寫返譯者工作檔（work_p1/tr/t03.tsv、work_p2/tr_a.tsv、work_p3/tr_a.py／tr_b.py／tr_d.py、work_p4/tr/t000.tsv／t281.tsv／t424.tsv；改前備份 work_cons/work_bak/）。喺 /tmp 複製一份整個 i18n 跑 4 個 build（p1 build_check.py、p2 merge.py、p3 build.py、p4 build_check.py），輸出同現行 data_p1–p4.json **逐 byte 相同**——即使日後重跑 build 都唔會蓋走審稿同統一改動。（正式目錄冇重跑 build。）batch1–4 嘅 9 條冇對應工作檔同步；如有人重跑舊批 build，跑 `python3 ja/batch5/work_cons/reapply.py` 補返（連同 batch4 嘅 `ja/batch4/work_cons/reapply.py`）。

全部改動：`work_cons/changes.json`（原文、舊譯、新譯、理由）、`work_cons/changes_table.md`（逐條表）。

## 六、交程序組（唔使老闆拍板）
1. **MECH「散骨」顯示名**：story.a4e98ecbaf 係 dict_key（MECH.散骨.n 同 ENEMY.*.mech[0] 共用），日文照留原文，但 MECH.散骨.n 會顯示出嚟。日文「散骨」＝撒骨灰，請程序將顯示名同查表鍵分開，日文顯示「骨分裂」。
2. **「能量」同「嚇氣」**：日文分開寫（エネルギー／気迫）。如程序上係同一條槽，UI 批一齊改做「気迫」。「洩氣」實際機制（削能量？）確認後 glossary「気が抜ける」可改。
3. **樓層名兩套計法**（DECISIONS 33）：BLD.*.levels 生成樓會出現「地下、1階、1階、2階…」，請按語言用數字生成（日文 B1／1階／2階…）。
4. **陰兵 CELLS.look／gear_slot、zones look.name**：美術規格，照譯，請確認唔顯示／唔抽。
5. **codex LIST[].reg 七字**：查表鍵照留中文，建議抽字工具補 dict_key 標記。
6. **STRINGS.level「級」**：日文＝Lv，要放數字前面；如程序做「數字＋級」拼接請改。
7. **LEG.hint 圖示字（定／刺／削／収／掃／破／拉／回）**：日文暫照用漢字；UI 批如改圖示字，hint 同步改。
8. **LETTERS[40] item**：男版「紙紮車蠟」、女版內文係螢光筆，共用一個 item key，女版顯示名對唔上（底本問題，交程序／中文組）。
9. **NICKS 阿玲／阿蓮**：日文讀音本來都係「アリン」，暫用阿玲＝アレン避撞；如程序可按語言用唔同名單，可考慮換名。

## 七、交中文組
1. Hantu Jerangkung lore「散骨、裝骨等情節是本作演繹」（DECISIONS 33）日文已刪，中文底本請同步刪。
2. legion GHOSTS.say／trait 有部分仍係粵語（「本將軍今晚開齋…」「呢度幾時放水，我話事」等），日文按意思譯；建議底本統一普通話。
3. 「工人房」係傭人房定工人宿舍？日文暫譯「使用人部屋」，如係宿舍改「住み込み部屋」。
4. 賭鬼 WISH「不夠我照樣借（你）」：借入定借出有歧義，日文暫跟普通話槽「借你」。

## 八、要老闆拍板
無。
