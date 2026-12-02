import json,re,collections
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_6.json'))
o=json.load(open('/home/claude/ghost-battles/i18n/ko/batch6/ui_p6.json'))
KEEP={'閃退','閃退兩次','閒著','等級','陰間日常','怕','輝哥','待審','{主角','{主角全名}','{主角}','我'}
err=collections.Counter(); 
def ph(s):
    a=re.findall(r'%(?:\.\d+)?[dsf%]',s)
    b=re.findall(r'\{[^{}]*\}?',s) if '{' in s else []
    tags=re.findall(r'\[/?[a-z_]+(?:=[^\]]*)?\]',s)
    html=re.findall(r'</?[a-z]+>',s)
    return a,sorted(b),sorted(tags),sorted(html),s.count('\n'),s.count('\\n')
print('count in/out',len(d),len(o))
for i,r in enumerate(d):
    k=r['key']; z=r['zh']; t=o.get(k)
    if t is None: err['missing']+=1; print('MISS',i); continue
    if not t.strip(): err['empty']+=1; print('EMPTY',i,repr(z))
    pz,pt=ph(z),ph(t)
    if pz[0]!=pt[0]: err['fmt']+=1; print('FMT',i,pz[0],pt[0])
    for j,nm in [(1,'brace'),(2,'bbtag'),(3,'html'),(4,'nl'),(5,'bsn')]:
        if pz[j]!=pt[j]: err[nm]+=1; print(nm.upper(),i,repr(z)[:60],'|',repr(t)[:80])
    cjk=re.findall(r'[一-鿿㐀-䶿]',t)
    if cjk and z not in KEEP: err['cjk']+=1; print('CJK',i,t)
    if z in KEEP and t!=z: err['keep']+=1; print('KEEP',i)
    if "'" in t or '"' in t: err['asciiq']+=1; print('QUOTE',i,t)
    if 'concat_fragment' in r['flags']:
        if z.startswith(' ')!=t.startswith(' ') or z.endswith(' ')!=t.endswith(' '):
            err['edge_space_diff']+=1
print(dict(err))
