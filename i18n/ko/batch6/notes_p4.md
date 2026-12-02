# 韓文第六批（介面 ui）part 4 譯者筆記（12-02）

範圍：`batch6/in_4.json` 745 條（ghoststreet 92、gpower 4、graveyard 217、guide 7、n30_data 20、npc_antag 14、office 5、pantry 13、patrol 55、patrol_ghosts 3、phone 119、policy 56、presence 46、rework 39、rivals 55）。
輸出：`ui_p4.json`（745 條）；工作檔 `work_p4/`（tr_a–e.py 譯文、build_check.py 組裝＋核對、gy_check.py 亂葬崗公平性核對、frag_list.txt 碎片表）。冇用 Fable，冇 git commit，冇改其他 part／其他批。

## 一、核對結果
- `python3 work_p4/build_check.py --write`：745＝745，0 漏、0 空、0 多；%s／%d／%%、{x}、\n 逐條同序；HTML 標籤序列逐條一致（只有 #444 刻意譯咗 aria-label「聲音」→「소리」）；殘留漢字／假名 0（除下面「照原文留」31 條）；括號、‘’“”《》成對；碎片前後空格同原文（刻意調整嘅 #58、332、394、416 等已列白名單）。
- HTML 句一律用「喺中文原句上逐段替換」方式生成（tr_*.py 入面 list 格式），標籤、屬性、佔位符原封不動。
- `python3 work_p4/gy_check.py`：**亂葬崗碑文關鍵字 0 錯**（見三）。

## 二、照原文留（31 條）
1. **dict_key 12 條**（graveyard GY_JOBS 職業鍵）：#104 會計、#117 外賣員、#125 補習老師、#132 茶室頭手、#139 地產經紀、#153 羅里司機、#160 收銀員、#167 銀行櫃員、#173 文員、#180 網約車司機、#187 小販、#194 人事專員。
   這些鍵**會直接顯示**（墓碑卡「생전」欄、線索 `{job}`、結算 `name・job・年份`），請程序另開顯示 key。建議韓文顯示名：회계사／배달 기사／학원 강사／찻집 바리스타／부동산 중개인／트럭 기사／계산원／은행 창구 직원／사무직／택시 앱 기사／노점상／인사 담당자（另外兩個喺 batch1：保安＝경비원、夜班護士＝야간 근무 간호사）。線索模板已寫成「{job} 일을…」，任何職業名都唔使助詞。
2. **rivals.gd deco() 內部比對關鍵字 19 條**（#690–708：批。駁回 警告信 未達標 差少少 失禮 沒用 不達標 罰 轉述 別說是我說的 不值 私底下 細細聲 假波 助攻！ 沖茶點計 承讓 我投進的）：`_has_any(t, [...])` 用嚟喺粵語台詞入面搵字揀動畫，唔顯示，**冇 flag 但屬 internal_cmp**，照原文留。注意 in 檔 zh 係中文對應字（例「沒用」），而程式實際比對嘅係粵語「冇用」「唔好話我講」「我入嘅」「唔達標」——請程序確認比對永遠用粵語原句，唔好用翻譯後台詞。
   - 例外 #709「三分」：同一 key 亦係 rivals.gd:416 冼小姐快樂指數問卷嘅選項 label（顯示），所以譯咗「3점」。如程序拆 key，Bryan 關鍵字嗰份照留中文。

## 三、亂葬崗推理（graveyard）公平性——重點
遊戲照中文生成題目、驗證唯一解，韓文只係顯示。要保證「韓文玩家睇到嘅線索同中文一樣推得出唯一解」，做咗：
1. **碑文 quote 線索**：規矩寫明『』入面嘅字要一字不差出現喺碑文。每個關鍵字韓文都係該碑文韓文嘅子串（含空格）；並且**任何其他職業關鍵字 × 任何碑文**，「中文是子串」⇔「韓文是子串」逐對窮舉核對（14 職業 × 28 碑文 × 全部關鍵字），0 不符 → quote／quote_not 線索真假喺韓文完全保留。避開咗幾個陷阱：半生≠평생（會計用「한평생」、文員用「반평생」唔含「한평생」）；外賣員「별 다섯 개」唔含網約車關鍵字「별점」；收銀員用「영업 끝」唔撞補習「수업 끝」；小販「마감」唔出現喺其他碑文。
   - 依賴其他批／part：「下一位」＝batch1 已譯「다음 분」（已核，同碑文一致）；**「好評」喺 part 6（ui.97892f24c7），必須譯「별점」**（glossary §A），否則網約車碑文「승객 하차 완료, 별점 부탁드려요」唔含關鍵字。
