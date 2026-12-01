# 英文第四批 part 5 獨立審稿（chatter_data 名鬼閒聊 n30_kasaobake → pocong）

- 審稿：2026-12-02，逐條睇晒 832 條（416 個 index，31 隻鬼；[0] 粵語版／[1] 國語版共用一個英文）。
- 對照：DECISIONS 1–32、en/glossary（E／G／H 表）、style.md、batch1–3 已有譯法（Bun Shop／Warehouse／Lumber Yard／Sticky Rice Paddy／trident／Hungry Ghost King／Black Impermanence／Sister Ceiling／Ms. Sinn 等全部一致）。
- 總評：質素高。換梗大部分到位（save for a rainy day、think outside the box → bottleneck、laughter is the best medicine → overdose、hybrid work、ghost followers 等），口吻、punchline 位置、{N}＝they、Bro 冇濫用（全 part 冇 bro）、冇宗教詞、冇 Michelin、美式拼寫，都守住。必改只係 5 處用字／語感問題，冇錯譯。

## 必改（已改入 chatter_p5.json，同步改 work_p5/tr_a.py、tr_b.py、tr_d.py；build.py 重跑結果同改後檔完全一致）

| key | 原文 | 舊譯 | 新譯 | 理由 |
|---|---|---|---|---|
| chatter.104783941d / .4969ba9cf3（窮鬼 rival） | Bryan 請大家飲嘢，冇請我。我企喺隔籬聞。 | ...I stood next to them and smelled. | ...I stood next to them and sniffed. | "smelled" 單獨用會讀成「我好臭」，意思變咗；原意係喺隔籬聞吓杯嘢 |
| chatter.5d83dcefdb（山魈 1） | 我得一隻腳，但係跳得高過你哋兩隻腳。 | ...higher than you lot with two. | ...higher than any of you with two. | "you lot" 係英式口語，違反 style §1／D7 美式中性 |
| chatter.5dc0f22a0c / .e65c9208b4（裂口女 p:bun） | 包子鋪？我包包好靚。……你覺得呢？ | The Bun Shop? My buns are very pretty. ...Don't you think? | The Bun Shop? The buns I make are very pretty. ...Don't you think? | 美式英文 "my buns"＝我個屁股，加埋「你覺得呢？」變成性暗示，原文冇呢層意思 |
| chatter.131fe34ca6 / .1ff44186a4（Penanggal 夜） | 夜晚飛出去，個月亮好圓。我都好圓——個頭嚟講。 | Flying out at night, the moon is so round... | When I fly out at night, the moon is so round... | 懸垂修飾語：英文讀成「月亮飛出去」 |
| chatter.ec8716760c（Kasa-obake 7） | 有人叫我「縮骨遮」。我唔係，我係傳統手工。 | ...I am not. I am traditional handcraft. | ...I am not. I am traditionally handmade. | "I am traditional handcraft" 文法唔通；保留 "I am not" 嘅老派硬朗語氣 |

## 建議（未改，可改可唔改）

| key | 現譯 | 建議 | 理由 |
|---|---|---|---|
| chatter.12a7d05c3a（Kasa-obake 4） | ...couldn't fold back all night. | ...couldn't fold myself back up all night. | 讀得順啲 |
| chatter.7f459d6408（Mae Nak 7） | Someone asked why I can't let go. | Someone asked why I won't let go. | 「點解唔放手」係問意願，won't 先接得住後面「手太長放唔到」嘅轉折 |
| chatter.b135da1fd2（Nopperabo 夜） | Not to scare anyone. So I don't scare anyone. | Not to scare people. To keep from scaring them. | 兩句同字重複，第二句有啲硬 |
| chatter.7f5cdd0838（無頭鬼 1） | I see where I'm going with the head in my hands, so... | I steer by the head in my hands, so... | "with the head in my hands" 易讀成「雙手抱頭」（沮喪）嘅慣用語 |

## 要老闆拍板
- 無。

## 機械核對（check_p5.py，改後）
- 條數 832＝832、0 漏 0 空、佔位符 {N} 逐條一致、CJK 殘留 0、非 ASCII 0（只有 — · ~）、跨鬼完全相同句 0。
- 備份：chatter_p5_before_review.json。
