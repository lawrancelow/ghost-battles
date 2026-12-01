import json,sys,glob,re
B='/home/claude/ghost-battles/i18n/'
pairs=[]
for f in ['en/batch1/names_ghost.json','en/batch1/names_item.json']:
    for k,v in json.load(open(B+f)).items(): pairs.append((k,v,f.split('/')[-1]))
def add(inf,outf):
    try:
        src=json.load(open(B+inf)); tr=json.load(open(B+outf))
    except Exception as e: return
    if isinstance(src,dict): src=list(src.values()) if not 'key' in src else [src]
    for e in src:
        if isinstance(e,dict) and e.get('key') in tr: pairs.append((e['zh'],tr[e['key']],outf.split('/')[-1]))
add('batch2/in_quest.json','en/batch2/quest.json')
for i in [1,2,3,4,'b']:
    add(f'batch3/in_{i}.json',f'en/batch3/story_p{i}.json')
for i in range(1,7):
    add(f'batch4/in_{i}.json',f'en/batch4/chatter_p{i}.json')
if __name__=='__main__':
    pat=sys.argv[1]; n=int(sys.argv[2]) if len(sys.argv)>2 else 15
    c=0
    for z,e,f in pairs:
        if re.search(pat,z) or re.search(pat,e):
            print(f'[{f}] {z}\n    => {e}'); c+=1
            if c>=n: break
    print('total shown',c)
