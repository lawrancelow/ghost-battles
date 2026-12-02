import json,re,collections
B='/home/claude/ghost-battles/i18n/'
src=json.load(open(B+'batch6/in_1.json'))
tr=json.load(open(B+'en/batch6/ui_p1.json'))
idx={e['key']:i for i,e in enumerate(src)}
# 照留中文：dict_key/internal_cmp（RES_HELP 說明除外）、codex reg 查表鍵、程序內部搜尋字串
FLAG_TRANSLATED={'ui.63e971dd39','ui.da46a8358c','ui.fba6cf8638','ui.285507b69b','ui.e6d513d99d','ui.2737c28ffb'}
KEEP_EXTRA={'ui.e4b389675a','ui.74c3fe1987','ui.cc9c0b8ca1','ui.2d3b9e03f8'}
KEEP={e['key'] for e in src if (set(e['flags'])&{'dict_key','internal_cmp'} and e['key'] not in FLAG_TRANSLATED)
      or re.search(r'codex\.json:\.LIST\[\d+\]\.reg$',e['refs'][0]['at'])} | KEEP_EXTRA
err=[];warn=[]
keys=[e['key'] for e in src]
if len(src)!=len(tr): err.append(f'count {len(src)} vs {len(tr)}')
if list(tr.keys())!=keys: err.append('key order differs')
PH=re.compile(r'%[0-9.]*[sdf%]|\{[^}]*\}|\[[^\]]*\]|\\n|\n|<[^>]+>')
for e in src:
    k=e['key'];v=tr.get(k)
    if v is None: err.append('missing '+k); continue
    if not v.strip(): err.append('empty '+k)
    if k in KEEP:
        if v!=e['zh']: err.append('keep-zh changed '+k)
        continue
    a=PH.findall(e['zh']); b=PH.findall(v)
    pa=[x for x in a if x.startswith('%')]; pb=[x for x in b if x.startswith('%')]
    if pa!=pb: err.append(f'%-ph {k} {pa} {pb}')
    if sorted(x for x in a if not x.startswith('%'))!=sorted(x for x in b if not x.startswith('%')): err.append(f'ph {k} {a} {b}')
    if re.search(r'[　-鿿＀-￯]',v.replace('【','').replace('】','').replace('　','')): err.append('CJK '+k+' '+v)
    bad=[c for c in v if ord(c)>127 and c not in '—·~【】→▶▾★　']
    if bad: err.append(f'nonascii {k} {bad}')
    if 'concat_fragment' in e['flags'] and e['zh'][:1] in '・　' and not v[:1].isspace(): warn.append(f'frag lead {k}: {v!r}')
BAN=['Feel-Good System','Underworld News Network','Gates of Hell','queue','rubbish','takeaway','trolley','Young man','blessed','Blackie','Inky','Michelin','Ho ho','weak at the knees','banana grove','Uncle Tang','Hell Bank','colour','armour','grey','centre','flavour','needle','knocked up','staff badge','Big Brother']
for k,v in tr.items():
    for b in BAN:
        if b in v: err.append(f'banned "{b}" in {k}: {v}')
print('entries',len(tr),'keep-zh',len(KEEP))
print('errors',len(err)); [print(' ',x) for x in err]
print('warnings',len(warn)); [print(' ',x) for x in warn]
