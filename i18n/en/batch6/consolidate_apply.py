# 英文第六批（介面）跨 part 統一套用腳本（統籌 2026-12-02）
# 用法：python3 consolidate_apply.py
#  - 每次由備份（*_before_consolidate.json／*_before_b6consolidate.json／工作檔 _before_consolidate/）重做，可重跑。
#  - 改 json；第六批同步改譯者工作檔（work_p*/），之後用「虛擬 build」（唔寫檔）核對工作檔＝json。
#  - 唔會跑譯者 build.py。
import json, shutil, os, glob, re, runpy, collections, importlib.util, sys

R = '/home/claude/ghost-battles/i18n/'
E6 = R + 'en/batch6/'
F = {f'p{i}': E6 + f'ui_p{i}.json' for i in range(1, 7)}
F.update({
    'b1item': R + 'en/batch1/names_item.json',
    'b2': R + 'en/batch2/quest.json',
    'b3p2': R + 'en/batch3/story_p2.json',
    'b3p3': R + 'en/batch3/story_p3.json',
    'b3pb': R + 'en/batch3/story_pb.json',
    'b4p6': R + 'en/batch4/chatter_p6.json',
    'b5p1': R + 'en/batch5/data_p1.json',
    'b5p2': R + 'en/batch5/data_p2.json',
})

def bk(p):
    f = F[p]
    return f.replace('.json', '_before_consolidate.json') if re.fullmatch(r'p\d', p) else f.replace('.json', '_before_b6consolidate.json')

