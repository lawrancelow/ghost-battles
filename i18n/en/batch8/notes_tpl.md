# 英文 batch8 B：整句模板（tpl.json）譯者筆記

- 輸入：batch8/in_tpl.json 228 條（A 162／C 56／D 10）→ 輸出 en/batch8/tpl.json 228 條，0 空。
- 生成腳本同中間檔：en/batch8/work_tpl/（build.py、fem_cur.json、fem_kinds.json、gy_fair_check_en.py、nt_en.json）。
- 自檢：佔位符（%s %d {name} {word} {n} [b]）同原文逐條一致；除 — · ~ 同開機畫面嘅「繁體中文」外全部 ASCII；女主版 0 條殘留 Young Master。

## 一、A 組

### ctx／開機／圖
| key | 英文 | 備註 |
|---|---|---|
| ctx.toggle_off／on | Off／On | 照暫譯 |
| ctx.speed_slow／mid／fast／instant | Slow／Normal／Fast／Instant | 照暫譯 |
| ctx.fear_tag／nofear_tag | Weak／Unfazed | 跟 batch8 dictkey（浮字「Light · Weak −12」） |
| ctx.idle_tag／level_tag／daily_tag | Idle／Level／Underworld Life | 跟 dictkey |
| ctx.scare_stat | Scare | 用喺「Scare ×1.5」同夜班頂欄「Scare 120」；glossary K1 街道裝置欄＝Scare |
| 開機 6 條 | Downloading language pack／Download failed. Check your connection.／Cancel／Use 繁體中文 for now／This language isn't available in this version.／"  ~%s" | 照暫譯。「繁體中文」保留漢字（係語言名；開機字型本身有中文） |
| image.5bf6a3ef86 拿督 | Dato' | glossary D 表 |

### 女主版（fem，143 條）
交貨鍵＝id（即原 key），合併時請寫入 key_f（`<id>@f`）。全部 143 條都交咗（brief 要求 0 空），分三類（見 work_tpl/fem_kinds.json）：
- **changed 20 條**：主角代名詞 he/him/his/himself → she/her/herself，或稱呼改動：
  chatter.5ad4c3a266、chatter.7d68dd0080、chatter.8cd25ce936、chatter.a7f6963004、chatter.e6cc85dd7c、quest.16eca93c2b（Bryan 日記「he never answered」→ she）、story.07704fd502、story.128be495ce、story.2fe6e02e20（阿福 her hand；聻照用 his）、story.3665fdcf66、story.6ae7b385e3、story.90c208dcd2、story.deec3ab298、ui.1fcaf4ab26、ui.30a08650e8、ui.47fc3206f7、ui.8ce7624406、ui.a05810c3bb、ui.e4e1063ece、ui.fb23eb155c。
  - story.3665fdcf66 Bryan「阿福！兄弟！」：quests beats[1] 冇 lines_f，女主版改 **"Ah Fook! Scholar!"**（style §9：Bryan 叫女主「同學」＝Scholar；Bro 只畀男主）。
  - story.90c208dcd2「因為少爺包的時候…」：小紙第三人稱講女主 → "Because Miss added a few tears while she was making them."
- **miss 76 條**：只係小紙「Young Master」→「Miss」（D30）；句入面嘅 he 指其他鬼，照留。程序第一期 `_rename_loc` 本身都會換，交 @f 同結果一致，冇副作用。
- **same 47 條**：句入面嘅 he/his 唔係指主角（指其他鬼、黃總、紙紮店老闆、面談員等），或者冇代名詞，照抄現行譯文。其中：
  - 黃總公司人事部／Kelvin 同事信（data.0744784da6、286ce6354e、34da994ca2、3b01dae451、c4f0131664、11eeade051、773c277acb）係 joss.json LETTERS 嘅 `.t`，呢幾封都有 `.f`（大學學生事務處版），女主模式根本唔會顯示 `.t`，所以「Dear Mr. Chan Tai Fook」照留。
  - 媽媽信（ma00/03/04/09/10、gh02）冇 `.f`，女主會見到，但全部用 you 稱呼主角，冇要改。
  - story.06e7009200「掛在他脖子上」＝被賣鬼條頸（查過 mv_story MAPS[2].beats[3]），照留 his。
  - story.57955e7e99 Toyol「His notebook」＝Bryan 本簿，照留。

## 二、C 組：亂葬崗專用 key（56 條）＋浮字模板

