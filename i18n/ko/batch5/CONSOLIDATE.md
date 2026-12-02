# 韓文第五批跨 part 統一（CONSOLIDATE，12-02）
依據：batch5/BRIEF_CONSOLIDATE.md、DECISIONS_20261201.md（1–33）、ko/glossary.md、ko/style.md、batch5 review_p1–p4（交統籌／建議）、notes_p1–p4、batch3／batch4 CONSOLIDATE。統籌清單 7 項全部完成。冇用 Fable，冇 git commit，冇重跑譯者 build 腳本（核對腳本喺 /tmp/sbx5 沙盒副本跑，見四）。

## 總數
- **改 47 條字串**：第五批 13 條（p1 3、p2 5、p3 5；p4 冇改）；第四批 22 條（p1 10、p2 5、p3 2、p4 4、p5 1）；第三批 3 條（story_p1 2、p3 1）；第二批 quest 4 條；第一批 names_item 5 條。
- glossary：新增 **§K 第五批**（K-1 跨批統一＋勿用、K-2 人物稱呼、K-3 戰鬥詞、K-4 系統經營、K-5 物件地方、K-6 未定事項），更正 §J-1 工頭、§J-3 職級／涼茶舖／品牌諧仿名、§I-4 嚇退。
- style.md §7：補窮鬼／噎死鬼／大象踩扁鬼 반말、龐總點名＝아복，另補第五批角色 16 行（軍團、信件寄件人、陳總辦公室、公文信等）；順手刪咗 반말組入面誤列嘅빚쟁이 귀신（討債鬼係하오체，同下一行矛盾）。
- **要老闆拍板：0 項。**

## 備份
- 第五批：`data_p1/p2/p3_before_consolidate.json`。
- 其他批（避開第三、四批已有嘅備份名）：`batch4/chatter_p1–p5_before_consolidate_b5.json`、`batch3/story_p1/p3_before_consolidate_b5.json`、`batch2/quest_before_consolidate_b5.json`、`batch1/names_item_before_consolidate_b5.json`。
- `../glossary_before_consolidate_b5.md`、`../style_before_consolidate_b5.md`。
- 工作檔：改動已同步寫返各 part 工作檔（b5 work_p1/p2/p3、b4 work_p1–p5、b3 work／work_p3、b2 work、b1 work），原檔存 `*_before_consolidate_b5`（build glob 讀唔到）。
- 腳本／紀錄：`work_cons/`（corpus.py 全庫語料 b1–b5、dups.py＋dup_norm.txt 同中文異譯、terms.py 專名掃描、edits.py＋apply.py、changes.json 改動紀錄）。