E = [
# ---------- D34：陽間站崗／樓裡有鬼／回陽間 ----------
('b1item', '陽間站崗', 'Living-World Patrol', 'Living-World Sentry', 'D34 陽間站崗＝Living-World Sentry（batch1 一齊改）'),
('p6', 'ui.27ebe56f45', 'Go: Back to the Living World', 'Head Back to the Living World', 'D34；同 p5 同一按鈕「出發，回陽間」統一（p5 審稿版）'),
# ---------- D34：鬼力＝Ghost Power（第四批鬥嘴句大寫） ----------
] + [('b4p6', k, o, n, 'D34 鬼力＝Ghost Power（系統詞大寫）') for k, o, n in [
    ('chatter.e5761f3f65', 'ghost power', 'Ghost Power'),
    ('chatter.38e4946d1f', 'ghost power', 'Ghost Power'),
    ('chatter.12b5884be7', 'ghost power', 'Ghost Power'),
    ('chatter.949c94aada', 'ghost power', 'Ghost Power'),
    ('chatter.ccc27fc249', 'ghost power', 'Ghost Power'),
    ('chatter.ece5c73963', 'ghost power', 'Ghost Power'),
    ('chatter.e6b9e3c812', 'Ghost power that thin', 'Ghost Power that thin'),
    ('chatter.f0bd29cba3', 'ghost power', 'Ghost Power'),
    ('chatter.684f77740e', 'ghost power', 'Ghost Power'),
    ('chatter.f3367484be', 'ghost power', 'Ghost Power'),
    ('chatter.bf7f592f93', 'ghost power', 'Ghost Power'),
    ('chatter.1c385f4924', 'ghost power', 'Ghost Power'),
    ('chatter.8d1030ade0', 'ghost power', 'Ghost Power'),
    ('chatter.2a2f90aaa4', 'ghost power', 'Ghost Power'),
    ('chatter.a4339cc564', 'ghost power', 'Ghost Power'),
    ('chatter.72c243f431', 'ghost power', 'Ghost Power'),
]] + [
# ---------- D34：迷魂＝Confused／confusion（舊批 charm 改） ----------
('b5p1', 'data.51c28cd5b1', 'Fear Aura and charm', 'Fear Aura and confusion', 'D34 迷魂＝Confused（迷惑先係 Charmed）'),
('b5p2', 'data.f549045b28', "can't be scared or charmed", "can't be scared or confused", 'D34 迷魂＝Confused'),
('b5p2', 'data.d911c9e845', "can't be scared or charmed", "can't be scared or confused", 'D34 迷魂＝Confused'),
('b3p3', 'story.d69bbb808f', 'immune to charm', 'immune to confusion', 'D34 迷魂＝Confused'),
('b3p3', 'story.9e1742052a', 'immune to charm', 'immune to confusion', 'D34 迷魂＝Confused'),
('b3pb', 'story.704ca013b9', 'immune to charm', 'immune to confusion', 'D34 迷魂＝Confused'),
# ---------- D36：鬼潮＝ghost wave ----------
('p3', 'ui.f00f3ecb24', 'Face the Ghost Tide', 'Face the Ghost Wave', 'D36 鬼潮＝ghost wave（同 p1／p2）'),
# ---------- D36：名聲＝Fame ----------
('p1', 'ui.c43e00ca5f', 'Reputation: %s', 'Fame: %s', 'D36 名聲＝Fame（跟 batch1 Fame Level、p2）'),
('p1', 'ui.3a645070f2', 'Reputation up: %s', 'Fame up: %s', 'D36 名聲＝Fame'),
# ---------- D36：移動村＝Moving Village ----------
('p2', 'ui.f573773323', 'Mobile Village', 'Moving Village', 'D36 移動村＝Moving Village'),
('p2', 'ui.6f0f59b1c6', 'Mobile Village', 'Moving Village', 'D36 移動村＝Moving Village'),
('p2', 'ui.174b4a1239', 'Mobile Village', 'Moving Village', 'D36 移動村＝Moving Village'),
('p2', 'ui.a9dc4b2638', 'Mobile Village', 'Moving Village', 'D36 移動村＝Moving Village'),
('p2', 'ui.df613313ee', 'Mobile Village', 'Moving Village', 'D36 移動村＝Moving Village'),
('p2', 'ui.67d01015d2', 'Mobile Village', 'Moving Village', 'D36 移動村＝Moving Village'),
('p2', 'ui.c060dad701', 'Mobile Village', 'Moving Village', 'D36 移動村＝Moving Village'),
('p2', 'ui.92d3dd31b8', 'Working the Mobile Village', 'Moving Village Duty', 'D36＋p2 審稿建議 5（崗位名做標籤）'),
# ---------- D36：雜鬼＝stray ghost ----------
('p1', 'ui.c5f7536513', 'generic ghosts', 'stray ghosts', 'D36 雜鬼＝stray ghost'),
('p1', 'ui.65b111d361', 'generic ghosts', 'stray ghosts', 'D36 雜鬼＝stray ghost'),
('p1', 'ui.8c2ca73310', 'generic ghosts', 'stray ghosts', 'D36 雜鬼＝stray ghost'),
('p1', 'ui.ffa5c44cb8', 'generic ghosts', 'stray ghosts', 'D36 雜鬼＝stray ghost'),
('p1', 'ui.1427943507', 'generic ghost', 'stray ghost', 'D36 雜鬼＝stray ghost'),
('p3', 'ui.8eeb383ba0', 'summon common ghosts', 'summon stray ghosts', 'D36 雜鬼＝stray ghost'),
('p3', 'ui.46c656fb33', 'Common ghost slots', 'Stray ghost slots', 'D36 雜鬼＝stray ghost（同 p2／p4／p6 名額句）'),
('p3', 'ui.6d6a35b1e6', 'Commons', 'Stray Ghosts', 'D36 雜鬼＝stray ghost（祭壇分頁「招雜鬼」；Breakthrough 同長，放得落）'),
('p5', 'ui.b8a488b69f', '(some random ghost)', '(a stray ghost)', 'D36 雜鬼＝stray ghost'),
('p5', 'ui.362050ed9f', '(some random ghost)', '(a stray ghost)', 'D36 雜鬼＝stray ghost'),
# ---------- 孤魂＝lost soul（全庫多數；避開散魂 Stray Souls、雜鬼 stray ghost） ----------
('p1', 'ui.ffa5c44cb8', 'recruit stray souls', 'recruit lost souls', '孤魂＝lost soul（batch1／2／5、p2 全部；Stray Souls 係散魂）'),
('p1', 'ui.ccd6134f22', 'No stray souls', 'No lost souls', '孤魂＝lost soul'),
('p1', 'ui.fd69039e1a', 'Stray souls stole', 'Lost souls stole', '孤魂＝lost soul'),
('p1', 'ui.6820278dd0', 'stray souls steal', 'lost souls steal', '孤魂＝lost soul'),
('p1', 'ui.b36356b81f', 'Stray Soul', 'Lost Soul', '孤魂＝lost soul'),
('p1', 'ui.2349bd7fc0', 'A stray soul', 'A lost soul', '孤魂＝lost soul'),
('p1', 'ui.b6aeed43c9', 'Stray souls stole', 'Lost souls stole', '孤魂＝lost soul'),
('p1', 'ui.7c9aed25eb', 'block stray souls', 'block lost souls', '孤魂＝lost soul'),
# ---------- D36：帶隊主管＝Squad Leader ----------
('p6', 'ui.ad62dea06f', 'Lead Supervisor', 'Squad Leader', 'D36 帶隊主管＝Squad Leader（同 p4）'),
('p6', 'ui.f7fa873113', 'Lead Supervisors', 'Squad Leaders', 'D36 帶隊主管＝Squad Leader'),
('p6', 'ui.e6b331c409', "Pick lead supervisors (up to 3). Supervisors don't", "Pick Squad Leaders (up to 3). Leaders don't", 'D36 帶隊主管＝Squad Leader'),
('b2', 'quest.6a6ad8416e', 'Team Lead', 'Squad Leader', 'D36 帶隊主管＝Squad Leader（Team Lead 係職級，避撞）'),
# ---------- D36：招降／收服＝Recruit ----------
('p1', 'ui.1a3ee53e19', 'Demon King Tamed', 'Demon King Recruited', 'D36 收服＝Recruit'),
('p2', 'ui.bc0234f007', 'Recruit a regular ghost at the Tavern, or subdue a Famous Ghost', 'Hire a regular ghost at the Tavern, or recruit a Famous Ghost', 'D36 招降＝Recruit（酒館「招」改 Hire 避重字）'),
('p4', 'ui.7e55ed07c9', '%d/%d tamed. Untamed ghosts', '%d/%d recruited. Unrecruited ghosts', 'D36 收服＝Recruit'),
('p4', 'ui.8129ebcdbe', 'Tamed', 'Recruited', 'D36 收服＝Recruit'),
('p4', 'ui.f4a8fbcf9f', 'Beat one to tame it.', 'Beat one to recruit it.', 'D36 收服＝Recruit'),
('p4', 'ui.eb046e3e75', 'Beat Them to Tame Them', 'Beat Them to Recruit Them', 'D36 收服＝Recruit'),
('p4', 'ui.eb046e3e75', 'Tamed ghosts can be fought again', 'Recruited ghosts can be fought again', 'D36 收服＝Recruit'),
('p6', 'ui.db4cba6a10', 'Beat them to win them over.', 'Beat them to recruit them.', 'D36 收服＝Recruit'),
('p6', 'ui.b7a9483cb9', 'Beat them to win them over.', 'Beat them to recruit them.', 'D36 收服＝Recruit'),
('p6', 'ui.7d9b16e024', 'Wild Ghosts About · Win to Recruit', 'Wild Ghosts Sighted · Beat Them to Recruit Them', '同 p4 同句（野鬼出沒＝Wild Ghosts Sighted）'),
# ---------- D36：陰陽交界（全庫只第六批有；多數＝Between Worlds，亦避開陰陽通關署 Underworld Border Control） ----------
('p4', 'ui.0288337cd8', '"the Yin-Yang Border."', '"Between Worlds."', 'D36 陰陽交界統一 Between Worlds（全庫 4:2）'),
('p4', 'ui.098626ba6a', 'Rescue Souls at the Yin-Yang Border', 'Rescue Souls Between Worlds', 'D36 陰陽交界＝Between Worlds'),
# ---------- D36：壽包＝Longevity Buns ----------
('p4', 'ui.96905e4cae', '<b>Buns</b>', '<b>Longevity Buns</b>', 'D36 壽包＝Longevity Buns'),
('p4', 'ui.a4fd143445', 'give them buns', 'give them longevity buns', 'D36 壽包'),
('p4', 'ui.9edf3ecef7', 'give them buns', 'give them longevity buns', 'D36 壽包'),
# ---------- D36：三分／七分／十分＝N out of 10 ----------
('p5', 'ui.0ab286a0dc', 'Seven', '7 out of 10', 'D36 七分＝7 out of 10（跟 p4 三分）'),
('p5', 'ui.f9ebb5500f', 'Seven. Standard.', '7 out of 10. Standard.', 'D36'),
('p5', 'ui.9dcb6ec62c', 'Ten', '10 out of 10', 'D36 十分＝10 out of 10'),
('p5', 'ui.3517d99add', 'Ten? Very suspicious.', '10 out of 10? Very suspicious.', 'D36'),
# ---------- D36：「胖」＝龐總（p1 審稿已改）；Mae Nak 摘芒果→青檸 ----------
('p1', 'ui.016c36c105', 'Reach for a Mango', 'Reach for a Lime', 'D36／D5／D18 Mae Nak 待機用青檸（中文底本交中文組改）'),
# ---------- 全部資源（頂欄按鈕 main.gd:500「全部\\n資源」＝All\\nItems；標題、教學引用跟按鈕） ----------
('p1', 'ui.5cd0f50fef', 'All', 'All Items', '全部資源：頁標題同頂欄按鈕（All⏎Items）一致'),
('p1', 'ui.f44b215ecc', '(All)', '(All Items)', '同上'),
('p2', 'ui.c73530c563', 'tap "All" in the top bar', 'tap "All Items" in the top bar', '教學引用按鈕名要同按鈕一致'),
('b3p2', 'story.ae73e3b53d', 'Tap "All" in the top bar', 'Tap "All Items" in the top bar', '同上（第三批同句）'),
# ---------- 畫大餅：跟第二批任務名 Pie in the Sky ----------
('p2', 'ui.dc04d7bab5', 'Big Promises', 'Pie in the Sky', '第二批任務「Use Pie in the Sky 2 times」引用呢個技能掣，要同名（畫大餅＝pie in the sky 英文原生成語）'),
# ---------- 魔王＝Demon King ----------
('p3', 'ui.6dbd63736e', 'wild bosses, overlords and', 'wild bosses, Demon Kings and', '魔王＝Demon King（p1／p2／b5p1）'),
# ---------- 冤家＝Frenemies、打造＝Craft、存在感不足＝Low Presence、驚嚇值（KPI）＝Scare Score ----------
('p6', 'ui.811c5822f7', 'Feud: %s (%s)', 'Frenemies: %s (%s)', '冤家＝Frenemies（同 p3 同句、結局名）'),
('p6', 'ui.65ad8f32ce', 'Recruitment Scenes · Feuds', 'Recruitment Stories · Frenemies', '同 p3 同句'),
('p6', 'ui.935f99034b', 'Forge', 'Craft', '打造＝Craft（同 p4 裝備房同句）'),
('p6', 'ui.7463b7b898', 'Forge one below.', 'Craft some below.', '同 p4 同句'),
('p6', 'ui.934186a245', 'Forged with', 'Crafted with', '同 p4 同句'),
('p6', 'ui.49af5bcacf', 'Forged', 'Crafted', '打造＝Craft'),
('p4', 'ui.40dc7644f3', 'Low Presence', 'Presence Shortfall', '存在感不足＝Presence Shortfall（跟 glossary I3「存在感不足警告 Presence Shortfall Warning」、p6 同句）'),
('p4', 'ui.1c792dcd56', 'scoring any Fright earns 5', 'any Scare Score earns 5', 'KPI 句「驚嚇值」指夜班結算 Scare Score（p5 scare.gd:2061）'),
('p6', 'ui.d4fb9cbb51', '5 pts for any Scare value', '5 pts for any Scare Score', '同上'),
# ---------- 設備（街道／站崗嚇人裝置）＝prop ----------
('p4', 'ui.a3e105c7ab', 'they can boost devices too', 'they can boost props too', '設備＝prop（p6 塔防全部 prop）'),
('p4', 'ui.c05ca3f8ee', 'can boost devices', 'can boost props', '設備＝prop'),
('p4', 'ui.fba33ec20d', 'shut down your devices', 'shut down your props', '設備＝prop'),
('p5', 'ui.a63eafcac5', 'a different type of gear!', 'a different type of prop!', '設備＝prop（gear 係裝備）'),
# ---------- 審稿建議採納 ----------
('p1', 'ui.f25d2eb110', "the haunted house's level", "the Haunted House's level", 'p1 建議 1（建築名 Haunted House，同句同 batch1／2）'),
('p1', 'ui.dadc6ac4db', 'Loves pulling faces itself', 'They love pulling faces themselves', 'p1 建議 2'),
('p1', 'ui.7dd060f33c', 'Fork Back-Scratch', 'Trident Back-Scratch', 'p1 建議 3（描述講明係鋼叉）'),
('p2', 'ui.791fb5cc05', 'on duty personally.', 'on duty in person.', 'p2 建議 3'),
('p2', 'ui.5698fa8a04', 'Leader %s Souls +%d (%s)%s', 'Leader %s: Souls +%d (%s)%s', 'p2 建議 4（避免 Leader X 似名）'),
('p3', 'ui.6ac02348c9', '%s souls +%d', '%s Souls +%d', 'p2 建議 7：魂魄作貨幣名大寫 Souls'),
('p3', 'ui.7ed9efbb27', 'Repel Evil Ghosts', 'Intercept Evil Ghosts', 'p3 建議 1（同行動標籤「迎擊」Intercept）'),
('p3', 'ui.1f14370221', 'United against a common foe:', 'United Front:', 'p3 建議 2（同仇敵愾＝United Front）'),
('p3', 'ui.108bdd23c8', 'United front', 'United Front', 'p3 建議 2'),
('p3', 'ui.c7dd505030', 'on campaigns', 'in battle', 'p3 建議 3'),
('p3', 'ui.cca5164e14', 'Thinks a Ji is coming for it', 'Thinks the ghost of a ghost is coming for it', 'p3 建議 4（聻＝The Ghost of a Dead Ghost，G3）'),
('p4', 'ui.c97f384c54', 'Bets are placed, hands off~', 'No more bets~', 'p4 建議 1'),
('p4', 'ui.df6731e1f2', 'on Patrol', 'on Night Watch', 'p4 建議 2（避同夜班巡陰 Night Patrol 混）'),
('p4', 'ui.8e0426476f', 'on Patrol', 'on Night Watch', 'p4 建議 2'),
('p4', 'ui.6c06f88d6f', 'In human words, please.', 'Say it like a human, please.', 'p4 建議 4'),
('p5', 'ui.2d13fcb623', '(Only one laughing)', '(The only one laughing)', 'p5 建議 7'),
('p5', 'ui.0acb27bea2', 'Yin and yang are separate. Begone!', "The living and the dead don't mix. Begone!", 'p5 建議 8'),
('p5', 'ui.b2530887fb', 'Foul creature, go back quietly!', 'Back where you belong, foul creature!', 'p5 建議 8'),
('p5', 'ui.b1cde161b8', 'Foul creature, go back quietly!', 'Back where you belong, foul creature!', 'p5 建議 8（普通話版同步）'),
('p5', 'ui.2d2f2f18c9', 'Places I pass by usually get a few layoffs on the way.', "I usually lay off a few people while I'm at it.", 'p5 建議 9'),
('p6', 'ui.7a0739c8ab', 'Compass guard nerve -1', 'Compass Guard: nerve -1', 'p6 建議 1（窄位保留短版，大寫）'),
('p6', 'ui.99412dc6e5', 'the Group Chairman', 'the Chairman', 'p6 建議 9（H1 主席＝the Chairman）'),
('p6', 'ui.32a03020da', 'the Group Chairman', 'the Chairman', 'p6 建議 9'),
]