| 類 | 英文 |
|---|---|
| 20 姓 | 陳 Chan、林 Lam、黃 Wong、李 Lee、張 Cheung、**王 Ong**、吳 Ng、劉 Lau、蔡 Choi、楊 Yeung、鄭 Cheng、何 Hoh、謝 Tse、羅 Law、梁 Leung、周 Chow、許 Hui、曾 Tsang、蕭 Siew、郭 Kwok |
| 14 職業 | Accountant、Security Guard、Delivery Rider、Tutor、Kopitiam Barista、Property Agent、Night-Shift Nurse、Lorry Driver、Cashier、Bank Teller、Office Clerk、E-hailing Driver、Hawker、HR Officer |
| 14 祭品 | a durian、mahjong tiles、an unopened company letter、reading glasses、a can of malt drink、a packet of nasi lemak、a calculator、chalk、a safety helmet、a bunch of keys、an old phone、a 4D ticket、a red packet、blue-and-white slippers |
| 7 年代 | twenties … eighties（配模板 "I died in my {d}."） |
| 發現：{name}怕{word}！ | Found: {name} is scared of {word}! |

- 王＝**Ong**（大馬福建拼法，跟 batch6 notes_p4；避開黃 Wong 同音，D34）。何＝Hoh（glossary I2 避 Ho）。
- 祭品照建議改冠詞小楷（模板 "Someone left {off} at my grave."；墓碑牌 "Offering · a durian" 可接受）。
- 職業照 batch6 notes_p4／dictkey（模板已寫成唔使冠詞）。羅里司機保留大馬味 Lorry Driver（如統籌要純美式改 Truck Driver，只影響顯示）。

### 亂葬崗驗證結果
用 /home/claude/wt/i18n_c/godot/tools/tests/gy_fair_check.py（複製成 work_tpl/gy_fair_check_en.py，只改注入來源：把 new_templates_C.json 56 條嘅 proposed.en 換成本批 tpl.json 譯文，56/56 注入），--tab /tmp/c_tab：

```
注入（本批交貨）：en 碑文對 1242、線索句 450、殘留佔位 0、錯誤 0、撞字 0
現行表：        en 碑文對 1242、線索句 450、殘留佔位 0、錯誤 0、撞字 0
```
英文 **0 錯**（A 碑文包含關係同中文逐對一致、B 四組一對一、C 模板佔位符、D 450 條線索句一對一）。TOTAL_ERR 1 係韓文現行表楊／梁撞字（韓文組範圍，注入後韓文都 0）。

補充自查：20 姓／14 職業／14 祭品／7 年代大細楷不分互不相同。姓氏之間有字串包含（Ng ⊂ Cheung／Wong／Yeung…，Ong ⊂ Wong），粵拼姓氏本質如此；姓係整個詞顯示（「My surname is Ong.」、墓碑名「Ong Mei Ling」），而且邏輯用中文比較，唔影響唯一解。職業、祭品之間 0 包含。

## 三、D 組（10 條）
| 中文 | 英文 |
|---|---|
| %s 的手機／%s 的電腦 | %s's Phone／%s's Computer |
| 傳訊息給 %s | Message to %s |
| 冷卻 %d 秒 | Cooldown %ds |
| [b]%s[/b] 怕 %s | [b]%s[/b] fears %s（嚇法詞 Light／Cold／Strange Sounds… 由 LocF.join 用逗號分隔） |
| 品質・藍／紫／名／主／綠 | Blue／Purple／Famous／Lead／Green |

- 品質・名＝Famous（同 dictkey「名」、名鬼 Famous Ghost 一致，唔用 Famed）；品質・主＝Lead（名冊細字要短；dictkey 單字「主」譯 Protagonist 係另一個位）。

## 四、新定譯名（建議寫入 glossary）
- 女主版 Bryan「兄弟」（冇 lines_f 嘅句）＝Scholar。
- 亂葬崗 20 姓表（王＝Ong）、14 職業、14 祭品（連冠詞）、年代 twenties…eighties：依賴鎖，改任何一個要重跑 gy_fair_check。
- 品質標籤 Blue／Purple／Famous／Lead／Green。

## 五、疑問
1. fem 冇需要改嘅 47 條都照抄交咗（為咗「0 空」）。如程序組只想收有改動嘅 @f，可以用 work_tpl/fem_kinds.json 篩走 same 類，結果一樣。
2. 品質・主 用 Lead；如果 UI 想同 dictkey 一致用 Protagonist（較長），請統籌拍板。
