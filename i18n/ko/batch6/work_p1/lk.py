import sys,re
sys.path.insert(0,'/home/claude/ghost-battles/i18n/ko/batch5/work_cons')
from corpus import load
C=load()
for q in sys.argv[1:]:
    hits=[(t,zh,ko) for t,p,k,zh,yue,ko,r in C if q in zh]
    print(f'## {q}: {len(hits)}')
    hits.sort(key=lambda x:len(x[1]))
    for t,zh,ko in hits[:6]: print('  ',t,'|',zh[:50],'|',ko[:80])
