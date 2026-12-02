# 韓文（ko）第七批獨立審稿（一二批增量 84 條）

審稿檔：`ko/batch7/delta.json`（備份 `delta_before_review.json`）。審後 84 條齊、0 空、key 同 `batch7/in_delta.json` 完全對得上。

## 審查範圍同方法
- 逐條對 zh_hant／yue 原文：意思、笑位、語氣、民俗名（Mae Nak＝매낙 跟 glossary）、DECISIONS 1–37。
- 舊譯對照：用 source_v1 refs 搵返每條舊原文同舊韓譯（batch1 names_item／names_ghost、batch2 quest），54 條「只改字」條目全部同舊譯逐字一致（除下面改嗰條引號）。
- 攤位名＝貨品名＋노점：27 個攤位逐個對 `market_goods_live.json` STATIONS→good，再對 batch1 貨品韓譯，全部一致（例：炸香蕉＝바나나 튀김→바나나 튀김 노점；免綁裹屍布（拉鍊款）＝안 묶는 수의(지퍼형)→攤名跟中文原文唔帶括號，안 묶는 수의 노점；Neckflip 年卡攤跟 batch3 Neckflip 연간 이용권）。
- 品牌 Duckson／Neckflip／Lui Char／Tehlah 標籤保留拉丁字（D37、glossary 品牌條）。
- 青檸：長臂凍青檸茶、凍青檸茶、伸手執青檸、quest 兩句 how 全部「라임」（D5／D18）。
- glossary 全部 ❌ 勿用詞（64 個韓文詞）自動掃描：0 殘留；漢字殘留 0。

## 改咗嘅條目（1 條）

| key | 改前 | 改後 | 理由 |
|---|---|---|---|
| names_ghost.4d470e60a9（前女友鬼稱號「交往七年，他只會回『哦』」） | 칠 년 연애, 답장은 늘 'ㅇㅇ' | 칠 년 연애, 답장은 늘 ‘ㅇㅇ’ | glossary「前女友『哦』＝‘ㅇㅇ’」同 style.md 規定韓文引號用 ‘ ’，唔用 ASCII '；第三至六批同一梗全部用 ‘ㅇㅇ’。舊 batch1 譯文本身係 ASCII，合併時 delta 取代舊 key 即自動修正。 |

其餘 83 條照譯者版本，無意見：
- 名鬼天賦／技能名（Nopperabō 혹시 이런 얼굴?、Kuchisake-onna 나 예뻐?、Kappa 접시 물 마를 때까지、Vetala 대답 못 하면 공포、Phi Am 숨도 못 쉬게 짓누름／밤마다 앉으러 옴、Bunian 인간 눈엔 안 보임、Toyol 작은 발자국・침대 밑 물건 강탈 等）同 batch1 一致，短、有梗。
- 軍團鬼稱號笑位保留（배가 곧 밥솥、찐빵이 찜통에서 나오기도 전에 사라짐、무전기를 손에서 안 놓음 等）。
- 看場鬼＝구역 관리 귀신，同 D36「地盤＝구역」及 batch5 lore 一致。

## 交統籌事項
1. 要老闆拍板：0 條。
2. 新定譯名（入 glossary，譯者 notes 已列，審稿確認）：
   - 市集攤位「X攤」＝貨品韓譯＋ 노점（攤名唔帶貨品括號說明）。
   - Duckson 紙紮吹風機＝Duckson 종이 드라이어（攤＝Duckson 종이 드라이어 노점）。
   - Neckflip 陰間串流年卡＝Neckflip 저승 스트리밍 연간 이용권；Neckflip 年卡＝Neckflip 연간 이용권。
   - 簽到打卡槍＝출근 체크 건。
3. glossary 過時處（合併時改）：
   - §D5 第 153 行「凍檸茶（m_ningmengcha）＝아이스 라임티……待老闆確認」→ D18 已定，刪「待老闆確認」。
   - §D5 第 154 行普通凍檸茶例子列咗「水鬼」→ 救生圈水鬼 how 原文已改凍青檸茶＝아이스 라임티，應刪「水鬼」。SYNC_20261202.md 同一說明一齊更新。
4. 他批殘留（我冇改，唔屬本批範圍）：batch1 names_item「不准回『哦』」＝'ㅇㅇ' 금지 仍用 ASCII 引號，建議整合時改 ‘ㅇㅇ’ 금지；另 batch3–6 work 檔（zh2ko、tm、corpus 等工作檔）仍有 ASCII 'ㅇㅇ'，屬工作檔，唔影響正式譯文。

冇改其他批檔案；冇 git commit。
