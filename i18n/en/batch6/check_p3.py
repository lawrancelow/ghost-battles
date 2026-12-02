import json,re,collections
src=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_3.json'))
tr=json.load(open('/home/claude/ghost-battles/i18n/en/batch6/ui_p3.json'))
# 照留中文：flag internal_cmp/dict_key ＋ 程式 ID／存檔鍵／contains 比較用（見 notes_p3）
KEEP_IDX={436,485,844,909}
KEEP_ZH={src[i]['key'] for i in KEEP_IDX}
ALLOW_NONASCII='—·~【】★'
err=[];warn=[]
keys=[e['key'] for e in src]
if len(src)!=len(tr): err.append(f'count {len(src)} vs {len(tr)}')
if list(tr.keys())!=keys: err.append('key order differs')
PH=re.compile(r'%(?:\.\d+)?[sdf]|%0\d+d|%%|\{[^}]*\}|\[/?[a-z_]+[^\]]*\]|\\n|\n|<[^>]+>')
for e in src:
    k=e['key'];v=tr.get(k)
    if v is None: err.append('missing '+k); continue
    if not v.strip() and e['zh'].strip(): err.append('empty '+k)
    if set(e['flags'])&{'internal_cmp','dict_key'} or k in KEEP_ZH:
        if v!=e['zh']: err.append('internal key changed '+k)
        continue
    a=PH.findall(e['zh']); b=PH.findall(v)
    # %-佔位符次序必須一致
    pa=[x for x in a if x.startswith('%')]; pb=[x for x in b if x.startswith('%')]
    if pa!=pb: err.append(f'%-ph {k} {pa} {pb} | {v}')
    oa=sorted(x for x in a if not x.startswith('%') and not x.startswith('<')); ob=sorted(x for x in b if not x.startswith('%') and not x.startswith('<'))
    if oa!=ob: err.append(f'ph {k} {oa} {ob}')
    # HTML 標籤（含屬性）數量一致
    ta=[re.sub(r'"[^"]*"','""',x) for x in a if x.startswith('<')]; tb=[re.sub(r'"[^"]*"','""',x) for x in b if x.startswith('<')]
    if sorted(ta)!=sorted(tb): err.append(f'html {k} {ta} {tb}')
    if re.search(r'[　-鿿＀-￯]',v.replace('【','').replace('】','')): err.append('CJK '+k+' '+v)
    bad=[c for c in v if ord(c)>127 and c not in ALLOW_NONASCII]
    if bad: err.append(f'nonascii {k} {bad}')
    if '★' in v and '★' not in e['zh']: warn.append(f'star added {k}')
allc=collections.Counter(tr[e['key']] for e in src if not set(e['flags'])&{'internal_cmp','dict_key'} and e['key'] not in KEEP_ZH)
dups=[(v,n) for v,n in allc.items() if n>1]
BAN=['Feel-Good System','Underworld News Network','Gates of Hell','queue','rubbish','takeaway','trolley','Young man','blessed','Blackie','Inky','Michelin','Ho ho','weak at the knees','banana grove','Uncle Tang','Hell Bank','colour','armour','grey','centre','flavour','needle','knocked up','Big Brother','staff badge','Noted','Got it','Received','Drifting Souls']
for k,v in tr.items():
    for bw in BAN:
        if bw in v: err.append(f'banned "{bw}" in {k}: {v}')
print('entries',len(src),'translated',len(tr))
print('errors',len(err)); [print(' ',x) for x in err]
print('warnings',len(warn)); [print(' ',x) for x in warn]
print('kept zh:',sum(1 for e in src if set(e['flags'])&{'internal_cmp','dict_key'} or e['key'] in KEEP_ZH))
print('global identical translations (info):',len(dups))
