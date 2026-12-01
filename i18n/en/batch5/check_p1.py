import json,re,collections
src=json.load(open('/home/claude/ghost-battles/i18n/batch5/in_1.json'))
tr=json.load(open('/home/claude/ghost-battles/i18n/en/batch5/data_p1.json'))
# 未標 flag 但係程序查表鍵（codex LIST[].reg → REG 嘅 key），照留中文
KEEP_ZH={e['key'] for e in src if re.search(r'nat/codex\.json:\.LIST\[\d+\]\.reg$',e['refs'][0]['at'])}
err=[];warn=[]
keys=[e['key'] for e in src]
if len(src)!=len(tr): err.append(f'count {len(src)} vs {len(tr)}')
if list(tr.keys())!=keys: err.append('key order differs')
for k in keys:
    if k not in tr: err.append('missing '+k)
for k in tr:
    if k not in keys: err.append('extra '+k)
PH=re.compile(r'%[sd]|\{[^}]*\}|\[[^\]]*\]|\\n|\n')
for e in src:
    k=e['key'];v=tr.get(k)
    if v is None: continue
    if not v.strip(): err.append('empty '+k)
    if set(e['flags'])&{'internal_cmp','dict_key'} or k in KEEP_ZH:
        if v!=e['zh']: err.append('internal key changed '+k)
        continue
    a=PH.findall(e['zh']); b=PH.findall(v)
    a2=[x for x in a if x.startswith('%')]; b2=[x for x in b if x.startswith('%')]
    if a2!=b2: err.append(f'%-ph order {k}')
    if sorted(x for x in a if not x.startswith('%'))!=sorted(x for x in b if not x.startswith('%')): err.append(f'ph {k} {a} {b}')
    if re.search(r'[　-鿿＀-￯]',v.replace('【','').replace('】','')): err.append('CJK '+k+' '+v)
    bad=[c for c in v if ord(c)>127 and c not in '—·~【】']
    if bad: err.append(f'nonascii {k} {bad}')
    if '%s' in v.replace('%s','',a.count('%s')) : pass
    if e['zh'].count('（')!=v.count('('): warn.append(f'paren {k}: {e["zh"]} || {v}')
    if 'overlay_text' in e['flags'] and len(v)>28: warn.append(f'overlay long {k}: {v}')
allc=collections.Counter(tr[e['key']] for e in src if not set(e['flags'])&{'internal_cmp','dict_key'} and e['key'] not in KEEP_ZH)
for v,n in allc.items():
    if n>1: warn.append(f'global dup x{n}: {v}')
# 勿用詞（glossary 勿用欄）
BAN=['Feel-Good System','Underworld News Network','Gates of Hell','queue','rubbish','takeaway','trolley','Young man','blessed','Blackie','Inky','Michelin','Ho ho','weak at the knees','banana grove','Uncle Tang','Hell Bank','colour','armour','grey','centre','flavour','needle']
for k,v in tr.items():
    for b in BAN:
        if b in v: err.append(f'banned "{b}" in {k}: {v}')
print('errors',len(err)); [print(' ',x) for x in err]
print('warnings',len(warn)); [print(' ',x) for x in warn]
