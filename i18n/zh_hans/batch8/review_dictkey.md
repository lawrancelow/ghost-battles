# 简中 第八批 A dict_key／internal_cmp 独立审稿 — 2026-12-02

范围：`batch8/in_dictkey_zh_hans.json` 105 条 ↔ `zh_hans/batch8/dictkey.json`；译者笔记 `notes_dictkey.md`。
备份：`dictkey_before_review.json`（审稿前原样）。

## 做法
1. 逐条看 zh_hant、refs、flags，对 glossary（第一至五批节）、DECISIONS 1–38、style.md。
2. 用脚本把 105 条和第一批 `ui.json`／`names_item.json`／`names_ghost.json`（以繁中原文为键）逐条比对：找到 31 条同原文定译，**0 条不一致**。
3. 用脚本扫全部已交简中批次的同一 key：42 条在第三批 story_p1／p2／p4／pb、第四批 chatter_p1／p6 里仍是“照留繁体原字”的占位（当时因 dict_key 不敢动），本批全部改成简体／定译，属预期（见“交程序组”）。
4. 鬼名、讲者名在全库简中正文里的出现次数逐个核对（老僵 28、庞总 294、饿鬼王 53、赶尸匠 17、聻 27、穷鬼 12…），本批译名与正文一致；全库无“𫆏”。
5. 乱葬岗：仿 en/batch6/work_p4/gycheck.py 写了简中版 `zh_hans/batch8/work/gycheck_zh.py`（graveyard.gd 14 个职业＋28 句碑文＋关键词，共 88 项，两两比对繁中与简中包含关系；本批“保安”用本批译文，其余用第一批 ui.json）。结果：缺译 0，**不一致 0**；14 个职业互不包含，与繁中一致。
6. 格式：105＝105，0 空，key 次序与输入一致，无繁体残留。

## 改动
无。译者 105 条全部同意，dictkey.json 内容与备份相同。

## 核对过、同意译者处理的要点
- 拉落地→拉下地：glossary 第五批定译，且与 TAGS 名（第一批 names_ghost）一致。
- 聻 照留：前几批正文 27 处都是“聻”，全库无 𫆏；扩展 C 区字有缺字风险。同意。
- 寄件人／主旨／內文→发件人／主题／正文：refs 只有存在感警告邮件 warn_mail（冼小姐 HR 邮件，有“附件：”），是电邮头，用大陆邮箱叫法合理；字数不变，不影响版面。化宝炉包裹的“寄件人：”（joss_ui.gd，第一批 ui.json）是寄包裹，照留“寄件人”，两者不冲突。
- 单字代码（凡／灵／煞／主／名／王／蓝／紫／重／巧／坦／法／射／尸／魂／妖／厉／使／官／横／飞／隐／壳）：都是单字转单字，徽章宽度不变。“王”同时是酒馆姓氏和 bm 招募品级徽章，简中同字，两用都对。
- 职级／品质：普通、精英、主角、王牌 与第一批一致。
- 兼讲者名与鬼名（穷鬼、饿鬼王、天花姐、阿福、庞总、小纸、讨债鬼、孤寒鬼、推磨鬼）：跟 glossary／第四批鬼名表。
- 拼接碎片 怕／不怕：照留，拼“%s 怕 X、Y”“不怕＋X”通顺。
- internal_cmp 显示字（群、我、妈、新、夜、晨、打卡、旁白、系统、主播）：只转字形，同意。

## 建议（未改，供统筹参考）
- 装备标签“定驚”（eq_ui.gd TAGW 的短标签）简中作“定惊”；同一个 tag 在 abil.json TAGS 的名称是“企定定”，第一批 names_ghost 译“定身”。繁中原文本身就是两个说法，所以照原文分译没错；如果统筹想让装备页和技能页叫法一致，可交中文组决定底本统一，再让各语言跟。

## 要入 glossary 的新译名
| 繁中 | 简中 | 备注 |
|---|---|---|
| 寄件人／主旨／內文（存在感警告邮件 warn_mail 栏位） | 发件人／主题／正文 | 只限电邮头；寄包裹的“寄件人”照留 |
| 定驚（装备标签） | 定惊 | 与 TAGS“企定定＝定身”不同原文 |
| 收屍變（装备标签） | 收尸变 | |
| 吸血治療（标签） | 吸血治疗 | 与第五批“吸血（drain）”一致 |

## 交程序组事项
1. **合并顺序**：下面 42 个 key 在旧批次文件里仍是繁体原字占位，合并时必须以 `zh_hans/batch8/dictkey.json` 覆盖：
   - batch3/story_p1.json：story.e439bbc9ac 屍、e3d18f8ad9 定驚、5620a990d2 拉落地、cc8c565e58 破殼、6f4de42266 斬召喚、9c84223500 範圍、4dfbe628e4 現形、7bff284d3a 遠程、b390efd219 收屍變、eba13a0626 吸血治療、aba49bc32b 紙紮、e53fddc961 厲、e5d7aafe46 橫、9cedb8bebc 飛、097a13811e 隱、558d0513ec 殼、af56d186b0 召喚、a92a75f7a7 反傷、c59ed9e362 嚇氣光環、9814810cd3 霸體、08e99a2255 屍變、eddc5c69dd 突襲、d1c2e66ede 黃總、378b3f3d82 媽、a4095332c9 餓鬼王、0036b6ddd1 老殭、bc0307f9e2 窮鬼、23ab603962 車禍鬼、21febf34c8 牛頭、6b66b2327d 龐總
   - batch3/story_pb.json：story.6c07b5b95a 賭鬼、3833a7e51d 討債鬼、89977234be 無頭鬼
   - batch3/story_p2.json：story.c5b36f6bc2 靈、557ea7b532 趕屍匠；batch3/story_p4.json：story.c1bfdda80a 遊魂阿強
   - batch4/chatter_p1.json：chatter.1f32c4785c 小紙；batch4/chatter_p6.json：chatter.4a4dae52e9 系統、ba96bf8c29 藍、e4fa86a36f 寄件人、812df52c1d 主旨、06057354b9 內文
2. 内部比较照旧用繁中：特别是 presence.gd `WRITTEN`（旁白／系統／寄件人／主旨）、bonds.gd `WRITTEN`（主播）、whatsapp.gd “我”“群”、menus.gd／patrol_menu.gd 的“藍／紫／名／主”、roles.gd 的“主角／王牌”、rts_view.gd “打卡”、sc_select.gd／abil.gd 的“怕／不怕”拼接——只在显示层换译文。
3. 乱葬岗：“保安”简中不变，`zh_hans/batch8/work/gycheck_zh.py` 已验 0 不一致；以后改任何职业／碑文／关键词的简中译文请重跑。
4. “聻”：如字体确认支持 𫆏，要全库一起改，不要只改本批。