# ---------------- 工作檔（第六批） ----------------
WORK = {
    'p1': (E6 + 'work_p1/', ['chunks/c*.py'], 'py'),
    'p2': (E6 + 'work_p2/', ['chunks/*.tsv'], 'tsv'),
    'p3': (E6 + 'work_p3/', ['chunks/c*.py'], 'py'),
    'p4': (E6 + 'work_p4/', ['chunks/*.txt'], 'txt'),
    'p5': (E6 + 'work_p5/', ['tr_[a-e].py'], 'py'),
    'p6': (E6 + 'work_p6/', ['tr/c*.py'], 'py'),
}
def work_files(p):
    base, pats, _ = WORK[p]
    out = []
    for pt in pats: out += sorted(glob.glob(base + pt))
    return out
def work_backup(p):
    base = WORK[p][0]; dst = base + '_before_consolidate/'
    if not os.path.exists(dst):
        for f in work_files(p):
            rel = os.path.relpath(f, base)
            os.makedirs(os.path.dirname(dst + rel), exist_ok=True)
            shutil.copy(f, dst + rel)
    # 由備份還原（可重跑）
    for f in glob.glob(dst + '**/*', recursive=True):
        if os.path.isfile(f):
            shutil.copy(f, base + os.path.relpath(f, dst))

