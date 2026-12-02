#!/usr/bin/env python3
# 生成 godot/tools/i18n/new_templates_C.json：C 組新加嘅顯示 key／整句模板（交翻譯組按四語譯＋審稿）
# 每條：zh_hant（＝遊戲入面嘅字面，翻譯組按 key 譯）、yue、refs（自動按現行源碼搵行號）、note（點用＋舊碎片譯文參考）、proposed（建議譯法，只作參考／測試模擬；翻譯組定稿為準）
import json, os, re, sys
WT = sys.argv[1] if len(sys.argv) > 1 else '/home/claude/wt/i18n_c/godot'
T = '/tmp/c_tab/'
idx = json.load(open(T + 'index.json'))
tabs = {l: json.load(open(T + l + '.json')) for l in ['zh_Hans', 'en', 'ja', 'ko']}
def tr(z, l):
    k = idx['zh'].get(z) or idx['yue'].get(z)
    return tabs[l].get(k) if k else None
def refs(s):
    out = []
    lit = '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'
    for dp, ds, fs in os.walk(os.path.join(WT, 'native')):
        for f in sorted(fs):
            if not f.endswith('.gd'): continue
            for no, ln in enumerate(open(os.path.join(dp, f), encoding='utf-8'), 1):
                if lit in ln: out.append({'at': 'native/%s:%d' % (f, no)})
    return out
E = []
def add(zh, note, proposed=None, yue=''):
    E.append({'zh_hant': zh, 'yue': yue, 'refs': refs(zh), 'note': note, 'proposed': proposed or {}})

# ---------------- 亂葬崗（推理題，公平底線） ----------------
SURN = ["陳", "林", "黃", "李", "張", "王", "吳", "劉", "蔡", "楊", "鄭", "何", "謝", "羅", "梁", "周", "許", "曾", "蕭", "郭"]
EN_S = ['Chan', 'Lam', 'Wong', 'Lee', 'Cheung', 'Ong', 'Ng', 'Lau', 'Choi', 'Yeung', 'Cheng', 'Hoh', 'Tse', 'Law', 'Leung', 'Chow', 'Hui', 'Tsang', 'Siew', 'Kwok']
KO_S = ['진', '임', '황', '이', '장', '왕', '오', '유', '채', '양', '정', '하', '사', '나', '량', '주', '허', '증', '소', '곽']
JA_S = ['陳', '林', '黃', '李', '張', '王', '呉', '劉', '蔡', '楊', '鄭', '何', '謝', '羅', '梁', '周', '許', '曾', '蕭', '郭']
HS_S = ['陈', '林', '黄', '李', '张', '王', '吴', '刘', '蔡', '杨', '郑', '何', '谢', '罗', '梁', '周', '许', '曾', '萧', '郭']
for i, s in enumerate(SURN):
    old = {l: tr(s, l) for l in tabs}
    add('亂葬崗〔姓〕' + s,
        '亂葬崗推理題專用：只譯「%s」呢個姓（「亂葬崗〔姓〕」係語境標記，唔好譯出嚟）。用喺「我姓{sn}。」同墓碑名（姓＋名）。**20 個姓譯出嚟必須互不相同（大細楷都唔可以撞）**，否則推理題會有兩個解。現行共用 key 譯法：%s（英「黃」＝W、「王」冇譯；韓楊梁同為양，係要拆開嘅原因）。英文建議跟英文組 notes_p4（王＝Ong，大馬常見拼法；統籌例亦可 Wang）；韓文王＝왕、梁＝량。' % (s, json.dumps(old, ensure_ascii=False)),
        {'en': EN_S[i], 'ko': KO_S[i], 'ja': JA_S[i], 'zh_Hans': HS_S[i]})