2. **方位詞**：排＝줄（윗줄／한가운데 무덤／아랫줄）、側＝편（왼편／오른편）、上面下面＝위쪽／아래쪽、左邊右邊＝왼쪽／오른쪽、五個位：왼쪽 위／오른쪽 위／한가운데／왼쪽 아래／오른쪽 아래、牌坊旁＝패방 옆。規矩說明逐句對應原意（「不用對正／對齊」譯成「바로 위아래로／같은 높이로 맞춰 있을 필요 없음」）。
3. **線索句避助詞**：`{J}`（①②…）後面一律接「영혼」（「{J} 영혼은／영혼보다／영혼과／영혼의 무덤」）；`{off}` 用口語省略助詞（「{off} 놓고 갔어요」「{off} 아니에요」）；`{q}` 放喺句尾或逗號後；`{sn}` 後接「씨예요」；`{when}`＝먼저 떠났어요／늦게 떠났어요。
4. ⚠ **必改（交統籌／程序）：楊、梁韓文同音「양」**。GY_SURN 20 個姓入面楊、梁喺 batch4 p6（酒館 NAME.sur 共用 key）都譯「양」。如果同一晚兩座墳一個姓楊一個姓梁，「제 성은 양 씨예요」會有兩個可能，墓碑卡名字亦同樣以「양」開頭 → **題目唔再唯一，違反公平原則**。其餘 18 個姓韓文讀音互不相同（周＝주、蕭＝소 係本 part 譯）。建議二選一：(a) 韓文版 GY_SURN 刪走「梁」（程序）；或 (b) 梁 在亂葬崗顯示用「량」（量音，北韓／傳統寫法），要拆 key。
5. ⚠ **年齡線索 `{d}`**：模板「저는 {d}십 대에 떠났어요.」假設 GY_DEC 韓文係漢字音 이、삼、사、오、육、칠、팔（→ 이십 대…）。GY_DEC 嘅「七」「八」喺 part 1（同塔防 COUNT、kpi_ui 共用 key），「二」–「六」唔喺今批輸入。請程序韓文版另設 GY_DEC＝["","","이","삼","사","오","육","칠","팔"]，或改模板做「{d}0대」配阿拉伯數字。
6. 「那座」#308＝무덤：guide 標籤用 `GY_ROWW[row].replace("那座","")`，韓文「한가운데 무덤」.replace("무덤","") 會留尾空格「한가운데 」，請程序 strip()，或直接用 GY_SPOTS.C.name（한가운데）。
7. 祭品（GY_OFFERS）本 part 有 11 個（榴槤、安全帽、椰漿飯喺其他 part）；名字（GY_GIVEN）全部韓國漢字音（美玲＝미령、麗珠＝여주…）。

