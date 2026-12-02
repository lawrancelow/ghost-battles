#!/usr/bin/env python3
"""韓文第六批（介面）跨 part 統一＋跨批清 D34／D36 舊譯（統籌 12-02）。

用法：
  python3 consolidate_apply.py --dry   # 只列改動，唔寫檔
  python3 consolidate_apply.py         # 寫 json＋同步工作檔（可重放：已改過嘅條目自動跳過）

每條改動：(json 相對 ko/ 路徑, key, 舊子串 或 None＝整句換, 新字串, 理由)
- 改 json 前備份：batch6 → ui_pN_before_consolidate.json；其他批 → *_before_consolidate_b6.json
- 同步工作檔（按 in 檔序號搵行／塊），原檔備份 *_before_consolidate_b6；
  重跑譯者 build 會得返同一結果（work_cons/verify_builds.py 沙盒驗證）。
"""
import json, os, re, shutil, sys, glob, collections

I = '/home/claude/ghost-battles/i18n/'
R = I + 'ko/'
DRY = '--dry' in sys.argv

P = 'batch6/ui_p{}.json'
B1 = 'batch1/names_item.json'
B2 = 'batch2/quest.json'
B3 = 'batch3/story_p{}.json'
B4 = 'batch4/chatter_p{}.json'
B5 = 'batch5/data_p{}.json'

