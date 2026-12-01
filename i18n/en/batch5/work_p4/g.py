# lookup: python3 g.py <zh substring> [maxn]  -> existing zh->en pairs
import json,sys,glob
I='/home/claude/ghost-battles/i18n/'
pairs={}
for f in ['en/batch1/names_ghost.json','en/batch1/names_item.json']:
    for k,v in json.load(open(I+f)).items(): pairs[k]=v
def kv(inf,outf):
    try:
        d=json.load(open(I+inf)); o=json.load(open(I+outf))
    except Exception: return
    if isinstance(d,dict): d=d.get('items',d)
    for x in d:
        if x['key'] in o: pairs[x['zh']]=o[x['key']]
kv('batch2/in_quest.json','en/batch2/quest.json')
for n in '1234': kv(f'batch3/in_{n}.json',f'en/batch3/story_p{n}.json')
kv('batch3/in_b.json','en/batch3/story_pb.json')
for n in '123456': kv(f'batch4/in_{n}.json',f'en/batch4/chatter_p{n}.json')
for n in '123': kv(f'batch5/in_{n}.json',f'en/batch5/data_p{n}.json')
q=sys.argv[1]; mx=int(sys.argv[2]) if len(sys.argv)>2 else 15
c=0
for k,v in pairs.items():
    if q in k:
        print(k,'=>',v); c+=1
        if c>=mx: break
