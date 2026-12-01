# 英文第四批 part 3（chatter_data：arch 水鬼/小鬼/遊魂/紙人/殭屍、enter、feud、gen、named 阿福/白無常/餓鬼王前段）譯註

- 輸入 `batch4/in_3.json` 1041 條 → 輸出 `en/batch4/chatter_p3.json` 1041 條（key 次序同輸入）。
- 工作檔：`en/batch4/work_p3/`（tr_*.tsv 逐條譯文、build.py、ctx.py 上下文抽取、ctx.txt、side.txt 中英對照）。
- 核對腳本：`en/batch4/check_p3.py` → 錯誤 0、空 0；佔位符（{N}/{n}/{B}）逐條一致；CJK 殘留 0（內部鍵除外）；非 ASCII 只有 —。提示 2 條（老學究兩句偏長，屬角色腔調，保留）。
- 已讀並照守：DECISIONS 1–31、glossary v4（含 H 節）、style.md、batch3 CONSOLIDATE。

## 1. 做法
- chatter_data 每句有 [粵, 中] 兩個版本，抽字後變兩個 key（約 300 對）。兩個 key 係同一角色同一句，英文**用同一譯文**；腳本確認同一組（refs 同一個 key 底下）入面，除咗呢啲粵/中對，**冇兩個角色講同一句英文**。
- 阿福 named 句對照第三批女主版（fem）譯文嘅句式（例：Turns out... Company training never covered that／Best perk of the Underworld: nobody saying...／Three o'clock. On reflex, I opened...），男女版結構一致。
- 新鬼入村 {N}、{n}、{B} 性別未知：代名詞一律 they/them（中文「他」係泛指）。arch「new」句「{N}進村？」統一 "{N} moved in?"。

## 2. 新定譯名（建議補 glossary）
| 中文 | 英文 |
|---|---|
| 殭屍兵 | jiangshi soldier（跟 batch1 Jiangshi Soldier） |
| 殭屍額頭尋人啟事 | missing-person notice（跟 batch3） |
| 老夫（清朝老學究自稱） | this old scholar（第三人稱，跟老殭「this official」做法一致） |
| 學生（殭屍兵拜見村長） | this humble student |
| 雜工（阿福：我們請的是雜工） | odd jobs（CEO of Odd Jobs／Odd-jobbers have to eat too） |
| 孟婆婆（乖寶寶小鬼） | Granny Meng |
| 老黑（白無常叫黑無常） | Old Black |
| 白無常帽「一見就收」 | Reaped at First Sight（對 Fortune at First Sight） |
| 「準時下班」（新四字） | Clock Out On Time（剛好四個字） |
| 非戰之罪（證明書） | Defeat Not Attributable to Performance |
| 戰敗險／魂飛魄散險／來世保險 | Defeat Insurance／Soul Obliteration Plan／afterlife insurance |
| 殭屍幣 | JiangshiCoin |
| 填表申請表／…的申請表 | Application to Fill Out a Form／Application for the Application to Fill Out a Form |
| 工傷表 | workplace injury form（跟 batch2 Workplace Injury） |
| 紅油（討債） | red paint（跟 batch1 Red Paint Splash） |
| 冷氣機（雪女＋旱魃） | aircon（D7） |
| 許冠傑 | Sam Hui |
| 飲早茶／糯米雞／叉燒包 | yum cha／lo mai gai／char siu bao |
| 紙紮名牌梗 Lui Char／Air Jordang／Chanai／Padah／勞力士 | 照留（Rolex 用真名，同原文一樣） |
| 陰間 Tumpang、ApaKhabar、LRT、Cherating | 照留（大馬特色） |

## 3. 換梗／處理
- 「四四四」會員編號：英文加半句 "That's 'death-death-death' in Chinese."（跟 glossary G3「四號夠衰」做法）。
- 文青殭屍「今晚月色好美（其實我想講：我好悶）」：直譯，英文讀者唔識夏目漱石梗都睇得明括號反轉。
- 老學究「子曰：跳而時習之」→ "To hop, and to practice hopping in due season—is that not a joy?"（仿 Analects 通行英譯）。
- 無臉鬼「我今天沒臉見了二十個客戶」→ "I faced twenty clients today. Without a face."（face 雙關）。
- 雪女「我負責冷場」→ "I'll freeze the room."；旱魃「暖場——熱到她走」→ "I'll warm things up—until she's too hot to stay."
- 暴躁紙人「誰把我摺了一角」→ "Who dog-eared me?!"
- 惡作劇小鬼「畫了一個鬼臉」→ "a ghost face"（雙關）。
- 吊死鬼條脷曬衫「（含糊）撐得住」→ "(garbled) I'b fide."（伸住條脷講 I'm fine 嘅發音，係刻意，唔係錯字）。
- 「趕著投胎」：英文冇呢個俗語，寫成 "There's a saying: 'in a rush to be reborn.' Not me."
- 衝浪水鬼原文英文 "bro" → 改 **dude**（glossary：Bro 係 Bryan 專屬）；DJ 遊魂「Bro，這首歌…」→ "Yo,"。**投資殭屍**（arch zombie[8]、enter zombie[11]）原文英文 "Bro"，係 crypto bro 原型，**照留 Bro**——請統籌確認係咪接受（如唔接受可改 "Dude"／刪稱呼）。
- 粵英夾雜（Let's have a meeting、buy the dip、vibe、team building…）英文版自然融入，唔保留中英切換。

