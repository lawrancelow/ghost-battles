import json,re,sys
I='/home/claude/ghost-battles/i18n/'
G='/home/claude/wt/int/godot/data/'
at2={}
for n in range(1,7):
    for r in json.load(open(I+f'batch4/in_{n}.json')):
        for ref in r['refs']:
            at2[ref['at']]=(n,r['key'],r['zh'])
names=json.load(open('/tmp/idnames.json'))
fix={'eguiking':'餓鬼王','tianhua':'天花姐','pontianak':'Pontianak','xiaozhi':'小紙','afu':'阿福','laojiang':'老殭','mengpo':'孟婆','baiwu':'白無常','heiwu':'黑無常','penanggal':'Penanggal','toyol':'Toyol'}
names.update(fix)
ng=json.load(open(I+'ja/batch1/names_ghost.json'))
def jn(i):
    z=names.get(i,i); return f"{z}/{ng.get(z,'?')}"
seen=set()
out=[]
LID={}
def emit(p,spk,yue,zh,extra='',cands=None):
    cands=cands or (p,p+'[2]',p+'[1]',p+'[0]')
    hs=[]
    for c in cands:
        if c in at2 and at2[c] not in hs: hs.append(at2[c])
    mine=[h[1] for h in hs if h[0]==2 and h[1] not in seen]
    oth=[f"p{h[0]}" for h in hs if h[0]!=2]
    dup=[h[1][8:] for h in hs if h[0]==2 and h[1] in seen]
    if mine:
        lid=f"L{len(LID)+1:04d}"; LID[lid]=mine; seen.update(mine)
        tag=lid+('+' if len(mine)>1 else '')
    else: tag='--'
    note=(' 其他:'+','.join(oth) if oth else '')+(' dup:'+','.join(dup) if dup else '')+('' if hs else ' NOREF')
    out.append(f"{tag}\t{spk}\t{zh}\t《{yue}》{note}")
b=json.load(open(G+'nat/bonds_data.json'))
FP='data/nat/bonds_data.json:.'
for i,F in enumerate(b['BOND_FEUDS']):
    out.append(f"\n===== FEUD[{i}] {F['id']} A={jn(F['a'])} B={jn(F['b'])} X={F['x']}")
    base=f"{FP}BOND_FEUDS[{i}]"
    emit(base+'.title','TITLE',F['title'][0],F['title'][1])
    for s in ('s1','s2'):
        S=F[s]
        out.append(f"--- {s}")
        for j,l in enumerate(S['lines']): emit(f"{base}.{s}.lines[{j}]",l[0],l[1],l[2])
        for o in ('a','b','x'):
            O=S[o]; out.append(f"--- {s}.{o}")
            if 'label' in O: emit(f"{base}.{s}.{o}.label",'LABEL',O['label'][0],O['label'][-1])
            for j,l in enumerate(O['lines']): emit(f"{base}.{s}.{o}.lines[{j}]",l[0],l[1],l[2])
    for e in ('friends','rivals','united'):
        out.append(f"--- end.{e}")
        for j,l in enumerate(F['end'][e]): emit(f"{base}.end.{e}[{j}]",l[0],l[1],l[2])
    rb=F.get('rb')
    if rb:
        if isinstance(rb[0],list):
            for j,l in enumerate(rb): emit(f"{base}.rb[{j}]",'RB',l[0],l[1])
        else: emit(f"{base}.rb",'RB',rb[0],rb[1])
for k,R in b['BOND_RECRUIT'].items():
    out.append(f"\n===== RECRUIT {k} 新={jn(k)} R候選={[jn(x) for x in R.get('r',[])]} f={R.get('f')}")
    for j,l in enumerate(R['lines']): emit(f"{FP}BOND_RECRUIT.{k}.lines[{j}]",l[0],l[1],l[2])
c=json.load(open(G+'nat/chatter_data.json'))['CHAT_DATA']['arch']
for a in ('egui','shuigui'):
    for i,A in enumerate(c[a]):
        out.append(f"\n===== CHAT {a}[{i}] {A['id']} {A['label']}")
        for j,l in enumerate(A['lines']):
            p=f"data/nat/chatter_data.json:.CHAT_DATA.arch.{a}[{i}].lines[{j}]"
            emit(p,l[2] if len(l)>2 else '',l[0],l[1],cands=(p,p+'[1]',p+'[0]'))
json.dump(LID,open('lid.json','w'),ensure_ascii=False,indent=0)
open(sys.argv[1],'w').write('\n'.join(out))
d=json.load(open(I+'batch4/in_2.json'))
miss=[r for r in d if r['key'] not in seen]
print('in2',len(d),'covered',len(seen),'miss',len(miss))
for r in miss: print(r['key'],r['zh'],r['refs'])
