import json,sys
import importlib.util
_s=importlib.util.spec_from_file_location('c5','/home/claude/ghost-battles/i18n/ko/batch5/work_cons/corpus.py'); c5=importlib.util.module_from_spec(_s); _s.loader.exec_module(c5)
R='/home/claude/ghost-battles/i18n'
def load6():
    C=[]
    for i in range(1,7):
        src=json.load(open(f'{R}/batch6/in_{i}.json'))
        p=f'{R}/ko/batch6/ui_p{i}.json'; d=json.load(open(p))
        for n,e in enumerate(src): C.append((f'b6p{i}',p,e['key'],e['zh'],e.get('yue',''),d[e['key']],e['refs'],n,e['flags']))
    return C
def loadall():
    return [x+(None,[]) for x in c5.load()]+load6()
