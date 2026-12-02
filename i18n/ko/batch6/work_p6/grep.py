import sys,collections
sys.path.insert(0,'/home/claude/ghost-battles/i18n/ko/batch5/work_cons')
import corpus
C=corpus.load()
for term in sys.argv[1:]:
    n=0
    print('=====',term)
    for t,p,k,zh,yue,ko,r in C:
        if term in zh:
            print(f' {t} | {zh[:70]} => {ko[:110]}'); n+=1
            if n>=6: break
