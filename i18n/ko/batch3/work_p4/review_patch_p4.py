#!/usr/bin/env python3
"""韓文第三批 part4 獨立審稿：把必改寫入 tr_*.tsv（之後跑 build_check_p4.py 重組 story_p4.json）。
原 TSV 備份喺 work_p4/before_review/。冪等：重跑只會得到同一結果。"""
import glob, re
W = '/home/claude/ghost-battles/i18n/ko/batch3/work_p4/'

# 1) 整句替換 {idx: 新譯}
FULL = {
    2: "소머리에 거미 다리 한 무더기. 걸음은 빠른데 바지 사기가 힘들다.",
    19: "말레이어 bonceng(본쳉)은 오토바이 뒷자리에 얻어 타는 것을 말한다. 2011년 말레이시아 코미디 공포 영화 《Hantu Bonceng》 덕분에 '밤에 오토바이 뒷자리에 한 명이 더 탄다'는 이야기가 널리 알려졌다.",
    528: "전에 온다고 했던 남자, 난 그 사람을 밤새 기다렸어.",
    799: "아가씨, 이 차량에 관해 몇 가지 후속 조치를 말씀드리겠습니다.",
    800: "아가씨, 이 차량에 관해 몇 가지 후속 조치를 말씀드리겠습니다.",
    873: "이 도끼, 고객님 옛날 교수님이 채점하던 빨간 펜보다 더 날카롭네요~",
    1005: "아가씨, 이사 관련해서 세 가지 후속 조치를 말씀드리겠습니다. 첫째, 길 건널 땐 세 번 확인할 것. 둘째, 천천히 운전할 것.",
    1006: "아가씨, 이사 관련해서 세 가지 후속 조치를 말씀드리겠습니다. 첫째, 길 건널 땐 세 번 확인할 것. 둘째, 천천히 운전할 것.",
    1016: "진대복 님, 또 이사 가신다면서요?",
    1017: "진대복 님, 또 이사 가신다면서요?",
}
# 2) 局部替換 {idx: [(舊, 新), ...]}（舊字串必須存在，否則報錯）
PART = {
    222: [("저승 뉴스입니다. 저승은행은", "저승 뉴스, 좋은 저녁입니다. 저승은행은")],
    3: [("토리야마 세키엔", "도리야마 세키엔")],
    138: [("토리야마 세키엔", "도리야마 세키엔")],
    23: [("초록색 전통 치마저고리를", "초록색 전통 의상을")],
    27: [(" 본작에서는 절단면을 연기로 처리했다.", "")],
    770: [("KPI 혁신 고문와", "KPI 혁신 고문과")],
    894: [("send 하기", "보내기")],
    173: [("settle 하시고요", "정산하시고요")],
    175: [("settle 하시고요", "정산하시고요")],
    179: [("renew 하시면", "재등록하시면")],
    826: [("renew 하시면", "재등록하시면")],
    203: [("더 많이 send 하도록", "더 많이 보내도록")],
    302: [("그만 send 해 주세요", "그만 보내 주세요")],
    304: [("세 번 send 하셨어요", "세 번 보내셨어요")],
    336: [("reschedule이 되거든요", "리스케줄이 되거든요")],
    340: [("당신 inbox로 send 했는데요", "당신 받은편지함으로 보냈는데요")],
    349: [("Wi-Fi router 하나요", "와이파이 공유기 하나요")],
    351: [("router만", "공유기만")],
    366: [("우천 surge까지", "우천 할증까지")],
    445: [("synergy라고", "시너지라고")],
    453: [("work-life balance", "워라밸")],
    491: [("hot desking을 시행합니다", "자율 좌석제를 시행합니다")],
    498: [("standing desk죠", "스탠딩 데스크죠")],
    602: [("downline이", "다운라인이")],
    1026: [("downline이", "다운라인이")],
    1027: [("downline이", "다운라인이")],
    667: [("smart home을", "스마트홈을")],
    673: [("smart home이", "스마트홈이")],
    670: [("upskill 하라고", "업스킬 하라고"), ("prompt 쓰는 법", "프롬프트 쓰는 법"), ("첫 prompt로", "첫 프롬프트로")],
    848: [("save 안 했어요", "저장 안 했어요")],
    849: [("save 안 했어요", "저장 안 했어요")],
    864: [("pivot table을", "피벗 테이블을")],
    865: [("pivot table을", "피벗 테이블을")],
    935: [("남의 project 도와", "남의 과제 도와")],
    936: [("남의 project 도와", "남의 과제 도와")],
    992: [("남의 project 도와", "남의 과제 도와")],
    977: [("9시 present,", "9시 발표,")],
    978: [("present 때", "발표 때")],
}

def curly(t):
    """ASCII ' " → ‘ ’ “ ”（style.md §1；part 1–3、batch2 一致）。每句內按次序成對。"""
    for a, o, c in (("'", "‘", "’"), ('"', "“", "”")):
        n = 0
        def rep(m):
            nonlocal n
            n += 1
            return o if n % 2 else c
        t = re.sub(re.escape(a), rep, t)
    return t

done_full, done_part = set(), set()
for f in sorted(glob.glob(W + 'tr_*.tsv')):
    lines = open(f, encoding='utf-8').read().split('\n')
    new = []
    for ln in lines:
        if not ln.strip():
            new.append(ln); continue
        i, t = ln.split('\t', 1)
        i = int(i)
        if i in FULL:
            t = FULL[i]; done_full.add(i)
        if i in PART:
            for old, nw in PART[i]:
                if old in t:
                    t = t.replace(old, nw)
                elif nw and nw in t:
                    pass  # 已改過（冪等）
                elif not nw and old.strip() not in t:
                    pass  # 已刪（冪等）
                else:
                    raise SystemExit(f'idx {i} 搵唔到「{old}」')
            done_part.add(i)
        if "'" in t or '"' in t:
            assert t.count("'") % 2 == 0 and t.count('"') % 2 == 0, (i, t)
            t = curly(t)
        new.append(f'{i}\t{t}')
    open(f, 'w', encoding='utf-8').write('\n'.join(new))
miss = (set(FULL) - done_full) | (set(PART) - done_part)
print('整句', len(done_full), '局部', len(done_part), '未命中', sorted(miss))
