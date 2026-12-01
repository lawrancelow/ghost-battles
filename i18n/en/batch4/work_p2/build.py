import json,glob,importlib.util
inp=json.load(open('/home/claude/ghost-battles/i18n/batch4/in_2.json'))
T={}
for f in sorted(glob.glob('c0*.py')):
    s=importlib.util.spec_from_file_location(f[:-3],f);m=importlib.util.module_from_spec(s);s.loader.exec_module(m)
    for k,v in m.T.items():
        assert k not in T,(f,k); T[k]=v
def res(i,d=0):
    v=T[i]
    return res(int(v[1:]),d+1) if v.startswith('=') and v[1:].isdigit() else v
miss=[i for i in range(len(inp)) if i not in T]
print('missing',miss[:20],len(miss))
out={e['key']:res(i) for i,e in enumerate(inp) if i in T}
json.dump(out,open('/home/claude/ghost-battles/i18n/en/batch4/chatter_p2.json','w'),ensure_ascii=False,indent=1)
print(len(out))
