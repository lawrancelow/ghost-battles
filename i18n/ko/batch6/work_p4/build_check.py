import json,re,sys,importlib.util
B='/home/claude/ghost-battles/i18n/'
W=B+'ko/batch6/work_p4/'
src=json.load(open(B+'batch6/in_4.json'))
tr={}
for p in 'abcde':
    spec=importlib.util.spec_from_file_location('m'+p,W+f'tr_{p}.py'); m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
    for k,v in m.T.items():
        assert k not in tr,('dup',k); tr[k]=v
KEEP=set(range(690,709))   # rivals deco 關鍵字（內部比對）
DICT={i for i,x in enumerate(src) if 'dict_key' in x['flags']}
err=[];out={}
for i,x in enumerate(src):
    z=x['zh']
    if i in KEEP or i in DICT:
        if i in tr and tr[i]!=z: err.append(('keep_changed',i))
        t=z
    elif i not in tr: err.append(('missing',i)); continue
    else:
        v=tr[i]
        if isinstance(v,list):
            t=z
            for a,b in v:
                if a not in t: err.append(('repl_miss',i,a)); 
                t=t.replace(a,b,1)
        else: t=v
    if not t.strip(): err.append(('empty',i))
    out[x['key']]=t
    for pat in [r'%[sd%]',r'\{[^}]*\}',r'\\n|\n']:
        a=re.findall(pat,z); b=re.findall(pat,t)
        if a!=b: err.append(('ph_order',i,a,b))
    ta=re.findall(r'<[^>]*>',z); tb=re.findall(r'<[^>]*>',t)
    if ta!=tb and i not in (444,): err.append(('html',i,ta,tb))
    if i not in KEEP|DICT:
        if re.search(r'[\u4e00-\u9fff\u3040-\u30fa\u30fc-\u30ff]',t): err.append(('cjk',i,t[:80]))
        plain=re.sub(r'<[^>]*>','',t)
        if i not in (417,) and re.search(r"['\"]",plain): err.append(('ascii_quote',i,plain[:60]))
        if (i not in (332,) and plain.count('(')!=plain.count(')')) or plain.count('‘')!=plain.count('’') or plain.count('“')!=plain.count('”') or plain.count('《')!=plain.count('》'): err.append(('bracket',i,plain[:80]))
    if '\t' in t: err.append(('tab',i))
    # 前後空白要同原文一致（碎片拼接）
    if (z[:1]==' ')!=(t[:1]==' ') and i not in (384,58,332,394): err.append(('lead_space',i,repr(z[:5]),repr(t[:5])))
    if (z[-1:]==' ')!=(t[-1:]==' ') and i not in (288,289,54,678,416): err.append(('trail_space',i,repr(z[-5:]),repr(t[-5:])))
extra=set(tr)-set(range(len(src)))
if extra: err.append(('extra',sorted(extra)))
print('src',len(src),'out',len(out),'keep',len(KEEP),'dict',len(DICT))
for e in err: print('ERR',e)
if '--write' in sys.argv and not err:
    json.dump(out,open(B+'ko/batch6/ui_p4.json','w',encoding='utf-8'),ensure_ascii=False,indent=1)
    print('WROTE ui_p4.json')