## 一、統籌清單（全部做咗）
| 項目 | 處理 |
|---|---|
| 窮鬼語體＝반말 | 全庫掃描所有 n30_qionggui 句（b2 recruit、b3pb 入村、b4 p1／p2／p5、b5 p1／p4）：只有 b4p1 CHATTER 5 句、b4p2 BOND_RECRUIT（speaker＝新）3 句用해요，已改반말（「빌려주세요」→「빌려줘」等）。R（反應者）句照留。 |
| 噎死鬼語體＝반말 | b4p1 CHATTER 4 句（含 3 句寫字）해요→반말（「잘라서 드세요」→「잘라서 먹어」）。其餘 b2／b3pb／b4p2／p5／b5 本來已係반말。 |
| 大象踩扁鬼語體＝반말 | b4p2 BOND_RECRUIT lines[4]（speaker＝大象踩扁鬼）「죄송한데요…될까요」→「미안한데, 나 지금 좀 납작해서, 먼저 바람 좀 넣어도 될까」。b4p5「전 이미 압축됐는데요」係轉述對龐總講嘅話，照留敬語。b5p4 WISH 兩句審稿已改。 |
| 龐總叫阿福 | 跟 batch3（「아복, 정식으로 소개하지.」）＋style §7 자네：b5p3 MEET 3 句「아복 군」→「아복」。全庫 0 處「아복 군」。 |
| 聻重複出現 | 定規則：同一字串首次＝점(聻)，之後單寫「점」。全庫 17 處逐條對過，只有 b3p3 story.0bf33f1117（孟婆／小紙講《聊齋》）同句兩次都帶漢字，第二個改「점」。b5p1 #398／#723 本身已合規則，唔使改。 |
| 涼茶 | 冇改字串。glossary §K-1 補：涼茶（飲品／物品）＝양차（跟 batch1 涼茶壺）；說明／對白首次可解釋「양차(약초 달인 차)」；涼茶舖（店）＝약초차 가게（§J-3 同步改寫）。 |
| 職級跟 §J-3 | batch1 names_item PRES_RANKS：打工鬼 알바 귀신→직장 귀신、組長 조장→팀장、經理 과장→매니저、總監 이사→총괄。另同步：b4p1 甄好賣「이사급」→총괄급；b2 Bryan 女主版「그룹 영업 총괄 이사야」→「그룹 사업 총괄이야」（同男主版 b3p1 逐字）；batch1「區域經理雙排扣外套」지역 매니저→지역 본부장（跟 §I-3、b3p2 ×4）。學生「分組組長」＝조별 과제 조장 照留。 |
| ownership＝오너십 | b3p1 story.aaa4d96918「ownership을」→「오너십을」。全庫 0 處拉丁 ownership。 |
| 技能 tag 韓文名一套 | 遊戲 abil.gd TAG 共 10 個，定一套寫入 glossary §K-1：遠＝원거리、拉＝끌기、掃＝광역、破＝파괴、刺＝찌르기、削＝꺾기、回＝회복、照＝비추기、定＝버팀、收＝봉인。全庫只有 b5p2 LEG.*.hint 8 句用到，已逐句對過同呢套一致，唔使改；UI 批跟呢套。 |
| glossary 第五批節 | 新增 §K（見上）；notes_p1–p4 新定譯名全部收錄；審稿廢咗嘅（마보、밤마실、영남、말레이（港馬）、구한、차 먹、요금 정산소 等）標 ❌。 |

## 二、腳本掃描＋自行處理嘅跨 part／跨批事項
1. **同一中文（去標點）第五批 vs 全庫唔同譯法**：7 組。要統一嘅 2 組已改：
   - 「朝九晚五…」놋페라보：b4p5「여섯 시 퇴근」→「다섯 시 퇴근」（跟原文＋b5p1 同角色）。
   - Pelesit「唧」：發現第四批統一漏網 5 句仍用❌찌륵（b2 quest 3 句、b3p1 1 句、b4p2 10 連唧 1 句），全部改「찌르＋르×n」。全庫現 0 處찌륵。
   - 其餘 5 組（阿Ben NICKS vs 物品、在哪裡、多謝、啊、無冤無仇）係唔同語境／講者，正常。
2. **專名掃描（約 100 個詞：鬼名、地名、系統名、稱呼、戰鬥詞）**：第五批 4 個 part 之間同 batch1–4 一致；以下已改：
   - **工頭（村內職位）**：UI 職位名 batch1＝십장、b5p1 主屋說明＝‘십장’，但 b4p3／p4 CHAT_DATA [10]（tag p:boss＝派工做工頭嘅反應）6 句用반장，玩家會見到職位名同對白唔同。統一返십장（跟 UI）；glossary §J-1 舊「❌ 십장」已更正（嗰次只係對齊兩個變體，冇對 UI）。
   - **血＝체력**：b5p2 套裝 2 句「생명력」→체력（b5 其餘 60＋句「血」全部체력；생명력只留 batch2 回合制「生命」原文）。
3. **review 建議中屬 style 規則／歧義嘅，一併做**：p1 #23「한 판」→「주변이 싹 쓸려」、p1 茶墨「차 먹」→「찻물 먹」×2、p2 LETTERS[24] 그녀／그 →「면담관의」×2、p2 #195「200도」→「200만큼」、p3 #106 Pelesit 舞台指示刪「네」、p3 #351 白無常（客人）「당신 책임」→「사장님 책임」。純潤飾建議（p2 晚輩 후손、p3 #872 새벽、#246、#640、p4 #64、#298、#415）未改，留下輪酌情。
4. **已核對冇問題**：Lui Char／Chanai：物品名／攤名照 batch1 拉丁字，對白口講 루이 차르（b4p3），屬標籤 vs 口講分工，glossary §J-3 寫明；Master Lee 照留拉丁字（b3p4 已審定，§K-1 列例外）；熱水袋＝핫팩、地頭王＝거점 왕、KOL＝인플루언서、怕意＝두려움 全庫冇衝突；DECISIONS 1–33 用詞（收到、福報、黃總、陳總、凍青檸茶、五腳基、聻、저슐랭、唐伯、{N} 助詞、KS 標題）全部一致。

