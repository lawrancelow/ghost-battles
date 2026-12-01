#!/usr/bin/env python3
# [p84] 市集第 4–6 章已過審美術＋資料匯入（老闆選用：r7_goods4、r7_stall4a/b、r14_goods5（紙紮重畫版）、r8_stall5a/b、r8_goods6、r8_stall6a/b）
# 用法（喺 godot/ 目錄行）：
#   python3 tools/devkit/art/market_ch456_import.py <art_pending 目錄> <第 5 章紙紮商品切圖目錄>
#   art_pending＝meeting-assets 分支 art_pending/（market_stall/cut_ch4..6、market_goods/cut_ch4、cut_ch6）
#   第 5 章商品：meeting-assets 嘅 cut_ch5 係老闆打回嘅舊版（非紙紮）；用 coord-archive art/r14/goods_ch5_paper_gpt_view.jpg 按物件切出嚟嘅版本
# 做嘅嘢：
#   1. 新攤 26 台 × 三段外觀 → assets/spr/mvs_c<章>_<名>{,_2,_3}.webp（240×200 貼底）
#   2. 商品圖示 → mvi_c<章>_<名>.webp（160×160 置中）：新商品＋本章獨有嘅現有商品（跨章招牌嘆氣包／補丁紙衣／紙紮兵器唔換）
#   3. data/market_goods_live.json：GOODS、STATIONS、maps_add["3"/"4"/"5"]、wants_like、ci、icon_set（現有商品換定稿圖示）
#   價錢＝market_ops.json goods[章] 已排好嘅價（同條街階梯一致）；解鎖＝價 ×30、升級起價＝價 ×9（同第 3 章規則）；
#   每單時間＝按街同階（食／兵 階+2、衣 階+1、飾 階+3、奢 階+4，最多 12 秒）。數值細調交 meter 量測。
import sys, json, os
from PIL import Image
AP, C5 = sys.argv[1], sys.argv[2]
def fit(src, dst, W, H, pad, bottom):
	im = Image.open(src).convert("RGBA"); im = im.crop(im.getbbox())
	k = min((W - 2 * pad) / im.width, (H - 2 * pad) / im.height)
	im = im.resize((max(1, round(im.width * k)), max(1, round(im.height * k))), Image.LANCZOS)
	out = Image.new("RGBA", (W, H), (0, 0, 0, 0))
	out.paste(im, ((W - im.width) // 2, (H - pad - im.height) if bottom else (H - im.height) // 2), im)
	out.save(dst, "WEBP", quality=92, method=6)
# 名：[商品粵, 商品中, 攤粵, 攤中, 介紹粵, 介紹中, wants_like]
NEW = {
 4: {
  "zhaxiangjiao": ["炸香蕉", "炸香蕉", "炸香蕉檔", "炸香蕉攤", "炸到咔咔聲，香到樹上嗰位都探個頭落嚟。", "炸得咔咔響，香到樹上那位都探頭下來。", "m_jiaoye"],
  "beixin": ["碼頭工人背心", "碼頭工人背心", "碼頭工人背心檔", "碼頭工人背心攤", "碼頭搬貨搬到天光，件背心濕咗又乾，乾咗又濕。", "碼頭搬貨搬到天亮，背心濕了又乾，乾了又濕。", "m_jiushengquan"],
  "kebaya": ["可峇雅紙衫", "可峇雅紙衫", "可峇雅紙衫檔", "可峇雅紙衫攤", "娘惹手繡花樣，著住好似去飲喜酒——唔好揀白色。", "娘惹手繡花樣，穿上像去喝喜酒——別挑白色。", "m_jiaoye"],
  "jingdun": ["香蕉莖盾", "香蕉莖盾", "香蕉莖盾檔", "香蕉莖盾攤", "香蕉莖夠韌，擋得住指甲，擋唔住樹上嗰陣笑聲。", "香蕉莖夠韌，擋得住指甲，擋不住樹上那陣笑聲。", "m_jiushengquan"],
  "tieding": ["鐵釘護頸", "鐵釘護頸", "鐵釘護頸檔", "鐵釘護頸攤", "傳說一口釘釘入佢後頸，佢就變返做人。我哋做成護頸——自己戴，安心啲。", "傳說一根釘子釘進她的後頸，她就變回人。我們做成護頸——自己戴，安心點。", "m_jiushengquan"],
  "baihua": ["白花髮夾", "白花髮夾", "白花髮夾檔", "白花髮夾攤", "雞蛋花香飄過嚟，唔一定係佢——可能係你個髮夾。", "雞蛋花香飄過來，不一定是她——可能是你的髮夾。", "m_jiaoye"],
  "xiekou": ["紅鞋鞋扣", "紅鞋鞋扣", "紅鞋鞋扣檔", "紅鞋鞋扣攤", "扣好紅鞋扣，行夜路唔怕甩鞋——甩咗都冇人敢執。", "扣好紅鞋扣，走夜路不怕掉鞋——掉了也沒人敢撿。", "m_jiaoye"],
  "duckson": ["Duckson 紙紮風筒", "Duckson 紙紮吹風機", "Duckson 紙紮風筒檔", "Duckson 紙紮吹風機攤", "長頭髮洗完唔使再掛上樹晾，一吹就乾。", "長髮洗完不用再掛上樹晾，一吹就乾。", "m_ningmengcha"],
  "luichar": ["Lui Char 熱帶限定款", "Lui Char 熱帶限定款", "Lui Char 熱帶限定款檔", "Lui Char 熱帶限定款攤", "蕉葉綠，碼頭限定，排隊排到落水。", "蕉葉綠，碼頭限定，排隊排到水裡去。", "m_ningmengcha"],
 },
 5: {
  "baizhou": ["白粥鹹蛋", "白粥配鹹蛋", "白粥鹹蛋檔", "白粥配鹹蛋攤", "清清淡淡，食完好好上路。鹹蛋幫你剝埋——你成身包住，唔方便。", "清清淡淡，吃完好好上路。鹹蛋幫你剝好——你全身裹著，不方便。", "m_waimai"],
  "shalong": ["紗籠", "紗籠", "紗籠檔", "紗籠攤", "一條布，男女老幼都著得，著住瞓都得。", "一塊布，男女老少都能穿，穿著睡覺也行。", "m_waimai"],
  "lalian": ["免綁裹屍布（拉鍊款）", "免綁裹屍布（拉鍊款）", "免綁裹屍布檔", "免綁裹屍布攤", "唔使再搵人幫你解繩，自己一拉就得——Pocong 排晒隊。", "不用再找人幫你解繩，自己一拉就行——Pocong 都在排隊。", "m_mingbiao"],
  "bolizui": ["玻璃碎罐", "玻璃碎罐", "玻璃碎罐檔", "玻璃碎罐攤", "擺喺窗口閃吓閃吓，飛頭見到都要兜路。", "擺在窗口閃閃發光，飛頭看見都要繞路。", "m_mingbiao"],
  "jingji": ["荊棘欄柵", "荊棘欄柵", "荊棘欄柵檔", "荊棘欄柵攤", "鄉下人喺屋邊種有刺嘅植物，等飛頭唔敢低飛——我哋做成欄柵，砌埋就用得。", "鄉下人在屋邊種帶刺的植物，讓飛頭不敢低飛——我們做成欄柵，拼好就能用。", "m_mingbiao"],
  "xiangnang": ["墳頭定位香囊", "墳頭定位香囊", "墳頭定位香囊檔", "墳頭定位香囊攤", "跳到半路唔記得返邊個墳？索一索就搵到路。", "跳到半路忘了回哪個墳？聞一聞就找到路。", "m_mingbiao"],
  "jingquan": ["飛頭頸圈", "飛頭頸圈", "飛頭頸圈檔", "飛頭頸圈攤", "個頭飛出去之前戴好，返嚟對位一秒搞掂。", "頭飛出去之前戴好，回來對位一秒搞定。", "m_mingbiao"],
  "neckflip": ["Neckflip 陰間串流年卡", "Neckflip 陰間串流年卡", "Neckflip 年卡檔", "Neckflip 年卡攤", "追劇唔使飛出去，喺棺材入面睇到天光。", "追劇不用飛出去，在棺材裡看到天亮。", "m_ifon"],
 },
 6: {
  "canquan": ["員工飯票", "員工餐券", "員工飯票檔", "員工餐券攤", "一張飯票食一餐，過咗十二點就作廢——同你啲假期一樣。", "一張餐券吃一頓，過了十二點就作廢——跟你的假期一樣。", "m_mengpotang"],
  "biandang": ["加班飯盒", "加班便當", "加班飯盒檔", "加班便當攤", "八點派、九點凍、十點食，十一點仲喺度做。", "八點發、九點涼、十點吃，十一點還在做。", "m_mengpotang"],
  "lifu": ["晉升禮服", "晉升禮服", "晉升禮服檔", "晉升禮服攤", "升職典禮著一次就收埋——因為下一次唔知幾時。", "升職典禮穿一次就收起來——因為下一次不知道是什麼時候。", "m_xizhuang"],
  "wenjia": ["文件夾盾", "公文夾盾", "文件夾盾檔", "公文夾盾攤", "擋得住老細掟埋嚟嘅文件，擋唔住佢跟住打嚟嘅電話。", "擋得住老闆丟過來的文件，擋不住他接著打來的電話。", "m_zhiku"],
  "dakaqiang": ["簽到打卡槍", "簽到打卡槍", "簽到打卡槍檔", "簽到打卡槍攤", "一槍一個印，遲到一分鐘都抹唔甩。", "一槍一個印，遲到一分鐘都抹不掉。", "m_zhiku"],
  "diaosheng": ["員工證掛繩", "員工證吊繩", "員工證掛繩檔", "員工證吊繩攤", "條繩掛喺頸度，放咗工都除唔低。", "繩子掛在脖子上，下了班也摘不下來。", "m_jiabandeng"],
  "xiongzhang": ["升職襟章", "晉升胸章", "升職襟章檔", "晉升胸章攤", "金光閃閃，襟咗上心口，人工都冇加。", "金光閃閃，別在胸前，工資也沒加。", "m_jiabandeng"],
  "luichar": ["Lui Char 董事會限量款", "Lui Char 董事會限量款", "Lui Char 董事會限量款檔", "Lui Char 董事會限量款攤", "董事局每人一個，你嗰個入面淨係得會議紀錄。", "董事會每人一個，你那個裡面只有會議紀錄。", "m_tangyi"],
  "tehlah": ["Tehlah 集團專車", "Tehlah 集團專車", "Tehlah 集團專車檔", "Tehlah 集團專車攤", "自動駕駛，自動返公司，自動 OT。", "自動駕駛，自動回公司，自動加班。", "m_tangyi"],
 },
}
# 本章獨有嘅現有商品：換定稿圖示（切圖檔名 → 商品 id）
OWN = {4: {"st_jiaoye": "m_jiaoye", "st_xianyu": "m_xianyu", "st_ningmeng": "m_ningmengcha", "st_jiushengquan": "m_jiushengquan"},
	5: {"st_waimai": "m_waimai", "st_shougongcu": "m_shougongcu", "st_baogu": "m_baogu", "st_mingbiao": "m_mingbiao", "st_ifon": "m_ifon", "st_xifei": "m_xifei", "st_paoche": "m_paoche"},
	6: {"st_mengpotang": "m_mengpotang", "st_zhiku": "m_zhiku", "st_xizhuang": "m_xizhuang", "st_jiabandeng": "m_jiabandeng", "st_tangyi": "m_tangyi"}}
BT = {"food": 2, "weapon": 2, "cloth": 1, "acc": 3, "lux": 4}
ops = json.load(open("data/market_ops.json"))["goods"]
man = json.load(open("assets/spr_manifest.json"))
L = json.load(open("data/market_goods_live.json"))
ics = L.setdefault("icon_set", {})
n_img = 0
for ch, items in NEW.items():
	ci = ch - 1
	rows = {}
	for street, rs in ops[str(ci)].items():
		for r in rs: rows[r["sid"]] = (street, r)
	add = {}
	for nm, v in items.items():
		sid = "st_c%d_%s" % (ch, nm); gid = "m_c%d_%s" % (ch, nm)
		street, r = rows[sid]; price = int(r["price"]); tier = int(r["tier"])
		for n in (1, 2, 3):
			key = "mvs_c%d_%s%s" % (ch, nm, "" if n == 1 else "_%d" % n)
			fit("%s/market_stall/cut_ch%d/%s_s%d.png" % (AP, ch, sid, n), "assets/spr/%s.webp" % key, 240, 200, 3, True)
			man[key] = "res://assets/spr/%s.webp" % key; n_img += 1
		ikey = "mvi_c%d_%s" % (ch, nm)
		src = ("%s/%s.png" % (C5, sid)) if ch == 5 else ("%s/market_goods/cut_ch%d/%s.png" % (AP, ch, sid))
		fit(src, "assets/spr/%s.webp" % ikey, 160, 160, 6, False); man[ikey] = "res://assets/spr/%s.webp" % ikey; n_img += 1
		L["GOODS"][gid] = {"n": [v[0], v[1]], "icon": ikey, "price": price}
		L["STATIONS"][sid] = {"n": [v[2], v[3]], "art": "mvs_c%d_%s" % (ch, nm), "good": gid, "how": [v[4], v[5]],
			"base_time": min(12, tier + BT[street]), "base_out": 1, "unlock_cost": price * 30, "up_cost0": price * 9, "up_mul": 1.18,
			"worker_slots": 3, "miles": [10, 25, 50, 100, 150, 200], "anim": {"fx": ["drip", "bob"], "pts": [[0.35, 0.35], [0.5, 1.0]], "c": "#e0a040"}}
		L["wants_like"][gid] = v[6]; L["ci"][gid] = ci
		add.setdefault(street, []).append(sid)
	# 街內按階排
	for street in add: add[street].sort(key=lambda s: rows[s][1]["tier"])
	L["maps_add"][str(ci)] = add
	for f, gid in OWN[ch].items():
		ikey = "mvi_c%d_%s" % (ch, f[3:])
		src = ("%s/%s.png" % (C5, f)) if ch == 5 else ("%s/market_goods/cut_ch%d/%s.png" % (AP, ch, f))
		fit(src, "assets/spr/%s.webp" % ikey, 160, 160, 6, False); man[ikey] = "res://assets/spr/%s.webp" % ikey; n_img += 1
		ics[gid] = ikey
L["_doc"] += "　2026-12-01 [p84] 第 4–6 章已過審新攤 26 台＋商品（第 5 章用紙紮重畫版 r14）：價＝market_ops goods 已排價，解鎖＝價 ×30、升級起價＝價 ×9；icon_set＝本章獨有現有商品換定稿圖示（跨章招牌唔換）。"
json.dump(man, open("assets/spr_manifest.json", "w"), ensure_ascii=False)
json.dump(L, open("data/market_goods_live.json", "w"), ensure_ascii=False, indent=1)
print("圖 %d 張；新攤 %d；換圖示 %d" % (n_img, sum(len(v) for v in NEW.values()), sum(len(v) for v in OWN.values())))
