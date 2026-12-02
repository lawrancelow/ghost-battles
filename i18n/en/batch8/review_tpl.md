# 英文 batch8 B 獨立審稿：整句模板（tpl.json）

- 審稿範圍：en/batch8/tpl.json 228 條（A 162／C 56／D 10），對照 batch8/in_tpl.json、BRIEF_TPL、notes_tpl、glossary、style、DECISIONS、batch8 dictkey 審稿結果。
- 備份：en/batch8/tpl_before_review.json（譯者原交貨）。
- 改後：228 條、0 空；佔位符（%s %d {name} {word} {n} [b]）逐條同原文一致；女主版 0 條殘留 Young Master。
- 審稿腳本：en/batch8/work_review/（gy_check_review.py＝原 gy_fair_check.py，只係改由環境變數讀注入檔；mk_nt.py 由 tpl.json 生成注入檔）。

## 一、改動（前→後→理由）

| key | 前 | 後 | 理由 |
|---|---|---|---|
| 品質・主 | Lead | **Protagonist** | 見下面「品質・主 用字」。 |

其餘 227 條照譯者原譯，冇改。

### 品質・主 用字：按顯示位闊度決定
睇過程序（i18n_d 分支 ui/loc_f.gd `qual()`）：「主」只會喺兩個位出：
1. **名冊列表**（ui/main.gd:1188）：`[b]名[/b] 品質 [b]Lv%d[/b] 標籤`，14px，頭像 60px＋間距 10px。可用闊度大約 274px（viewport 390－sheet 左右各 14－卡片內距 18－頭像 70）。
2. **名冊詳情頁頭**（ui/menus/menus.gd:332）：15px，成行全寬。

派遣揀人列表（右邊有 64px「派遣」掣，最窄嗰個位）會過濾走阿福（`g.k != "afu"`），巡陰收編訊息亦唔會收編主角，所以「主」唔會出現喺窄位。

用遊戲字型 fonts/sans_b.otf／sans_r.otf 14px 實量阿福最闊嗰行：
- `Ah Fook Lead Lv30 Deployed／Strategist` ≈ 196px
- `Ah Fook Protagonist Lv30 Deployed／Strategist` ≈ 240px（仲有大約 30px 位，唔會換行，亦唔會裁字）

即係闊度唔係限制，兩個都放得落。咁就揀意思同一致性較好嗰個：
- **Lead 有歧義**：glossary 入面 Team Lead 係職級（試用／正式／主任 = Temp Ghost／Permanent Ghost／Team Lead），而且 glossary 特登講明帶隊主管唔可以寫 Team Lead，就係為咗避撞。名冊上阿福名後面出個「Lead」，玩家好容易睇成職級或者「隊長」。
- **Protagonist 全庫一致**：dictkey 批「主」（codex pin／sys）＝Protagonist、靈魂圖鑑「主角 Lv%d」＝Protagonist Lv%d、「只限主角」＝Protagonist only。同一個概念喺名冊同圖鑑用同一個字。

所以改成 Protagonist。萬一之後名冊行加多咗嘢（例如再加一個標籤）真係逼到換行，可以考慮 **Hero**（同 Lead 一樣闊，約 32px，又冇職級歧義），不過要成庫一齊改，唔建議只改呢一處。

## 二、逐條審核結果

### A 組 ctx／開機／圖（19 條）：全部通過
- Off／On、Slow／Normal／Fast／Instant、Weak／Unfazed、Idle／Level／Underworld Life：同 batch8 dictkey 審稿結果一致。
- Scare（驚嚇數值）同 glossary K1 一致。
- 開機 6 條：「下載語言包」喺程序入面係進度畫面標題（`"%s\n%s" % [下載語言包, 語言名]`），所以用進行式 Downloading language pack 啱。「先用繁體中文」保留漢字 OK（係語言名）。
- 拿督 = Dato'（glossary D 表）。

### A 組 女主版 @f（143 條）：全部通過
- 逐條同現行英文表（/tmp/c_tab/en.json）做逐字 diff：76 條只係 Young Master→Miss；20 條只改主角代名詞（he/him/his/himself→she/her/herself）或者稱呼；其餘 47 條同現行表一字不差，包括 26 條原本冇 current.en 嘅都同現行表一致。
- 代名詞逐條對過指代：
  - 改咗嘅 20 條全部都係指阿福。story.2fe6e02e20 入面聻嘅 his 照留，啱。
  - 冇改嘅 he 全部都係指其他鬼、黃總、紙紮店老闆、面談員或者 Bryan，冇漏改。
