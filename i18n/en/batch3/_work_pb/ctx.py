import json,re,sys
from collections import OrderedDict,defaultdict
B='/home/claude/ghost-battles/i18n/'
D='/home/claude/wt/int/godot/data/'
sv=json.load(open(D+'story_v2.json'))
Z=sv['zh']
zh2en=json.load(open(B+'en/batch3/_work_pb/zh2en.json'))
import os
OUTF=B+'en/batch3/story_pb.json'
done=json.load(open(OUTF)) if os.path.exists(OUTF) else {}
b=json.load(open(B+'batch3/in_b.json'))
zh2key={x['zh']:x['key'] for x in b}
def z(y): return Z.get(y,y)
groups=OrderedDict()
other=[]
for x in b:
    sc=None
    for r in x['refs']:
        m=re.match(r'data/story_v2\.json:\.scenes\.(\w+)\.lines\[(\d+)\]',r['at'])
        if m: sc=m.group(1);break
    if sc: groups.setdefault(sc,[]).append(x)
    else: other.append(x)
order=list(groups)
json.dump({'scenes':order,'other':[x['key'] for x in other]},open(B+'en/batch3/_work_pb/plan.json','w'),ensure_ascii=False)
def show_scene(sc):
    lines=sv['scenes'][sc]['lines']
    male=sc[:-2] if sc.endswith('_f') else None
    ml=sv['scenes'].get(male,{}).get('lines') if male else None
    print(f'=== {sc} ({sv["scenes"][sc].get("title","")}) male={male} same_len={ml is not None and len(ml)==len(lines)}')
    for i,l in enumerate(lines):
        sp=l[0] if isinstance(l,list) else ''
        txt=l[1] if isinstance(l,list) and len(l)>1 else str(l)
        zh=z(txt)
        mark= '>>'+zh2key[zh] if zh in zh2key else '  '
        en=zh2en.get(zh) or (done.get(zh2key[zh]) if zh in zh2key else None)
        out=f'{i:2} {mark} [{z(sp)}] {zh}'
        if en: out+=f'\n        EN: {en}'
        elif ml and i<len(ml):
            mzh=z(ml[i][1]) if isinstance(ml[i],list) else ''
            if mzh!=zh:
                men=zh2en.get(mzh)
                out+=f'\n        M: {mzh}' + (f'\n        M-EN: {men}' if men else '')
        print(out)
if __name__=="__main__":
    for sc in sys.argv[1:]:
        if sc=='OTHER':
            for x in other: print(json.dumps(x,ensure_ascii=False))
        else: show_scene(sc)
