# 民俗核查 第二輪（factcheck_r2）

獨立核查員　2026-11-30
只看 r1 改過的行，核對以下四份檔案和改動記錄 `fix_r1_changes.md` 是否一致、改得對不對：
- `join_draft.json`
- `join_chapter.md`
- `plan.md`
- `n30_lore_fix.json`

另外用 `grep` 搜了一次 `godot/` 全倉，看看舊說法有沒有殘留在別的檔案。

## 〇、機械檢查（全部通過）

- **新句子**：改動記錄的 32 句新字串，在 json、md、plan 第八章三處都找得到。
- **舊說法**：檸檬、手指變長、こぼさないで、汝這笑臉、食煙斗、Dia duit、誰是對的、骨灰盅、送我歸鄉、敲牆腳、トイレ、六隻腳等，在三份劇本裡都是 0 次。
  - 唯一一次「晚安」是枕返 おやすみ 的中文 gloss，是對的。
- **一致性**：
  - plan 第八章和 `join_chapter.md` 沒有差異。
  - md 表格和 json 的 lines、zh 對照表、女主 `_f` 版逐句比對：0 差異。
  - zh 表沒有缺漏，也沒有殘留舊 key。
- **plan 其他節**：
  - 「已核對」「晾衫竹」「galah 就是」「中元」「喉細如針」「家人卻要付出代價」「The Sun」「jerangkong」都已清除。
  - Hantu Galah 的網上流傳說法已明確標注。
- **`n30_lore_fix.json`**：13 個 key 列出的檔案，和實際含有該鬼的檔案完全吻合，沒有漏列，也沒有錯列。內容未套用，符合「交程序組下個補丁」的安排。

## 一、逐項結論

| r1 項目 | 結論 | 說明 |
|---|---|---|
| Dullahan | 通過 | Haigh! 已改。粵語 gloss 寫「你好」、中文寫「嗨」，都正確。 |
| Aswang | 通過 | 改成長舌、像吸管，和 lore 一致。 |
| 垢嘗 | 通過 | お風呂、どこ？、演出梗、第 3 句、trait「沖涼房」都已改。 |
| 無臉鬼 | 通過 | 粵語 gloss 已改成「晚上好」。 |
| 河童 | 通過 | こぼれる…… 已改。 |
| 窮奇 | 通過 | 孰為直者？已改。 |
| 塗壁 | 通過 | 「用棍掃牆腳」「民俗書」已改：男女版、演出梗、trait、lore（柳田〈妖怪名彙〉1938）都改對了。 |
| 鎌鼬 | 通過 | lore 已改成飛驒，沒有寫「神」。 |
| 餓者髑髏 | 通過 | lore 已註明是昭和、1960 年代。 |
| Hantu Bonceng | 通過 | lore 已改成「2011 年電影令這個講法流行」。 |
| Hantu Galah | 通過 | plan 的字義、來源、笑點自查都已改。 |
| Toyol | 通過 | 誤引已刪，加了 Toyol 條目作來源。 |
| Jenglot | 通過 | 台詞改成「最多十二公分」，lore 改成印尼。 |
| Hantu Jerangkung | 通過 | plan 和 lore 都換成保守寫法和兩個可靠來源，The Sun 已刪。 |
| 推磨鬼 | 通過 | plan 和 lore 都加了「（本作改寫）」。 |
| 餓鬼王（plan） | 通過 | 出處已改，不提節日，不引經典。另見第二節提示 1。 |
| 狐妖 | 通過 | 汝之笑，偽也。已改。 |
| 牛鬼 | 通過 | 演出梗和 trait 都改成「一堆蜘蛛腳」，沒有數字。 |
| 夜叉、般若 | 不再檢查 | 統籌已決定保留原名。 |
| **Kapre** | **退回** | 見 A |
| **Mae Nak** | **退回** | 見 B |
| **聶小倩** | **退回** | 見 C |
| **Vetala** | **退回** | 見 D |
| **`n30_lore_fix.json` 套用說明** | **退回** | 見 E |

### A. Kapre　退回
- 劇本、lore、trait 都改對了。
- 但 `data/nat/newghost.json` 第 217 行的 **title「樹頂食大煙」** 沒有列入 fix。這是玩家會看到的稱號，「大煙」仍然是鴉片的意思。
- 建議：
  - title 改為「樹頂食雪茄」，加入 fix 的 `nw_kapre`。
  - 同一檔的技能名「大煙圈」（第 524、527、1907 行）也可能被讀成「大煙＋圈」，建議改為「雪茄煙圈」。