JOBS = ["會計", "保安", "外賣員", "補習老師", "茶室頭手", "地產經紀", "夜班護士", "羅里司機", "收銀員", "銀行櫃員", "文員", "網約車司機", "小販", "人事專員"]
EN_J = ['Accountant', 'Security Guard', 'Delivery Rider', 'Tutor', 'Kopitiam Barista', 'Property Agent', 'Night-Shift Nurse', 'Lorry Driver', 'Cashier', 'Bank Teller', 'Office Clerk', 'E-hailing Driver', 'Hawker', 'HR Officer']
JA_J = ['会計士', '警備員', 'デリバリー配達員', '塾講師', 'コピティアムの店長', '不動産仲介', '夜勤の看護師', 'トラック運転手', 'レジ係', '銀行の窓口係', '事務員', '配車アプリの運転手', '屋台の店主', '人事担当']
KO_J = ['회계사', '경비원', '배달 기사', '학원 강사', '찻집 바리스타', '부동산 중개인', '야간 근무 간호사', '트럭 기사', '계산원', '은행 창구 직원', '사무직', '택시 앱 기사', '노점상', '인사 담당자']
for i, j in enumerate(JOBS):
    add('亂葬崗〔職業〕' + j,
        '亂葬崗推理題專用：只譯職業名「%s」（〔〕語境標記唔譯）。顯示喺「我生前是{job}。」「{J}沒做過{job}。」等線索、墓碑卡「生前」欄、結算列。原本 GY_JOBS 鍵係 dict_key（照留中文），所以要另開。**14 個職業譯名必須互不相同**。建議名取自各語言 batch6 notes_p4（英文模板已寫成唔使冠詞；韓文模板「{job} 일을…」唔使助詞）。' % j,
        {'en': EN_J[i], 'ja': JA_J[i], 'ko': KO_J[i], 'zh_Hans': tr(j, 'zh_Hans')})
OFF = ["榴槤", "麻將牌", "一封沒拆的公司信", "老花眼鏡", "麥芽飲品罐", "椰漿飯", "計算機", "粉筆", "安全帽", "一串鑰匙", "舊手機", "萬字票", "紅包", "藍白拖鞋"]
EN_O_FIX = {'榴槤': 'a durian', '椰漿飯': 'a packet of nasi lemak', '安全帽': 'a safety helmet'}
for o in OFF:
    pr = {l: tr(o, l) for l in tabs}
    if o in EN_O_FIX: pr['en'] = EN_O_FIX[o]
    add('亂葬崗〔祭品〕' + o,
        '亂葬崗推理題專用：只譯祭品「%s」（〔〕語境標記唔譯）。用喺「我的墳前，有人放了{off}。」「我的墳前放的不是{off}。」同墓碑下「祭品・」牌。**14 個祭品譯名必須互不相同**。現行共用 key 譯法：%s（榴槤／安全帽／椰漿飯係物品名大楷，句中讀落唔順，英文建議改冠詞小楷）。' % (o, json.dumps({l: tr(o, l) for l in tabs}, ensure_ascii=False)),
        pr)
DEC = ["二", "三", "四", "五", "六", "七", "八"]
EN_D = ['twenties', 'thirties', 'forties', 'fifties', 'sixties', 'seventies', 'eighties']
for i, d in enumerate(DEC):
    add('亂葬崗〔年代〕' + d,
        '亂葬崗推理題專用：年齡線索「我走的時候{d}十幾歲。」嘅 {d}（%s＝%d0 幾歲）。要配返各語言現行模板：英「I died in my {d}.」→ %s；日「死んだとき、私は{d}十代だった。」→ 漢數字 %s；韓「저는 {d}0대에 떠났어요.」→ 阿拉伯數字 %d；簡中 %s。**七個年代譯出嚟必須互不相同**。舊做法借共用 key「%s」（英 Two…、韓 2），英文唔通。' % (d, i + 2, EN_D[i], d, i + 2, d, d),
        {'en': EN_D[i], 'ja': d, 'ko': str(i + 2), 'zh_Hans': d})

# 其他組別新模板由各檔追加
extra = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'new_templates_C_extra.json' if os.path.exists(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'new_templates_C_extra.json')) else 'new_templates_extra.json')
if os.path.exists(extra):
    for e in json.load(open(extra, encoding='utf-8')):
        add(e['zh_hant'], e['note'], e.get('proposed'), e.get('yue', ''))
miss = [e['zh_hant'] for e in E if not e['refs']]
if miss: print('⚠ 搵唔到出處：', miss)
out = os.path.join(WT, 'tools', 'i18n', 'new_templates_C.json')
json.dump(E, open(out, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('寫咗 %d 條 → %s' % (len(E), out))