def esc_pairs(o, n, fmt):
    fs = [lambda s: s]
    if fmt == 'py':
        fs += [lambda s: json.dumps(s, ensure_ascii=False)[1:-1], lambda s: s.replace("'", "\\'"), lambda s: s.replace('"', '\\"')]
    if fmt == 'tsv':
        fs += [lambda s: s.replace('\n', '\\n')]
    if fmt == 'txt':
        fs += [lambda s: s.replace(' ', '␠')]
    out = []
    for f in fs:
        x = (f(o), f(n))
        if x not in out: out.append(x)
    return out

def region(text, fmt, idx):
    """回傳 (start,end) 為該 idx 條目喺檔內嘅範圍；搵唔到回 None"""
    if fmt == 'py':
        m = re.search(r'^\s*%d\s*:' % idx, text, flags=re.M)
        if not m: return None
        n = re.search(r'^\s*\d+\s*:|^\}', text[m.end():], flags=re.M)
        return (m.start(), m.end() + (n.start() if n else len(text) - m.end()))
    if fmt == 'tsv':
        m = re.search(r'^%d\t[^\n]*' % idx, text, flags=re.M)
        return (m.start(), m.end()) if m else None
    if fmt == 'txt':
        m = re.search(r'^@@%d( R)?[ \t]*\n' % idx, text, flags=re.M)
        if not m: return None
        n = re.search(r'^@@\d+', text[m.end():], flags=re.M)
        return (m.start(), m.end() + (n.start() if n else len(text) - m.end()))