## 4. 同一 key 多處用（已揀啱晒所有語境嘅譯法）
- 「二十二度。」（冷氣 friends A、B 同句）、「三點。」（手機 rivals A、B 同句）：原文刻意兩個講同一句，key 共用，英文必然一樣。
- 「我才是！」＝"No, I am!"（volt fight B／face fight B）→ 所以 volt A 譯 "I'm the most electrifying ghost here!" 先接得順。
- 「我比你高！」＝"I'm taller than you!"（long fight B 轆轤首／height fight A 竹竿鬼）。
- 「壽包。」（enter 餓鬼美食部落客＋gen「今晚吃什麼」×2）＝"Longevity buns."
- 「我們請的是雜工。」（enter 餓鬼廚師／小鬼 CEO）＝"We're hiring for odd jobs."
- 「哈——」＝"Ha—"（亦用於 sc_daily.gd、daily_town.gd 老闆吐氣字）；「哇啊！」＝"Waaah!"（亦用於 street.gd 路人尖叫）；「哈哈哈！」「哈哈哈哈！」亦用於 standup.gd 觀眾笑聲。

## 5. 內部鍵（internal_cmp，照留中文）
- `chatter.be2fde7f2d`「晨」、`chatter.2d8f0e9d13`「夜」——chatter.gd 用嚟比對時段標籤，唔顯示。

## 6. 跨 part 依賴（請統籌合併時對一對）
同一組對白有幾句喺其他 part／舊批次，我呢邊嘅譯法預設咗對方大概咁譯：
- gen[14][0]（part 5）「贏了！今晚加菜！」→ 建議 "We won! Extra dish tonight!"，先接到我嘅 "Extra what?" / "One more longevity bun." / "...I guess that counts."
- feud upside friends A「我的腰。」（part 2）→ 建議 "My back."（我嘅謎語："Riddle: what hurts more the longer it hangs?" / 答 "Correct. Fresh pain-relief patch today."）
- feud height rivals A「你看什麼？往上看。」（part 6）→ 建議 "What are you looking at? Look up."（我嘅 B："What are you looking at? Look down. I'm hopping around your knees."）
- feud diva friends B「你老公幾點下班？」（part 2）→ 我嘅 A "Tomorrow. Yours?"，建議 B 用 "What time does your husband get off work?"
- feud bones rivals A「我也是。」B「……那我多跳一支舞。」（part 2）接我嘅 "I've got two hundred six today."
- gen[27][1]「是。」、gen[28][2]「真的？」、gen[12][2]「是什麼？」、gen[13][1]「是啊。」、aircon rivals「我知道。」、bones united「好。」等短句喺舊批次／其他 part，譯法通用無問題。

## 7. 交程序組
1. **女主模式**：DB.N() 現時只將中文「少爺」換「大小姐」。英文版紙紮管家句（12 條含 "Young Master"）要加 Young Master → Miss 替換（跟 D30 女主稱呼 Miss）。
2. **主角改名**：DB.N() 換「阿福」「阿福哥」；英文版要對應換 "Ah Fook"、"Brother Fook"（afu[7]「Fu 哥」我譯 "Brother Fook"）。
3. {N}／{n}／{B} 英文用 they/them，名字插入後文法無問題。

## 8. 拿不準（唔使老闆拍板，留審稿參考）
- 暴躁紙人「我已經寫了投訴信！！用他來寫！！」理解為「寫喺 Bryan 身上」（佢用我嚟抹汗，我用佢嚟寫信），譯 "ON HIM!!"。
- height united「Bryan 又找我們打三對一。」「我們兩個，加上他自己。」「很公平。」原文邏輯就係咁（Bryan 自己都算埋入三個），照直譯。
- 白無常 baiwu[10]「做工頭好」標籤 p:boss，理解為派去做工頭位，譯 "Being foreman is great."（glossary 工頭＝Foreman）。