D36 = 'DECISIONS 36（韓）'
E = [
 # ---------- part 1 ----------
 (P.format(1), 'ui.5150f75124', '가호', '지원', D36 + '：加持＝지원（同 p6 勵鬼加持／停止加持一套；street.gd:3770 拼「叫 name 加持」）'),
 (P.format(1), 'ui.9cae636315', '뚱보', '방 회장', 'DECISIONS 36 通用：vfx_cat「胖」係龐總錯字 → 방 회장'),
 (P.format(1), 'ui.016c36c105', '망고', '라임', 'DECISIONS 36 通用＋D5／D18：Mae Nak 伸手摘嘅一律라임（中文底本交中文組改）'),
 (P.format(1), 'ui.6934baabd4', '이승과 저승의 경계', '이승저승 경계', D36 + '：陰陽交界＝이승저승 경계（p3／p4 已用）'),
 (P.format(1), 'ui.f62dcab033', '‘%s’ 예약어예요', '‘%s’은(는) 예약어예요', 'p1 審稿建議 1：補助詞（同 #1051「‘%s’을(를)」做法）'),
 (P.format(1), 'ui.cf1c347512', '‘%s’ 예약어예요', '‘%s’은(는) 예약어예요', '同上（國語版）'),
 (P.format(1), 'ui.2067508b64', '드롭될 기회가 있어요', '확률로 드롭돼요', 'p1 審稿建議 2：去翻譯腔（#665／#718 一齊改）'),
 (P.format(1), 'ui.6959dd98b5', '드롭될 기회가 있어요', '확률로 드롭돼요', '同上'),
 # ---------- part 2 ----------
 (P.format(2), 'ui.acf3b66b58', '‘영역’', '‘구역’', D36 + '：地盤＝구역（p6 主介面分頁「地盤」＝구역）'),
 (P.format(2), 'ui.d7414b0130', '(정원 필요)', '(빈 정원 필요)', 'p2 審稿建議 3：要有編制＝要有空位'),
 (P.format(2), 'ui.3906b73cb0', '“당신들도', '“너희도', 'p2 審稿建議 4：반말尾配당신들唔順'),
 (P.format(2), 'ui.a2cda5a89c', '저 사람들……', '저 귀신들……', 'p2 審稿建議 5：對象係三隻孤魂'),
 # ---------- part 3 ----------
 (P.format(3), 'ui.7f6c53842a', '버프／군중 제어', '지원／군중 제어', D36 + '：加持＝지원（輔助職業說明）'),
 (P.format(3), 'ui.d7d91138d1', '%s품・직급: %s', '%s 등급・직급: %s', '品（pin 代入）同 p2 po_view「%s 등급」一致；避「범혼품」'),
 (P.format(3), 'ui.943cb4d9b7', '겁주기 방식이 맞는 편성', '겁주기가 맞는 편성', D36 + '：嚇法按全庫多數＝겁주기（全庫 11 處）'),
 # ---------- part 4（policy／patrol／rework／graveyard 提示；改完要跑 gycheck）----------
 (P.format(4), 'ui.a3e105c7ab', '설비에 붙여 버프까지 줄 수 있어—', '설비에 붙여 귀신 지원까지 할 수 있네—', D36 + '：勵鬼加持＝귀신 지원（p6 一套）；龐總하게체'),
 (P.format(4), 'ui.c05ca3f8ee', None, '잡귀나 명귀를 설비에 붙여 귀신 지원을 할 수 있네. 명귀 지원이 가장 세지.', D36 + '：加持＝지원；名鬼＝명귀（全庫 61 處）'),
 (P.format(4), 'ui.da9201b349', '재충전 속도', '충전 속도', '回靈＝충전（全庫多數 4:1，p6 介面「충전 속도」）'),
 (P.format(4), 'ui.c3e6a33cb7', '(저승돈＋미련)', '(저승돈＋집념)', '執念（材料）＝집념（p2 材料名、p6 打造介面同句）'),
 (P.format(4), 'ui.62dbd6421e', '미련으로', '집념으로', '同上'),
 (P.format(4), 'ui.47227e32d0', '겁주는 법: ', '겁주기: ', D36 + '：嚇法＝겁주기（p3 標籤「겁주기: %s」）'),
 (P.format(4), 'ui.35c2f6fb70', None, '영혼을 누르면 무엇을 기억하는지 들을 수 있고, 비석을 누르면 비문이 보여요. 영혼을 하나씩 자기 무덤 앞으로 끌어다 놓으세요(영혼을 먼저 누르고 무덤을 눌러도 돼요). 방향 계산법은 오른쪽 위 ‘규칙’을 누르세요.', 'p4 審稿建議：教學「혼」同線索／結算統一「영혼」'),
 # ---------- part 5 ----------
 (P.format(5), 'ui.d2b13a0f7c', '공포 점수 %s', '공포 수치 %s', D36 + '：驚嚇值按全庫多數＝공포 수치（p4／p6 共 3 處）'),
 (P.format(5), 'ui.7a44191ec1', '겁주기 방식: ', '겁주기: ', D36 + '：嚇法＝겁주기'),
 (P.format(5), 'ui.7cd62c5068', '‘안정상’', '‘든든상’', 'p5 審稿建議 7：同一個獎中粵兩版統一'),
 # ---------- part 6 ----------
 (P.format(6), 'ui.d4fb9cbb51', '전설 열기', '전설 화제성', D36 + '：傳說熱度＝전설 화제성（第三批審定、p4 同句）'),
 (P.format(6), 'ui.27ebe56f45', '출발, 이승으로', '출발! 이승 나들이', 'D34 回陽間＝이승 나들이；同 p5 sc-go 按鈕逐字一致'),
 (P.format(6), 'ui.8caef00dbe', '귀신을 한 마리 더 붙여 보세요.', '귀신을 한 마리 더 보내 지원해 보세요.', D36 + '：加持＝지원'),
 (P.format(6), 'ui.e865dd8beb', '야영지: ', '캠프: ', '營地＝캠프（全庫 10:4，p2 任務文全部캠프；mv_bridge.gd:236 前綴／main.gd:808 trim_prefix 要同任務文對得上）'),
 (P.format(6), 'ui.0cd01cb878', '야영지 또는 생산대', '캠프 또는 작업대', '同上；生產台＝작업대（全庫 6:1），同 p2 ui.d52c31852d「(캠프 또는 작업대)」逐字一致，replace 先會中'),
 (P.format(6), 'ui.f516dd5662', '‘야영지’', '‘캠프’', '營地＝캠프'),
 (P.format(6), 'ui.14cf3d393f', '‘야영지’', '‘캠프’', '營地＝캠프'),
 (P.format(6), 'ui.e1703e4279', '(편제와', '(정원과', '編制（名額）＝정원（p2／p4 共 9 處，p4 同句；glossary K-5）'),
 (P.format(6), 'ui.d26d8ccd85', '편제 %s (민가 레벨이 높을수록 편제 증가)', '정원 %s (민가 레벨이 높을수록 정원 증가)', '同上（p4 同句碎片＝정원）'),
 (P.format(6), 'ui.e6b331c409', '편제에', '정원에', '同上（p4 同句）'),
 (P.format(6), 'ui.dd183e98d5', '나 돈 없어요!!', '저 돈 없어요!!', 'p6 審稿建議 6：나＋요 語體混'),
 (P.format(6), 'ui.527ac35da4', '마을로 돌아가기', '마을로', 'p6 審稿建議 5：按鈕 ≤6 字，同 #1345「返村」＝마을로'),
 # ---------- 第二輪：腳本掃描（notes 新定譯名跨 part 衝突）----------
 (P.format(1), 'ui.e2c10605b1', '음기 씌임', '귀신 들림', '卡到陰（站崗陷阱類別，street ICO／浮字共用 key）＝귀신 들림：跟 batch1 物品名 ×2、p4 站崗守則'),
 (P.format(6), 'ui.e52374f05a', '귀신 씌움', '귀신 들림', '同上'),
 (P.format(6), 'ui.c605b06be6', '귀신 씌움만', '귀신 들림만', '同上'),
 (P.format(1), 'ui.e6a4bd6fc0', '겁주기', '깜짝 놀래기', '驚嚇（站崗陷阱類別，street ROLE.scare.ico 共用 key）＝깜짝 놀래기：跟 batch1「驚嚇・突然出現」、p4 站崗守則；此 key 亦係 sc_select 數值標籤，交程序拆 key'),
 (P.format(6), 'ui.af95a99302', '공포／분위기／투척만', '깜짝 놀래기／분위기／투척만', '同上（牆崗三類）'),
 (P.format(6), 'ui.db1157d07d', '공포 장치가', '깜짝 놀래기 장치가', '同上'),
 (P.format(1), 'ui.37489397bc', '긴급 사태', '긴급', '告急＝긴급（p2 介面標籤／橫額 ×3）'),
 (P.format(4), 'ui.38ec0847d3', '저승 테크(오늘)', '저승테크(오늘)', '地府科技＝저승테크（p3 夜市新聞 ×10）'),
 (P.format(2), 'ui.c9702bc9a1', '필드 보스', '야외 보스', '野外（區／王）＝야외：跟 batch1 區名「야외 지역　…」＋p1（bk_data trim_prefix「野外區」要逐字一致）'),
 (P.format(2), 'ui.16b90c94eb', '필드 구역의', '야외 지역의', '同上'),
 (P.format(2), 'ui.ff9184398d', '필드 구역의', '야외 지역의', '同上'),
 (P.format(2), 'ui.2bd7a12575', '필드 미개방', '야외 미개방', '同上'),
 (P.format(2), 'ui.a08a30cff3', '필드 미개방', '야외 미개방', '同上'),
 (P.format(6), 'ui.790b17038c', '들귀신', '떠돌이 귀신', '野鬼＝떠돌이 귀신：p2／p3／p4 一致（p4 同一段「野鬼出沒」章節＝떠돌이 귀신）'),
 (P.format(6), 'ui.db4cba6a10', '들귀신이', '떠돌이 귀신이', '同上'),
 (P.format(6), 'ui.7d9b16e024', '들귀신', '떠돌이 귀신', '同上'),
 (P.format(6), 'ui.3aa99d9155', '들귀신은', '떠돌이 귀신은', '同上'),
 (P.format(6), 'ui.b7a9483cb9', '들귀신이', '떠돌이 귀신이', '同上'),
 # ---------- 跨批：D34／D36 舊譯 ----------
 (B1, '陽間站崗', '이승 보초', '이승 구역・보초', 'DECISIONS 34：陽間站崗＝이승 구역・보초（batch1 一齊改）'),
 (B5.format(1), 'data.5763f64845', '전설', '극품', 'DECISIONS 34：裝備絕品＝극품（GRADE_N[4]，避開名鬼等級전설）'),
 (B5.format(2), 'data.b309233a73', '대형 꾸러미', '대형 택배', 'p1 審稿建議 4：節日大包裹 UI＝대형 택배（glossary：包裹 UI＝택배）'),
 (B5.format(2), 'data.cdd6977ef6', '대형 꾸러미', '대형 택배', '同上'),
 (B3.format(2), 'story.a4ebf1eb5a', '새 영역을', '새 구역을', D36 + '：地盤＝구역（補充：영역 全部清走）'),
 (B3.format(2), 'story.fdebc10eb5', '영역은 못 줘', '구역은 못 줘', '同上'),
 (B4.format(6), 'chatter.dcf04ce0b6', '3일 안에 이승으로 돌아가 하룻밤(별 1개 이상)을 완수하면', '3일 안에 이승 나들이를 한 번(별 1개 이상) 끝내면', 'D34 回陽間＝이승 나들이；【淡化危機】系統提示同 b6 p4／p6 介面版對齊'),
 (B3.format(4), 'fem.73ca3c65cd', '3일 안에 이승으로 돌아가 하룻밤(별 1개 이상)을 완수하면', '3일 안에 이승 나들이를 한 번(별 1개 이상) 끝내면', '同上（女主版）'),
 (B2, 'quest.9a394569a7', '이승에서 야간 근무 3번 완료', '이승 나들이 야간 근무 3번 완료', 'D34 回陽間（玩法名）＝이승 나들이：任務步驟'),
 (B2, 'quest.5ef7215ac7', '이승에서 총 6명', '이승 나들이에서 총 6명', '同上'),
]