## 四、新定譯名（建議補 glossary §L，UI 批）
| 中文 | 韓文 | 備註 |
|---|---|---|
| 鬼力 | 귀력 | 跟 §J-3；建議 %s＝권장 %s |
| 地盤（陽間／收租／奪回） | 구역（이승 구역、구역 임대료、구역 탈환、아군 구역） | rework「到「地盤」奪回」引用嘅分頁名喺 part 6（ui/main.gd:607），要同譯「구역」 |
| 執念（巡邏材料） | 미련 | 新詞，part 6 打造介面同用 |
| 編制 | 정원 | 雜鬼名額已滿＝잡귀 정원 가득 참（跟 §K-5） |
| 部門／組員／部門主管／區域總監 | 부서／팀원／부서장／지역 총괄 | 帶隊主管＝인솔 팀장（§H） |
| 裝備房／打造／升級（裝備）／滿級／不戴 | 장비실／제작／강화／최대 레벨／착용 안 함 | 「打造」「裝備房」「帶隊主管」part 6 亦有 |
| 送去投胎／遞合約 | 환생으로 보내기／계약서 내밀기 | |
| 地頭／地標／主線 | 거점／랜드마크／메인 | 跟 §H |
| 魂飛魄散（UI） | 넋 소멸（倒數＝넋 소멸까지 N일；名單＝넋 소멸 명단）；句子＝넋이 산산이 흩어지다 | 唔用「혼비백산」（韓文＝嚇破膽） |
| 休養／三圍 | 휴양／능력치 | |
| 試用期合約／年度考核／升職／花紅 | 수습 계약／연간 평가／승진／성과급 | 跟 §J-3 |
| 冤家（關係） | 앙숙 | |
| 上供 | 공양 | part 6 menus「上供」要同 |
| 新鬼圖鑑／收服／野鬼 | 새 귀신 도감／영입／떠돌이 귀신 | 收服跟收編同用 영입 |
| 陰陽交界 | 이승저승 경계 | 跟 이승저승 통관청 |
| 亂葬崗 | 공동묘지（跟 b5） | 碑文＝비문、祭品＝제물、規矩＝규칙 |
| 講價攤／冥幣兌換／宵夜檔 | 흥정 노점／저승돈 환전소／야식 노점 | 冥街夜市・暗巷＝저승 야시장・뒷골목（part 3 有「暗巷」） |
| 地府科技（股票） | 저승 테크 | |
| 小鬼（講價攤檔主） | 꼬마 귀신 | 龐總口中「我的小鬼」＝잡귀 |
| 韭菜（股市） | 개미 털리다 | |
| 陽間站崗／樓裡有鬼 | 이승 보초（跟 b1）／귀신 들린 건물 | 「樓裡有鬼」part 3 landmark.gd 亦有，要同 |
| 鬼打牆／鬼拉腳／卡到陰／驚嚇／氛圍／投擲 | 귀신 벽／발목 잡기／귀신 들림／깜짝 놀래기／분위기／투척 | 前四個跟已有；「驚嚇」類別名如 part 6 另譯以佢為準 |
| 勵鬼加持 | 설비에 붙여 버프 | |
| 回靈速度 | 재충전 속도 | part 6 street.gd「回靈」要同 |
| 傳說熱度／驚嚇值 | 전설 화제성（跟 b3）／공포 수치 | 驚嚇值 part 6 亦有 |
| 嚇法／嚇功 | 겁주는 법／겁주기 실력 | 怕／不怕＝약함／안 통함 |
| 無牌鬼幫／過江鬼聯盟／鄰村・夜冷村 | 무허가 귀신패／원정 귀신 연합／이웃 마을・떨이마을 | |
| 優化小組 | 효율화 TF（頭像字「優」＝효） | rivals.gd:260「地府集團優化小組」（其他 part）同一個頭像 key「優」，請統一用「효율화」 |
| 地府電訊／永生無限 | 저승 텔레콤／‘영생 무제한’ 요금제 | |
| 頭像單字 | 優＝효、宿＝기（기숙사）、圖＝도（도서관） | 「圖」key 兩個圖書館共用 |
| 陰司 KPI 系統：結算 | 민원 제로／종결 처리／미종결 건 | 系統 CS 腔 |
| 龐總英文術語 | 시큐어、리소스、프리미엄、네고、베이스라인、얼라인、프로젝트、워라밸 | 跟 §K-1「ownership＝오너십」原則寫韓文外來語，唔留拉丁字。注意 batch3 有一句女主版「또 premium이에요?」仍係拉丁字，建議統一時改「프리미엄」 |
| 朝九晚五（梗） | 9시 출근 5시 퇴근；「밤 9시부터 새벽 5시까지」 | 跟 §K-1 |
| 陳先生／陳同學（手機訊息） | 保險＝진 선생님、健身＝진대복 회원님、診所＝진대복 님；大學醫療中心＝진대복 학생 | 跟 §I-2／§K-2 |
| 貨幣 RM | 링깃（RM1,200＝1,200링깃） | 避拉丁字 |
| 稱呼 | 黃總訊息＝아복 씨（反話客氣）；龐總＝하게체；阿福叫龐總＝회장님 | style §7 |

## 五、換梗／難處理
- #79「有勞工保險嗎？」→「4대 보험 돼요?」（韓國職場四大保險，梗更貼）。
- #34「陰間也有韭菜」→「저승에서도 개미는 털린답니다」（韓股散戶＝개미）。
- #81 牛頭帶走嘅鬼叫「兄弟」→「형씨」（DECISIONS 32：브로 只限 Bryan）。
- #734–739 work harder／smarter／work-life balance 三選二：韓文用「열심히／스마트하게／워라밸」，後面「harder 跟 smarter」等逐個對應，笑位保留。
- #719「增長百分之三百」、#744「一成半」：譯「300퍼센트」「15퍼센트」，刻意唔用「%」符號（避免程式用 % 格式化時出錯）。
- #427–429 KS08《不要抬頭》：逐字跟 batch5 已審定譯文（블랙 오컬트 스탠드업 코미디 KS08 〈고개 들지 마〉…）。
- #471「好？句號呢？」跟 batch3 已譯「네? 마침표는?」。
- #481 黃總「剩下那一個是我自己」：原文歧義（一百個包子只有一個合格／唯一合格嗰個係「我」），照字面「남은 한 개는 나야.」。
- #514 Penanggal 醋缸（傳說佢夜歸要浸醋收縮內臟）：照譯，唔加解釋。
- #515 Pocong「（舉手）」：Pocong 傳說手腳被裹住，原文笑位，照譯。
- #313／#314 兩條係同一句（雜貨店的伯伯／雜貨店伯）兩個底本版本，譯文相同。

