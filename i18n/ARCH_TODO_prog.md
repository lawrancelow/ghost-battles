# 程序組待辦（翻譯組轉交，統籌 11-30 彙總）
- 簡中：換 Noto CJK SC 字體（現 TC 子集缺 162 簡體字＋“”）；抽字用 zh.get(原文, 原文)。
- 英文：「全部資源」按鈕譯 "All" 量寬（hui_meet #31、onboard/need.gd 同串）；彎引號、ō/é 缺字→英文一律 ASCII 或加英文後備字體；"A B." 字距檢查。
- 韓文：Noto Sans KR、按詞斷行（word-break keep-all）；對白 >60 字靠自動換行要上機看；pilot 中 <br> 匯入轉 \n。
- 日文：鬼宅 UI 簡稱「屋敷」上機確認；日文字體不能借 TC（字形不同）。

## 12-02 第三批譯者回報（程序組）
- kpi_ui.gd:32 替換值寫死繁體「少爺／大小姐」，簡中等模式會冒繁體，要按語言取值（譯文保留 {少爺} 佔位）。
- dict_key 條（靈、煞、凡、趕屍匠等）同時用於圖鑑顯示，顯示時要另外映射成各語言。
- ABIL.nw_kuaidi.act.tg.sel＝"mech:召喚" 係選擇器，extract.py 要補 internal 旗標。
- 抽字底本過時：strings_story.json 係補丁 85 前抽的，之後改過的句（Mae Nak 青檸、Kapre 雪茄、聶小倩、鎌鼬、塗壁、垢嘗等）key 已變。合併前要重抽、對比，新 key 另開補譯（batch3b）。
- play.json「水鬼上岸喝凍檸茶」中文要改「凍青檸茶」（飲嘅係 m_ningmengcha）。
- 中文組：lore 開發備註要刪（#404 Orang Minyak、#408 出處待核對、#417 暫代圖，見 en/batch3/notes_p2.md）；塗壁台詞「敲我的腳」同 trait/lore「用棍掃牆腳」唔一致；塗壁 lore zh 欄有粵語「冇用」；story.f00bb76ce8「她們驗了一次」應為「他們」（糯婆＋馬面）；女主出場「陳大福，女，十八歲」核對係咪刻意；story.2c768c79c5 講者欄抽錯（＝台詞）。
- 匯入：日文第一批 key「長臂凍檸茶」要映射到新字「長臂凍青檸茶」；所有語言同理（key 用繁中原文，原文改咗就要重映射）。
- 日文女主版：quest_f.json 用 key@f，女主模式先查 key@f，冇就用原 key。pg_songding[1]、n30_chengsi[5] 嗰批要補女主版。
- 酒館隨機名碎片（林、明）拼接要加空格（英文）；{少爺} 英文換 Young Master／Miss；交接便條疊圖字英文較長要睇位。
- 美術：Kapre 造型而家係煙斗，中文已改雪茄（老闆定案），造型要唔要改屬美術組，記低。
- 第五批：codex LIST[].reg（韓他泰馬歐日意）係 REG 查表鍵，extract 補 dict_key；樓層名（BLD.levels 港式 vs LEVELS.fln）各語言要按位置生成；yinbing look／gear_slot、zones look.name 係美術規格，確認唔顯示就唔抽；STRINGS.level「級」英日要放數字前（Lv N）；收益×2 掣截頭兩字問題；表姐女主版物品（螢光筆）缺 key；「好」「關」一 key 多用要拆。
- 第六批介面（各語言 batch6/notes_p*.md「建議改整句模板」「交程序組」節有齊 .gd 行號）：先格式化後查表（gy_panel、mv_bridge、offer_jobs、pt_run、lb_run、mk_fun_ui）；冇包 L()/T()（pt_hud、pt_run、qx_impl、tower*.gd、native/*.gd、mv_scene_stub）；中文字串 replace／begins_with／contains（ob.gd:94/269、mv_bridge.gd:216、main.gd:808、ghoststreet.gd:194、rts.gd:580、graveyard.gd:777、rivals.gd:122-127、story_vox.gd:27）；共用 key 要拆（第、分/快/慢/盾/手/攻、好、關、三分、趕走了！、冥幣、告急、怕/閒著/等級/陰間日常 internal 又顯示）；「、」「，」join/split 按語言；寫死全形括號；女主「少爺」分支（offer_jobs、ml_data）；萬單位；樓層生成；亂葬崗同音姓（英 Wong×2、韓 양×2）；zone_data.gd:259「分區」存檔鍵唔可以翻譯；出擊·／王座· 係 id。
- ob.gd replace：ui.58a3c631e6 底本「村門外…開張了」但 ob.gd 現行 replace 用「出村門外…開放了」，字面對唔上，簡中（及其他語言）模式 replace 會失效；改用 key 判斷。
- 第八批 dictkey 審稿（12-02）：①RES_HELP（資源名→說明句）抽字錯配，6 條 key 嘅 yue 欄係資源名、zh_hant 係說明句，顯示層唔好用 yue 欄查資源名，要清走或資源名優先查自己 key；②「王」key 拆：姓 vs 品級（鬼王）；③黃總 key 拆：聊天標題（帶敬稱）vs 敵人／boss 名；④技能 tag 10 條舊名（定驚、拉落地、破殼、斬召喚、範圍、停回血、現形、遠程、收屍變、吸血治療）同現行 abil/codex TAGS（企定定、全體、單體爆發、收屍）唔一致，重抽並統一 eq_ui TAGW；⑤「不怕」＋嚇法詞拼接改整句模板；⑥主播 key 拆（網紅／新聞）；⑦裝備類（重輕巧）唔套「%s系」；⑧圖鑑「系」掣 52px、亂葬崗碑卡長職業名要換行；⑨joss.gd:425 拼物品名英文要空格、kpi_ui.gd:245 replace「紙紮」對外語無效。
- 第八批模板（12-02）：ctx.toggle_off refs 含 mv_plus.gd:574/586 彈窗「關」＝關閉（Close），唔係開關 Off，要另開 key（日 閉じる、英 Close）；名冊品質細字（名鬼／主人公 等全稱）量闊度；亂葬崗碑卡長職業名換行；開機畫面「先用繁體中文」掣各語言長度。
- 中文組：女主線（18 歲學生）會唔會收到黃總公司人事部信／Kelvin 同事來信，fem.json 冇女主版，要確認／補寫。
- launch.gd:373「　約 %s」嘅 %s 係中文「%d 秒／%d 分鐘」，外語要本地化時間單位（A 組）。
- 中文組（12-02 第八批審稿）：繁中女主模式嘅「他→她」6 條（chatter.8cd25ce936、chatter.e6cc85dd7c、quest.16eca93c2b、story.6ae7b385e3、ui.1fcaf4ab26、ui.47fc3206f7）要核對現行 DB.N 女主替換有冇處理，冇就補入 fem.json；開機 BOOT 表重生成、開機小字庫補「正在体」等字（A 組）。
- langpack.gd:293「%s（%s）」外語改半形括號；墓碑祭品牌外語去冠詞首字大寫（可選）。
