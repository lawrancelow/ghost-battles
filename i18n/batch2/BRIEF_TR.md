# 第二批（任務文字）翻譯說明（統籌 2026-12-01）

你係《過勞鬼大作戰》某一種語言嘅**譯者**。之後會有另一個人獨立審稿。

## 背景、老闆已定規矩
先讀 /home/claude/ghost-battles/i18n/REVIEW_BRIEF_b1.md 嘅「遊戲背景」「老闆已定」兩節（全部照守）。
**再讀 /home/claude/ghost-battles/i18n/DECISIONS_20261201.md（老闆 12-01 最新定案，優先於 glossary／style 舊寫法）。**

## 你要讀
1. `<語言>/glossary.md`、`<語言>/style.md`：術語、文風（必須跟）。
2. 第一批已審定嘅譯名：`<語言>/batch1/names_ghost.json`、`names_item.json`（簡中另有 `ui.json`）。鬼名、物品名、地名、介面詞一律跟呢度，唔好自己另譯。
3. 輸入：`batch2/in_quest.json`，780 條 {key, zh（中文底本，以呢個為準）, yue（粵語原句，睇語氣用）, flags, refs}。refs 係遊戲檔案位置（/home/claude/wt/int/godot/ 入面），睇唔明語境就去查。

## 要求
- 意思、語氣、笑點齊；似目標語言母語遊戲文案，唔似機翻。任務名要短、有畫面。
- 諧音梗換成目標語言類似效果嘅笑話；能流暢直譯就直譯。
- 佔位符（%s、%d、{x}、[b]、[color]、\n、（舞台指示））一個唔少、次序同原句一致（目標語言語序需要調次序時，只限具名佔位符 {x}；%s／%d 唔准調次序）。
- flags 有 concat_fragment 嘅係半句碎片：照碎片譯，喺 notes 列出，等程序改模板。
- 簡中：用內地規範簡體同用詞；唔好殘留粵語、港台詞。

## 輸出（`/home/claude/ghost-battles/i18n/<語言>/batch2/`）
- `quest.json`：{key: 譯文}，780 條，腳本核對 0 漏 0 空、佔位符逐條一致。
- `notes.md`（中文）：新定譯名（要補 glossary）、換梗、難處理、碎片清單。

## 規矩
同統籌溝通一律用中文。唔好用任何 Fable 模型。做完用中文回覆：條數、核對結果、最難三句。