## 三、glossary／style 更新
- glossary §K-1～K-6（見上）；§J-1 工頭、§J-3 職級（標明 batch1 已同步）、涼茶舖、品牌諧仿名；§I-4 嚇退加第五批註。
- style.md §7：窮鬼／噎死鬼／大象踩扁鬼 반말（❌ 해요）、龐總點名＝아복（❌ 아복 군）、매낙 이장님（❌ 당신）、白無常當客人＝사장님、殭屍軍團 본관／본장／본왕・짐、古惑仔軍團、冷面紙人、老成小鬼、包租婆、陳總、Ken／小晴／美美、陳伯／芳姐（住戶講述用尊敬語尾）、Master Lee、阿爸信、阿詩／表姐信、阿傑信、公文信（避그녀）、BeliBeli 客服。

## 四、核對（全部受影響 part 跑返該 part 核對腳本）
做法：成個 ghost-battles 複製去 `/tmp/sbx5/`，改腳本路徑後喺沙盒跑（build 腳本會寫輸出，唔可以喺正式目錄跑），再拎沙盒重組結果同正式檔逐條比。
| 檔 | 腳本結果 | 沙盒重組 vs 正式檔 |
|---|---|---|
| b5 p1 | 754＝754，PASS | 逐條相同 |
| b5 p2 | 437＝437，err 0 | 相同 |
| b5 p3 | 879＝879，missing／extra／empty 0，placeholder mismatch 0 | 相同 |
| b5 p4 | 1010／1010，errors 0（冇改，照跑） | 相同 |
| b4 p1 | 848＝848，errors 0 | 相同 |
| b4 p2 | 1147，殘留只有原有 無常(無常) 1 條 | 相同 |
| b4 p3 | 1041，missing 0，ERR 0 | 相同 |
| b4 p4 | 838＝838，errors 0 | 相同 |
| b4 p5 | 832＝832，nonempty 832，errors 0 | 相同 |
| b4 p6 | 同組不同位置同譯 0（冇改，照跑） | 相同 |
| b3 p1 | PASS | 相同 |
| b3 p3 | han 0、empty 0（paren 16 屬原有書名注音） | 相同 |
| b2 quest | PASS（0 漏 0 空，佔位符逐條一致） | 相同 |
| b1 names_item | 冇核對腳本；自寫比對 | — |
另自寫比對（同備份）：所有改動檔條數不變、key 次序不變、0 空、只有 changes.json 列嘅 47 條有變、佔位符（{N}{n}{who}、%s、[tag]、\n）逐條一致。將來有人誤跑 build，都唔會蓋走今次改動。

## 五、交程序組（唔使老闆）
1. b5p1 codex LIST[].reg 7 條係查表鍵（照留中文），請補 dict_key flag（譯者 notes_p1 四）。
2. 樓層名：BLD.flat/shop.levels 港式計法（地下、一樓同譯 1층），請按語言生成（지하、1층…、옥상）（notes_p4 五-1）。
3. 陰兵 look／gear_slot、zones look.name 美術規格字（현행 버전 等）：確認唔顯示／唔抽（DECISIONS 33）。
4. 技能 tag：圖示顯示韓文名請用 glossary §K-1 嗰套。

## 六、交 UI 批／中文組
- UI 批：嚇退（공포 밀쳐내기 vs 놀라 밀려남）、裝備格名（소지품／방어구／전용 장비／목걸이줄）、套裝 N세트、饞念／懶念／怨念、智力／力量／武力、職級（已全庫統一 팀장／매니저／총괄）、技能 tag 一套 —— 第五批已用，UI 定案如不同可整批換。
- 中文組：b5p2 lg_ssg_elite ABIL「正好埋你」vs GHOSTS「跟你很配」兩版底本唔同，請確認；b5p1 #315「散骨、裝骨等情節是本作演繹」中文底本請刪（DECISIONS 33）。