# json → (in 檔, 工作檔清單, 行分隔／格式)
IN = {}
for n in range(1, 7): IN[P.format(n)] = I + f'batch6/in_{n}.json'
IN.update({B2: I + 'batch2/in_quest.json', B3.format(2): I + 'batch3/in_2.json', B3.format(4): I + 'batch3/in_4.json',
           B4.format(6): I + 'batch4/in_6.json', B5.format(1): I + 'batch5/in_1.json', B5.format(2): I + 'batch5/in_2.json'})
WORK = {
 P.format(1): ('tsv', 'batch6/work_p1/tr_*.tsv', '\t'),
 P.format(2): ('tsv', 'batch6/work_p2/tr_*.tsv', '\t'),
 P.format(3): ('tsv', 'batch6/work_p3/tr_*.tsv', '\t'),
 P.format(4): ('py', 'batch6/work_p4/tr_*.py', None),
 P.format(5): ('py', 'batch6/work_p5/t[0-9].py', None),
 P.format(6): ('tsv', 'batch6/work_p6/t_*.tsv', '\t'),
 B1: ('text', 'batch1/work/item_*.tsv', '\t'),
 B2: ('tsv', 'batch2/work/tr_*.tsv', '\t'),
 B3.format(2): ('tsv', 'batch3/work_p2/tr_*.txt', '|'),
 B3.format(4): ('tsv', 'batch3/work_p4/tr_*.tsv', '\t'),
 B4.format(6): ('tsv', 'batch4/work_p6/tr_*.tsv', '\t'),
 B5.format(1): ('tsv', 'batch5/work_p1/tr_*.tsv', '\t'),
 B5.format(2): ('tsv', 'batch5/work_p2/t_*.tsv', '\t'),
}
EXTRA_LOOKUP = [('batch3/work/lookup.tsv', '陽間站崗\t이승 보초', '陽間站崗\t이승 구역・보초')]