- 稱呼：小紙叫女主一律用 Miss（D30）。story.90c208dcd2 係小紙用第三身講女主：the Young Master … he → Miss … she，啱。
- story.3665fdcf66 Bryan「阿福！兄弟！」女主版譯 Ah Fook! Scholar!：同 style 表一致（Bryan 叫男主 Bro，叫女主 Scholar），通過。
- 人事部信（LETTERS 23–26、47）入面嘅「Dear Mr. Chan Tai Fook」照留：查過 game/joss/joss.gd:286，女主模式會用 `.f`，呢幾封都有 `.f`，女主根本唔會見到 `.t`，所以譯者判斷啱。
- 女主版仍然有「her tie／her necktie」：中文女主版原文都係「領帶」，照跟。

### C 組 亂葬崗（56 條）＋浮字模板：全部通過
- 重跑 gy_fair_check（注入本批最終譯文 56/56，--tab /tmp/c_tab）：
  ```
  en 碑文對 1242、線索句 450、殘留佔位 0、錯誤 0、撞字 0（注入後）
  ```
  TOTAL_ERR 1 係韓文**現行表**楊／梁撞字，唔關英文事；注入韓文建議譯法之後都係 0。
- 14 祭品放入兩個模板（Someone left {off} at my grave.／Whatever's at my grave, it isn't {off}.）讀落都順；14 職業放入 My job in life: {job}.／{J} never held the job {job}. 都順；年代配 I died in my {d}. 都通。
- **王＝Ong**：Ong 係王最常見嘅福建話拼法，大馬同星加坡華人好普遍（例如新加坡第五大姓）。又避開咗黃 Wong（粵拼黃、王都係 Wong）。**保留**。
  - 小提示：福建話 Ong 有時都會用嚟拼黃，所以大馬玩家可能會聯想到黃。不過英文推理只係比較英文字串，Wong／Ong 兩個字串唔同，唔影響唯一解。
- **何＝Hoh**：大馬（同香港、星加坡）最常見嘅拼法其實係 **Ho**；Hoh 係真實存在但較少見嘅變體。保留 Hoh 係因為 glossary I2 已經定咗（酒館何／豪＝Hoh／Hou，避開 Ho），同一個姓全遊戲同一個拼法。
  - **我預先驗證咗 Ho 版本**：將何換成 Ho 再跑 gy_fair_check，英文都係 0 錯、0 撞字（Ho 雖然係 Chow 嘅子字串，但碑文包含關係同中文一致）。如果老闆想用「最廣為人知」嘅 Ho，可以直接換，唔使再改其他嘢。不過要同 glossary I2（酒館何／豪）一齊拍板，因為酒館豪＝Hou 本身已經同 Ho 分得開。

### D 組（10 條）：除咗品質・主之外全部通過
- %s's Phone／%s's Computer／Message to %s／Cooldown %ds／[b]%s[/b] fears %s：佔位符同語序 OK。
- 品質標籤：Blue／Purple／Famous／Green 照留（Famous 同名鬼 Famous Ghost、裝備名品 Famous 一致）；主改成 Protagonist（見上面）。

## 三、要入 glossary 嘅新譯名
- 品質標籤（名冊細字，LocF.qual）：藍 Blue／紫 Purple／名 Famous／**主 Protagonist**／綠 Green。
- 亂葬崗 20 姓（王 Ong、何 Hoh；何 Ho 已預先驗證過可以用）、14 職業（Lorry Driver 保留大馬用法）、14 祭品（連冠詞、細楷）、年代 twenties…eighties。呢啲受依賴鎖保護：改任何一個都要重跑 gy_fair_check。
- 女主版 Bryan「兄弟」（冇 lines_f 嘅句）＝Scholar（style 已經有，glossary 可以補一行指去 style）。
- 文字速度 Slow／Normal／Fast／Instant；開關 Off／On。

## 四、交程序組事項
1. **女主版 @f**：143 條全部都交咗。其中 47 條同男主版一樣（清單見 work_tpl/fem_kinds.json 嘅 same 類）。如果程序組只想收有改動嘅 @f，可以篩走呢 47 條，顯示結果一樣。
2. **語言包失敗訊息**（core/langpack.gd:293 `"%s（%s）"`）：英文會出「Download failed. Check your connection.（net）」，句號後面接全形括號。建議外語版改用半形「 (%s)」，或者將括號放入模板。
3. **墓碑祭品牌**（graveyard.gd:1016 `_tr("祭品・") + off`）：英文會顯示「Offering · a durian」，冠詞細楷。可以接受；如果想靚啲，可以顯示時去掉開頭嘅 a/an 再將首字母大寫（只改顯示，唔好改比較用嘅字串）。
4. 品質・主 改成 Protagonist 之後，名冊阿福行實量約 240px（可用約 274px）。如果之後名冊行再加嘢，請通知翻譯組重新量度。