def virtual_build(p):
    src = json.load(open(R + f'batch6/in_{p[1]}.json'))
    fmt = WORK[p][2]; T = {}
    if fmt == 'py':
        for f in work_files(p):
            T.update(runpy.run_path(f)['T'])
        return {e['key']: T[i] for i, e in enumerate(src) if i in T}
    if fmt == 'tsv':
        for f in work_files(p):
            for ln in open(f, encoding='utf-8').read().split('\n'):
                if not ln: continue
                i, t = ln.split('\t', 1); T[int(i)] = t.replace('\\n', '\n')
        return {e['key']: T[i] for i, e in enumerate(src) if i in T}
    if fmt == 'txt':
        out = {}
        for f in work_files(p):
            txt = open(f, encoding='utf-8').read()
            parts = re.split(r'^@@(\d+)( R)?[ \t]*\n', txt, flags=re.M)
            for i in range(1, len(parts), 3):
                idx = int(parts[i]); rep = parts[i + 1]; body = parts[i + 2]
                if body.endswith('\n'): body = body[:-1]
                z = src[idx]['zh']
                if rep:
                    t = z
                    for line in body.split('\n'):
                        if not line.strip(): continue
                        a, b = line.split('=>', 1)
                        t = t.replace(a.replace('\\n', '\n'), b.replace('\\n', '\n'))
                    out[src[idx]['key']] = t.replace('␠', ' ')
                else:
                    out[src[idx]['key']] = body.replace('\\u3000', '　').replace('␠', ' ')
        return out