## 六、碎片清單（concat_fragment 114 條）
| # | 出處 | 中文 | 韓文 |
|---|---|---|---|
| 3 | native/ghoststreet.gd:643 | <div class="gs-offer"><button class="btn sm" id="g | <div class="gs-offer"><button class="btn sm" id="gs-m">−5</b |
| 4 | native/ghoststreet.gd:644 | <div class="gs-hag"><b class="gs-iname">%s</b><sma | <div class="gs-hag"><b class="gs-iname">%s</b><small>%s</sma |
| 10 | native/ghoststreet.gd:676 | （收藏家用 %s 收走了，你%s了 %s） | (수집가가 %s에 사 갔다. %s %s) |
| 13 | native/ghoststreet.gd:678 | %s%s 冥幣 | %s%s 저승돈 |
| 20 | native/ghoststreet.gd:690 | ……三次都談不攏，這件我收起來了！ | ……세 번이나 안 맞네. 이건 도로 넣는다! |
| 24 | native/ghoststreet.gd:705 | <p class="gs-line"><b>白無常</b>一見生財！小道消息：「%s」</p>⏎   | <p class="gs-line"><b>백무상</b>‘보면 돈 들어온다’! 귀띔: “%s”</p>⏎      |
| 28 | native/ghoststreet.gd:724 | 買入 %s 股 | %s주 매수 |
| 32 | native/ghoststreet.gd:730 | 賣出 +%s | 매도 +%s |
| 42 | native/ghoststreet.gd:775 | 吃 %s | 먹기 %s |
| 43 | native/ghoststreet.gd:776 | <p class="gs-line"><b>餓鬼王</b>%s</p>⏎      %s⏎      | <p class="gs-line"><b>아귀왕</b>%s</p>⏎      %s⏎      <div clas |
| 46 | native/ghoststreet.gd:776 | <p class="gs-note">肚子裡：<b>%s</b>（下一場出征生效，再點會換掉）</p | <p class="gs-note">배 속: <b>%s</b>(다음 출전에 적용, 다시 시키면 교체)</p> |
| 53 | native/ghoststreet.gd:791 | <p class="gs-line">%s</p><p class="gs-note">%s</p> | <p class="gs-line">%s</p><p class="gs-note">%s</p><p class=" |
| 54 | native/ghoststreet.gd:791 | 結果： | 결과:  |
| 58 | native/ghoststreet.gd:806 | （%s 冥幣） |  (저승돈 %s) |
| 62 | native/ghoststreet.gd:820 | 冥幣 −%s | 저승돈 −%s |
| 63 | native/ghoststreet.gd:823 | %s加入 | %s 합류 |
| 93 | native/gpower.gd:125 | 鬼力不夠（建議 %s）。回村幫鬼升級、去訓練班練嚇功，再來挑戰！ | 귀력 부족(권장 %s). 마을로 돌아가 귀신을 레벨업하고, 겁주기 학원에서 실력을 키운 뒤 다시 도전하세요! |
| 94 | native/gpower.gd:125 | 鬼力不足（建議 %s）。回村幫鬼升級、去訓練班練嚇功，再來一次！ | 귀력 부족(권장 %s). 마을로 돌아가 귀신을 레벨업하고, 겁주기 학원에서 실력을 키운 뒤 다시 해 보세요! |
| 246 | native/graveyard.gd:426 | <div id="gy-top"><button class="btn sm ghost" id=" | <div id="gy-top"><button class="btn sm ghost" id="gy-quit">퇴 |
| 251 | native/graveyard.gd:453 | 今晚 %d 個魂%s。 | 오늘 밤 영혼은 %d명%s. |
| 252 | native/graveyard.gd:453 | ，%d 座墳（有一座不是他們的） | , 무덤은 %d기(하나는 이들 무덤이 아님) |
| 271 | native/graveyard.gd:599 | 還是不對……只有 %d 個擺對了。天快亮了。 | 또 틀렸다…… 맞게 놓은 건 %d명뿐. 곧 날이 밝는다. |
| 274 | native/graveyard.gd:602 | 他們不肯躺下。只有 %d 個擺對了。 | 영혼들이 눕지 않는다. 맞게 놓은 건 %d명뿐. |
| 275 | native/graveyard.gd:602 | 只有 %d 個擺對了（不告訴你是哪幾個）。還有一次機會。 | 맞게 놓은 건 %d명뿐이에요(누군지는 안 알려 줘요). 기회는 한 번 더. |
| 283 | native/graveyard.gd:637 | %s（%s）回頭看了一眼：「村子裡……還缺人嗎？」 | %s(%s), 뒤를 돌아본다. “마을에…… 아직 사람 필요해요?” |
| 284 | native/graveyard.gd:639 | %s（%s）本來想留下，可是村裡已經有遊魂了。他把身上的冥幣都留給你。 | %s(%s), 남고 싶었지만 마을엔 이미 떠돌이 넋이 있다. 대신 가진 저승돈을 전부 두고 갔다. |
| 287 | native/graveyard.gd:648 | %s%s那座%s | %s%s 무덤%s |
| 298 | native/graveyard.gd:654 | <div class="gy-card"><h3>%s</h3><p class="desc">%s | <div class="gy-card"><h3>%s</h3><p class="desc">%s</p><ul cl |
| 302 | native/graveyard.gd:671 | 機會 %s%s | 기회 %s%s |
| 305 | native/graveyard.gd:693 | <b style="color:%s">%s</b> 站在這座墳前。 | <b style="color:%s">%s</b> 영혼이 이 무덤 앞에 서 있어요. |
| 306 | native/graveyard.gd:694 | <div class="gy-grave"><div class="gy-gh"><b>%s</b> | <div class="gy-grave"><div class="gy-gh"><b>%s</b><span>%s</ |
| 311 | native/graveyard.gd:868 | 祭品・ | 제물・ |
| 320 | native/n30_data.gd:106 | 巷口有一隻%s（%s）盯住你：「%s」 | 골목 어귀에서 노려보는 귀신 하나. %s(%s): “%s” |
| 322 | native/n30_data.gd:107 | %s吃飽之後說：「你這個人還挺好的。」他跟你回落魄村了。 | 배불리 먹은 %s, 한마디 한다. “너 꽤 괜찮은 녀석이네.” 그러고는 쫄딱마을로 따라왔다. |
| 324 | native/n30_data.gd:108 | %s看著你走遠。下次再來，說不定還會遇到他。 | %s, 멀어져 가는 이쪽을 바라본다. 다음에 또 오면 다시 만날지도 모른다. |
| 325 | native/n30_data.gd:115 | 墳後面走出一隻%s：「%s」他說想跟你回村。 | 무덤 뒤에서 걸어 나온 %s: “%s” 마을로 따라가고 싶단다. |
| 326 | native/n30_data.gd:122 | <p class="desc">新鬼圖鑑：已收服 %d/%d。未收服的會註明在哪裡出沒。</p> | <p class="desc">새 귀신 도감: 영입 %d/%d. 아직 영입 못 한 귀신은 출몰 장소가 적혀 있 |
| 328 | native/n30_data.gd:28 | 打完  | 클리어  |
| 332 | native/n30_data.gd:30 | 後） |  후) |
| 335 | native/n30_data.gd:65 | 　另有 %d 隻未出沒 | 　미출몰 %d마리 더 |
| 336 | native/n30_data.gd:68 | <div class="stg boss"><span class="sn">%s</span><s | <div class="stg boss"><span class="sn">%s</span><span class= |
| 338 | native/n30_data.gd:89 | %s：%s出沒！ | %s: %s 출몰! |
| 339 | native/n30_data.gd:95 | %s決定跟你返落魄村。 | %s, 쫄딱마을로 따라가기로 했다. |
| 378 | native/patrol.gd:199 | <span><b>壽包</b>  | <span><b>복숭아찐빵</b>  |
| 381 | native/patrol.gd:206 | <p class="desc">組員 <b> | <p class="desc">팀원 <b> |
| 382 | native/patrol.gd:206 | </b>／編制  | </b>／정원  |
| 383 | native/patrol.gd:206 | （民宅越高級編制越多）　陰兵  | (민가 등급이 높을수록 정원 증가)　저승군  |
| 384 | native/patrol.gd:206 |  隊（每 25 個一隊，最多 4 隊）</p> | 개 분대(25명당 1개 분대, 최대 4개)</p> |
| 386 | native/patrol.gd:210 |  隻派了工，留在村裡做事。 |  마리는 일을 배정받아 마을에 남아 있어요. |
| 387 | native/patrol.gd:210 |  隻過勞請病假（在村裡休息會慢慢恢復）。 |  마리는 과로로 병가 중(마을에서 쉬면 서서히 회복). |
| 388 | native/patrol.gd:210 |  隻被 Bryan 挖角</b>：在巡邏中打贏 Bryan 部門就能搶回來。 |  마리는 브라이언에게 스카우트당함</b>: 순찰에서 브라이언 부서를 이기면 되찾을 수 있어요. |
| 389 | native/patrol.gd:222 | 地頭  | 거점  |
| 390 | native/patrol.gd:222 | /9　地標  | /9　랜드마크  |
| 391 | native/patrol.gd:222 | 　主線  | 　메인  |
| 392 | native/patrol.gd:222 | 　需村長 Lv | 　필요: 이장 Lv |
| 394 | native/patrol.gd:225 | 站 |  초소 |
| 396 | native/patrol.gd:229 | > 自動送去投胎（不用逐隻選；遞合約要手動）</label> | > 자동으로 환생 보내기(하나씩 고를 필요 없음; 계약서 내밀기는 수동)</label> |
| 401 | native/patrol.gd:318 | 第 | 제 |
| 402 | native/patrol.gd:318 | 區 | 구역 |
| 408 | native/patrol.gd:522 | 攻擊 + | 공격력 + |
| 409 | native/patrol.gd:523 | 血 + | 체력 + |
| 410 | native/patrol.gd:523 | 組員血 + | 팀원 체력 + |
| 411 | native/patrol.gd:524 | 組員攻擊 + | 팀원 공격력 + |
| 412 | native/patrol.gd:524 | %・自己攻擊 + | %・본인 공격력 + |
| 414 | native/patrol.gd:549 | <span><b>棺材板</b>  | <span><b>관 판자</b>  |
| 415 | native/patrol.gd:549 | </span><span><b>冥幣</b>  | </span><span><b>저승돈</b>  |
| 416 | native/patrol.gd:555 | <div class="ch-h">我的 | <div class="ch-h">내  |
| 417 | native/patrol.gd:558 | "><option value="">— 不戴 —</option> | "><option value="">— 착용 안 함 —</option> |
| 418 | native/patrol.gd:560 | >升級<small> | >강화<small> |
| 422 | native/patrol.gd:568 | >打造<small> | >제작<small> |
| 425 | native/patrol.gd:580 | 打造了 <b> | 제작 완료: <b> |
| 426 | native/patrol.gd:587 |  升到 Lv |  강화 완료: Lv |
| 444 | native/phone.gd:130 | <div class="wa">%s⏎      <div class="wa-top"><b>Ap | <div class="wa">%s⏎      <div class="wa-top"><b>ApaKhabar</b |
| 552 | native/policy.gd:125 | <i class="pol-ring" style="left:%spx;top:%spx;widt | <i class="pol-ring" style="left:%spx;top:%spx;width:%spx;hei |
| 562 | native/policy.gd:182 | <b>龐總（%d/%d）</b><span></span><small>撳一下%s ▸</small | <b>방 회장(%d/%d)</b><span></span><small>눌러서 %s ▸</small> |
| 605 | native/presence.gd:136 | <b>%s</b> 太久沒上場，去休養了（三圍略降）。帶他出去打，或者送壽包，他就會回來。 | <b>%s</b>, 너무 오래 출전하지 않아 휴양을 떠났어요(능력치 소폭 하락). 데리고 나가 싸우거나 복숭 |
| 606 | native/presence.gd:136 | <b>%s</b> 太久沒出場，去休養了（三圍略降）。帶他出去打、或送壽包，就會回來。 | <b>%s</b>, 너무 오래 출전하지 않아 휴양을 떠났어요(능력치 소폭 하락). 데리고 나가 싸우거나, 복 |
| 607 | native/presence.gd:142 | <b>%s</b> 存在感只剩 %s：魂飛魄散倒數 %s 日 | <b>%s</b> 존재감 %s 남음: 넋 소멸까지 %s일 |
| 608 | native/presence.gd:207 | 回陽間收工：全村存在感 +%s%s%s | 이승 나들이 종료: 마을 전체 존재감 +%s%s%s |
| 609 | native/presence.gd:207 | ，出動的鬼再 +%s | , 출동한 귀신 추가 +%s |
| 610 | native/presence.gd:207 | ；合約 KPI +%s | ; 계약 KPI +%s |
| 614 | native/presence.gd:296 | 試用期合約：<b>%s 日</b>內 KPI %s。右下角可以查看合約。 | 수습 계약: <b>%s일</b> 안에 KPI %s. 오른쪽 아래에서 계약을 확인할 수 있어요. |
| 617 | native/presence.gd:302 | 升職：%s | 승진: %s |
| 619 | native/presence.gd:309 | 升職：<b>%s</b>　解鎖：%s | 승진: <b>%s</b>　해금: %s |
| 624 | native/presence.gd:333 | %s・魂飛魄散 | %s・넋 소멸 |
| 626 | native/presence.gd:335 | %s・失憶回歸 | %s・기억을 잃고 귀환 |
| 627 | native/presence.gd:353 | <b>%s</b> 魂飛魄散了。可以在招魂台重新招魂（會失憶）。 | <b>%s</b>, 넋이 산산이 흩어졌어요. 초혼대에서 다시 불러올 수 있어요(기억을 잃어요). |
| 632 | native/presence.gd:411 | <b style="color:#c0392b">魂飛魄散倒數 %s 日</b> | <b style="color:#c0392b">넋 소멸까지 %s일</b> |
| 635 | native/presence.gd:433 | 存在感 %s%s%s | 존재감 %s%s%s |
| 637 | native/presence.gd:443 | <div class="row"><span>%s　Lv%s</span><button class | <div class="row"><span>%s　Lv%s</span><button class="btn sm g |
| 639 | native/presence.gd:461 | <p class="desc">職級：<b>%s</b>%s</p> | <p class="desc">직급: <b>%s</b>%s</p> |
| 640 | native/presence.gd:464 | <p class="desc">KPI %s／%s<span style="display:bloc | <p class="desc">KPI %s／%s<span style="display:block;height:1 |
| 641 | native/presence.gd:465 | <p class="desc" style="color:#c0392b"><b>淡化危機</b>： | <p class="desc" style="color:#c0392b"><b>희미해짐 위기</b>: %s일 안에 |
| 642 | native/presence.gd:467 | 下一級：<b>%s</b>　解鎖：%s | 다음 직급: <b>%s</b>　해금: %s |
| 644 | native/presence.gd:469 | <h4 class="stand-h">村裡的存在感</h4><p class="desc">鬼要有 | <h4 class="stand-h">마을의 존재감</h4><p class="desc">귀신은 누군가 기억해  |
| 645 | native/presence.gd:471 | <p class="desc">新功能保護期：還有 %s 日不會流失。</p> | <p class="desc">신규 기능 보호 기간: 앞으로 %s일 동안 감소하지 않아요.</p> |
| 646 | native/presence.gd:472 | <p class="desc">上供品：用 %s 個壽包替一隻鬼上供，存在感 +%s（每隻鬼每日一次 | <p class="desc">공양: 복숭아찐빵 %s개로 귀신 1마리에게 공양하면 존재감 +%s(귀신마다 하루 |
| 647 | native/presence.gd:497 | 替 <b>%s</b> 上供：存在感 +%s | <b>%s</b>에게 공양: 존재감 +%s |
| 648 | native/presence.gd:517 | <b>淡化危機</b>　剩 %s 日 | <b>희미해짐 위기</b>　%s일 남음 |
| 649 | native/presence.gd:518 | <b>%s</b>　KPI %s/%s　剩 %s 日%s | <b>%s</b>　KPI %s/%s　%s일 남음%s |
| 650 | native/presence.gd:518 | <br>⚠ %d 隻鬼存在感不足 | <br>⚠ 존재감 부족 귀신 %d마리 |
| 656 | native/rework.gd:163 | 地盤收租：%d 個地盤%s，全村存在感 +%d | 구역 임대료: 구역 %d곳%s, 마을 전체 존재감 +%d |
| 657 | native/rework.gd:163 | ，合約 KPI +%s | , 계약 KPI +%s |
| 658 | native/rework.gd:176 | <b>%s</b> 被%s搶走了！到「地盤」奪回。 | <b>%s</b>, %s에게 빼앗겼어요! ‘구역’에서 탈환하세요. |
| 660 | native/rework.gd:182 | <em class="rw-lost">被%s搶走</em> | <em class="rw-lost">%s에게 빼앗김</em> |
| 662 | native/rework.gd:187 | <div class="rw-turf"><b>陽間地盤 %d</b><small>每日收租：合約  | <div class="rw-turf"><b>이승 구역 %d</b><small>매일 임대료: 계약 KPI +% |
| 664 | native/rework.gd:192 | <p class="rw-raid">⚑ <b>%s</b>（%s）被%s搶走：<br><i>%s< | <p class="rw-raid">⚑ <b>%s</b>(%s), %s에게 빼앗김:<br><i>%s</i></ |
| 666 | native/rework.gd:206 | 奪回地盤：<b>%s</b>%s，出陣的鬼存在感 +6 | 구역 탈환: <b>%s</b>%s, 출전 귀신 존재감 +6 |
| 667 | native/rework.gd:206 | 　合約 KPI +%d | 　계약 KPI +%d |
| 669 | native/rework.gd:216 | <div class="rw-kit"><p class="desc"><b>帶上村裡的產出</b> | <div class="rw-kit"><p class="desc"><b>마을 생산품 챙기기</b>(출발 시 차 |
| 675 | native/rework.gd:276 | 奪回地盤　 | 구역 탈환　 |
| 678 | native/rework.gd:303 | 帶上： | 챙겨 감:  |
| 688 | native/rework.gd:86 | 怕%s　不怕%s | 약함: %s　안 통함: %s |
| 689 | native/rework.gd:97 | 嚇法：%s　嚇功 Lv%d | 겁주는 법: %s　겁주기 실력 Lv%d |

### 建議改整句模板（韓文語序／助詞拼唔順）
| .gd 行 | 現拼法 | 問題 | 建議模板 |
|---|---|---|---|
| n30_data.gd:28–30 | `"打完 " + gate`，`"（" + "、".join(need) + "後）"` | 韓文要「2-4 클리어 후」，前綴拼法得「(클리어 2-4、클리어 3-1 후)」；「、」亦係中文標點 | `L("（{gates} 後）")`，gates 用語言分隔符（韓 `, `），單項模板 `"{g} 클리어"` |
| patrol.gd:206 | 組員 + n + 編制 + n + … + n + 隊 | 拼得通但碎；「隊」前要「개 분대」 | 整句 `"팀원 <b>{n}</b>／정원 {cap}(…)　저승군 {t}개 분대(…)"` |
| patrol.gd:210 | `n + " 隻派了工…"` 等三句 | 韓文「3 마리는…」有空格，可接受 | 改 `"{n}마리는 …"` 模板 |
| patrol.gd:222 | 地頭/地標/主線/需村長 Lv 逐段 | 「필요: 이장 Lv5」語序勉強 | `"거점 {k}/9　랜드마크 {l}/{lt}　메인 {m}/3　권장 귀력 {p}　이장 Lv{lv} 필요"` |
| patrol.gd:225 | `TNAME + "站"` | 現譯「 초소」（巡邏起點） | 確認「站」意思；可改 `"{t} 초소"` |
| patrol.gd:318 | `"第" + CN[i] + "區"` | CN 如譯「일／이…」會變「제일구역」 | 韓文用阿拉伯數字：`"제{n}구역"` |
| patrol.gd:522–524 | 攻擊 +/血 +/組員血 +/%・自己攻擊 + | 拼得通 | 可改 `"공격력 +{p}%・…"` 整句 |
| patrol.gd:555 | `"我的" + SL[tab] + "（" + n + "）"` | 「내 」+ 部位名，通 | — |
| patrol.gd:558–560 | `<option>`、`>升級<small>` 等 HTML 碎片 | 通 | — |
| patrol.gd:580／587 | `"打造了 <b>" + name + "</b>"`、`name + " 升到 Lv" + n` | 韓文「제작 완료: X」「X 강화 완료: Lv3」通 | — |
| ghoststreet.gd:676 | `"（收藏家用 %s 收走了，你%s了 %s）"` + 賺/虧 | 韓文「%s %s」＝「이익 120」，通 | — |
| ghoststreet.gd:820–823 | `"冥幣 −%s"`、`"，" + got`、`"%s加入"`，再用 `got.split("，")` | 中文全形逗號做分隔，韓文冇問題但分隔符寫死中文 | 分隔符抽常數 |
| graveyard.gd:648 | `"%s%s那座%s"` + 其實睡在／睡在／，你擺對了 | 已用「실제로 잠든 곳: 왼쪽 위 무덤」通 | 可改兩條整句 |
| graveyard.gd:777–779 | `ROWW.replace("那座","")` | 見三-6 | 直接用 SPOTS.name |
| presence.gd:207、rework.gd:163／206 | 主句 + 「，出動的鬼再 +%s」「；合約 KPI +%s」 | 通 | — |
| rework.gd:303 | `"帶上：" + "、".join(names)` | 「、」中文標點 | 分隔符用語言設定 |

## 七、要統籌／老闆拍板
1. （統籌）**楊／梁同音「양」**破壞亂葬崗唯一解（見三-4），要程序或 batch4 p6 跟進。唔使老闆。
2. （統籌）part 6「好評」必須＝별점（見三-1）；GY_DEC 韓文（見三-5）；職業 dict_key 顯示名（見二-1）。
3. （統籌跨 part 對齊）地盤＝구역、執念＝미련、送他們安息＝편히 보내기（part 2 gy_panel 亦有）、樓裡有鬼＝귀신 들린 건물、優化小組＝효율화 TF、回靈＝재충전。
要老闆拍板：0 項。
