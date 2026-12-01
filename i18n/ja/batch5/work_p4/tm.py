import json,glob,sys,re
B='/home/claude/ghost-battles/i18n/'
def load():
    zh={}
    for f in [B+'batch2/in_quest.json']+glob.glob(B+'batch3/in_*.json')+glob.glob(B+'batch4/in_*.json'):
        for e in json.load(open(f)): zh[e['key']]=e['zh']
    tm=[]
    for f in glob.glob(B+'ja/batch1/names_*.json'):
        if 'before' in f: continue
        for k,v in json.load(open(f)).items(): tm.append((k,v,'b1'))
    for f in [B+'ja/batch2/quest.json',B+'ja/batch2/quest_f.json']+glob.glob(B+'ja/batch3/story_p*.json')+glob.glob(B+'ja/batch4/chatter_p*.json'):
        if 'before' in f: continue
        for k,v in json.load(open(f)).items():
            kk=k.split('@')[0]
            if kk in zh: tm.append((zh[kk],v,f.split('/')[-1]))
    return tm
if __name__=='__main__':
    tm=load()
    for q in sys.argv[1:]:
        n=0
        for z,j,f in tm:
            if q in z:
                print(f'[{f}] {z}\n    => {j}'); n+=1
                if n>=8: break
        print('----')