def bk_json(f):
    p = R + f
    return p[:-5] + ('_before_consolidate.json' if f.startswith('batch6/') else '_before_consolidate_b6.json')

def py_lit(s):
    return s.replace('\\', '\\\\').replace('"', '\\"')

# ---------- 1. 改 json ----------
data = {}; log = []; skipped = []
for f, k, o, n, why in E:
    if f not in data: data[f] = json.load(open(R + f, encoding='utf-8'))
    cur = data[f][k]
    if o is None:
        if cur == n: skipped.append((f, k)); continue
        new = n
    else:
        if o not in cur and n in cur: skipped.append((f, k, o)); continue
        assert cur.count(o) == 1, (f, k, o, cur)
        new = cur.replace(o, n)
    assert new != cur
    data[f][k] = new
    log.append((f, k, cur, new, o, n, why))

for l in log: print(l[0], l[1], '\n  -', l[2], '\n  +', l[3])
print(f'改動 {len(log)} 處（{len(set((l[0], l[1]) for l in log))} 條字串）；已改過跳過 {len(skipped)}')
if DRY: sys.exit()

for f in sorted({l[0] for l in log}):
    b = bk_json(f)
    if not os.path.exists(b): shutil.copy2(R + f, b)
    json.dump(data[f], open(R + f, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)

# ---------- 2. 同步工作檔 ----------
idx_cache = {}
def idx_of(f, k):
    if f not in idx_cache:
        idx_cache[f] = {e['key']: i for i, e in enumerate(json.load(open(IN[f], encoding='utf-8')))}
    return idx_cache[f][k]

touched = set(); miss = []
def save(fp, txt):
    b = fp + '_before_consolidate_b6'
    if not os.path.exists(b): shutil.copy2(fp, b)
    open(fp, 'w', encoding='utf-8').write(txt); touched.add(fp)

for f, k, cur, new, o, n, why in log:
    kind, pat, sep = WORK[f]
    files = [x for x in sorted(glob.glob(R + pat)) if '_before' not in x]
    sub_o = o if o is not None else cur
    sub_n = n if o is not None else new
    done = 0
    for fp in files:
        txt = open(fp, encoding='utf-8').read()
        if kind == 'text':      # batch1：行＝序號\t譯文，按譯文全文對
            lines = txt.split('\n'); ch = False
            for i, ln in enumerate(lines):
                if sep in ln:
                    a, b = ln.split(sep, 1)
                    if b == cur: lines[i] = a + sep + new; done += 1; ch = True
            if ch: save(fp, '\n'.join(lines))
        elif kind == 'tsv':
            idx = idx_of(f, k)
            lines = txt.split('\n'); ch = False
            for i, ln in enumerate(lines):
                if ln.startswith(f'{idx}{sep}'):
                    a, b = ln.split(sep, 1)
                    assert b.count(sub_o) == 1, (fp, idx, sub_o, b)
                    lines[i] = a + sep + b.replace(sub_o, sub_n); ch = True; done += 1
            if ch: save(fp, '\n'.join(lines))
        else:                   # py：T／R dict，塊由「^序號: 」起到下一個序號
            idx = idx_of(f, k)
            m = re.search(rf'^{idx}: ', txt, re.M)
            if not m: continue
            m2 = re.compile(r'^\d+: |^\}', re.M).search(txt, m.end())
            blk = txt[m.start(): m2.start() if m2 else len(txt)]
            for so, sn in ((sub_o, sub_n), (py_lit(sub_o), py_lit(sub_n))):
                if blk.count(so) == 1:
                    txt = txt[:m.start()] + blk.replace(so, sn) + txt[m.start() + len(blk):]
                    save(fp, txt); done += 1; break
            else:
                raise SystemExit(f'py 塊對唔到：{fp} #{idx} {sub_o!r}')
    if done != 1: miss.append((f, k, done))

for rel, a, b in EXTRA_LOOKUP:
    fp = R + rel; t = open(fp, encoding='utf-8').read()
    if a in t: save(fp, t.replace(a, b))

# 全部改動紀錄（備份 vs 現行，包括之前輪次已改嘅）
rec = []; seen = set()
for f, k, o, n, why in E:
    if (f, k) in seen: continue
    seen.add((f, k))
    rec.append(dict(file=f, key=k, old=json.load(open(bk_json(f), encoding='utf-8'))[k],
                    new=json.load(open(R + f, encoding='utf-8'))[k], why=why))
json.dump(rec, open(R + 'batch6/work_cons/changes.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('changes.json：', len(rec), '條')
print('工作檔改咗：', len(touched), '個檔'); [print('  ', x[len(R):]) for x in sorted(touched)]
print('工作檔對唔到／多於一處：', miss or '無')