def main():
    # json：由備份重做
    for p in F:
        if not os.path.exists(bk(p)): shutil.copy(F[p], bk(p))
    data = {p: json.load(open(bk(p))) for p in F}
    log = []
    for p, key, old, new, why in E:
        v = data[p][key]
        assert v.count(old) == 1, (p, key, old, v)
        data[p][key] = v.replace(old, new)
        log.append((p, key, old, new, why))
    touched = sorted({x[0] for x in log})
    for p in F:
        if p in touched:
            json.dump(data[p], open(F[p], 'w'), ensure_ascii=False, indent=1)
        else:  # 冇改就還原（保險）
            shutil.copy(bk(p), F[p])
    # 工作檔
    unsynced = []
    for p in [f'p{i}' for i in range(1, 7)]:
        work_backup(p)
        fmt = WORK[p][2]
        src = json.load(open(R + f'batch6/in_{p[1]}.json'))
        kidx = {e['key']: i for i, e in enumerate(src)}
        files = {f: open(f, encoding='utf-8').read() for f in work_files(p)}
        for (pp, key, old, new, why) in E:
            if pp != p: continue
            idx = kidx[key]; done = False
            for f, txt in files.items():
                rg = region(txt, fmt, idx)
                if not rg: continue
                seg = txt[rg[0]:rg[1]]
                for o, n in esc_pairs(old, new, fmt):
                    if seg.count(o) == 1:
                        files[f] = txt[:rg[0]] + seg.replace(o, n) + txt[rg[1]:]
                        done = True; break
                if done: break
            if not done: unsynced.append((p, key, idx, old))
        for f, txt in files.items():
            open(f, 'w', encoding='utf-8').write(txt)
        vb = virtual_build(p)
        diff = [k for k in data[p] if vb.get(k) != data[p][k]]
        print(p, 'work==json' if not diff else f'work!=json {len(diff)} {diff[:5]}')
    json.dump(log, open(E6 + '_consol/changes.json', 'w'), ensure_ascii=False, indent=1)
    print(len(log), 'edits', dict(collections.Counter(x[0] for x in log)))
    print('unsynced work edits:', unsynced)

if __name__ == '__main__':
    main()