### B. Mae Nak　退回
劇本和 n30 lore 都改成青檸了，但遊戲裡還有 5 處把「檸檬」寫成 Mae Nak 撿的那個果，fix 都沒有列：

| 位置 | 內容 |
|---|---|
| `data/nat/mv_story.json` 4253–4254 | 「一個檸檬又跌咗落高腳屋底。Mae Nak 隻手伸長兩丈執返上嚟……」（粵、中兩行） |
| `data/nat/chain.json` 631–632 | 「霧谷茶葉沖枯井水；檸檬跌咗落高腳屋底，Mae Nak……」 |
| `data/nat/outpost.json` 1134–1135 | 同上一句 |
| `data/nat/skills2.json` 937 | 技能名「伸手執檸檬」 |
| `data/market_ops.json` 753 | 同一款霧谷茶的材料「茶葉＋井水＋檸檬」 |

- 以上 5 處都改成「青檸」。中文版：「一顆青檸又掉到高腳屋底下」；技能名：「伸手執青檸」。
- 對應的源碼也要一起改，否則重新生成時會被舊字蓋回：
  - `tools/mv_story_src.py` 523
  - `tools/outpost_build.py` 96–97
  - `tools/skills/skills2_build.py` 154
- 以下和 Mae Nak 無關，**不用改**：
  - 旱魃、中暑鬼的「凍檸茶」；
  - 河口蕉園特產「檸檬」（mv_story 4158）。

### C. 聶小倩　退回
- 劇本和 trait 都改對了。
- 但 `data/nat/newghost2.json` 的 **title「骨灰想返鄉」** 仍然同時帶著 r1 指出的兩個錯：「骨灰」（她沒有火化）和「返鄉」（原文是歸葬安宅）。
- 建議 title 改為「朽骨想遷葬」，加入 fix 的 `nw_niexiaoqian`。

### D. Vetala　退回
- 新 trait「你一答啱，佢就飛返上樹，搬佢返村要搬好多轉。」內容正確。
- 但舊 trait 在 `data/lang_zh.json` 和 `core.json` 的 `LANG_ZH` 裡有中文對照，新句沒有。簡中、繁中介面會直接顯示粵語。
- 要在兩處補上：「你一答對，它就飛回樹上，搬它回村要搬好多趟。」

其餘 12 句新 lore 或 trait：n30 的 lore 本身就是中文書面語，newghost 的 trait 本來就沒有 zh 欄，所以都不需要補對照。

### E. `n30_lore_fix.json` 套用說明　退回
note 只叫程序組改 `godot/data/` 下的 json。但有些 json 是由源碼生成的，只改 json 的話，下次 build 會被舊字蓋回：
- `nat/newghost.json` 由 `tools/newghost/ng_src.py` 生成，舊 Kapre 字串在第 197–203 行。
- `nat/newghost2.json` 由 `tools/newghost/ng_src2.py` 生成，舊字串在：
  - 鎌鼬 248
  - 塗壁 300–301
  - 牛鬼 182
  - 聶小倩 150
  - 垢嘗 225

`jsgen/n30_data.gd` 等網頁版鏡像也仍然帶著舊字（例如 Jenglot「馬來世界」），要重新生成。

建議在 note 加一句：
「ng_src.py／ng_src2.py 是源頭，先改源再 build；套用後重跑 jsgen，再用 grep 確認舊字串為 0。」
並把 A–D 的 title、技能名、zh 對照一併補進 fix。

## 二、提示（不屬於 r1 範圍，不計入結論）

1. `core.json` 和 `nat/data.json` 裡 `eguiking`（餓鬼王）的 trait 寫「喉細如針，肚大如鼓」。這是玩家看得到的 trait，用的正是 plan 已刪掉的佛經式說法。如果要和 plan 統一，可改為「肚大喉細，食極都吞唔落。只認包子當工資。」由統籌決定。
2. `chatter_data` 裡 Tikbalang 有一句「我食煙斗」。菲律賓民間有 Tikbalang 吸煙的說法，這次沒有逐一查證，只標記，留待下一輪。

## 三、數字

- 核對 r1 項目 24 項：**通過 18**、**退回 4**（Kapre、Mae Nak、聶小倩、Vetala）、統籌已決定 2（夜叉、般若）。
- fix 套用說明：退回 1。
- 劇本三檔（json、md、plan）的機械一致性：0 差異。
- 劇本裡的舊說法殘留：0。
- 遊戲資料裡的舊說法殘留：12 處，都不在 fix 裡。
  - 數據檔 8 處：Kapre title 1、Mae Nak 5、聶小倩 title 1、Vetala 的 zh 對照 1。
  - 生成源碼 4 處，要改源。
