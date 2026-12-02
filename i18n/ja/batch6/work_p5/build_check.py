import json,re,glob,importlib.util,collections
B='/home/claude/ghost-battles/i18n/'
inp=json.load(open(B+'batch6/in_5.json'))
T={}
for f in sorted(glob.glob(B+'ja/batch6/work_p5/tr/t*.py')):
    sp=importlib.util.spec_from_file_location('m',f); m=importlib.util.module_from_spec(sp); sp.loader.exec_module(m)
    for k,v in m.T.items():
        assert k not in T, ('dup idx',k); T[k]=v
probs=[]
out={}
for i,e in enumerate(inp):
    v=T.get(i)
    if v is None or v=='' : probs.append(('missing',i,e['zh'])); continue
    out[e['key']]=v
    z=e['zh']
    def ph(s): return re.findall(r'%0?\d*[sd]|%%|\{[a-z]+\}',s)
    a=ph(z); b=ph(v)
    if [x for x in a if not x.startswith('{')]!=[x for x in b if not x.startswith('{')] or sorted(x for x in a if x.startswith('{'))!=sorted(x for x in b if x.startswith('{')):
        probs.append(('ph',i,a,b))
    tg=lambda s: re.findall(r'</?[a-zA-Z0-9]+[^>]*?>',s)
    ta=[re.sub(r'\s.*','',t) for t in tg(z)]; tb=[re.sub(r'\s.*','',t) for t in tg(v)]
    if ta!=tb: probs.append(('tag',i,ta,tb))
    # attribute values except title must match
    at=lambda s: re.findall(r'(?:id|class|data-[a-z-]+|style)="[^"]*"',s)
    if at(z)!=at(v): probs.append(('attr',i,at(z),at(v)))
    for c in ['\n','<br>','✕','⏱','⚑','▸▸','★','☆','×','−','+']:
        if z.count(c)!=v.count(c): probs.append(('sym',i,repr(c),z.count(c),v.count(c)))
    for p1,p2 in ['（）','「」','『』','【】','《》']:
        if v.count(p1)!=v.count(p2): probs.append(('pair',i,p1))
    # leading/trailing whitespace pattern for fragments
    if 'concat_fragment' in e['flags']:
        if (z[:1] in ' 　')!=(v[:1] in ' 　') or (z[-1:] in ' 　')!=(v[-1:] in ' 　'):
            probs.append(('ws',i,repr(z),repr(v)))
    if re.search(r'[㐀-鿿]',v) and re.search(r'[們這個說這裡沒還麼為們會對國們話]',v): probs.append(('zh?',i,v))
    if re.search(r'[!?]',re.sub(r'<[^>]*>','',v)): probs.append(('halfpunct',i,v))
print('in',len(inp),'out',len(out),'tr',len(T))
for p in probs: print(p)
json.dump(out,open(B+'ja/batch6/ui_p5.json','w'),ensure_ascii=False,indent=1)
