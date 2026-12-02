import json
jobs=json.load(open('/home/claude/ghost-battles/i18n/ja/batch6/work_p4/gy_jobs.json'))
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_4.json'))
out=json.load(open('/home/claude/ghost-battles/i18n/ja/batch6/ui_p4.json'))
tm=json.load(open('/home/claude/ghost-battles/i18n/ja/batch6/work_p4/tm_all.json'))
z2j={e['zh']:out.get(e['key']) for e in d}
z2j.setdefault('好評','高評価')  # part6 想定（「評価」でも包含関係は成立）
def T(s): return z2j.get(s) or tm.get(s)
eps=[(j,e[0]) for j,v in jobs.items() for e in v['ep']]
keys=[(j,q) for j,v in jobs.items() for e in v['ep'] for q in e[1]]
bad=0
for j,q in keys:
    for jj,e in eps:
        zc = q in e; jc = T(q) in T(e)
        if zc!=jc: print('MISMATCH',j,q,T(q),'|',jj,e,T(e)); bad+=1
    # 「評価」版
for e in eps:
    if '評価' in T(e[1]) and e[1]!='乘客已下車，請給好評': print('評価 in',e)
print('containment mismatches',bad, 'eps',len(eps),'keys',len(keys))
# 唯一の碑文
print('distinct ep translations', len(set(T(x) for _,x in eps))==len(eps))
