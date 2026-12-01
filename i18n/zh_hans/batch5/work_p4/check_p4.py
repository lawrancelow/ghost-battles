import json,re,opencc
B='/home/claude/ghost-battles/i18n/'
cc=opencc.OpenCC('t2s')
inp=json.load(open(B+'batch5/in_4.json'))
out=json.load(open(B+'zh_hans/batch5/data_p4.json'))
keys=[i['key'] for i in inp]
print('count',len(inp),len(out),'missing',len(set(keys)-set(out)),'extra',len(set(out)-set(keys)),'order_same',list(out)==keys)
PH=re.compile(r'%[sd%]|\{[^}]*\}|\[/?[a-z]+[^\]]*\]|\\n|\n')
bad=0
for i in inp:
    t=out[i['key']]
    if not t.strip(): print('EMPTY',i['key']); bad+=1
    if PH.findall(i['zh'])!=PH.findall(t):
        if sorted(PH.findall(i['zh']))!=sorted(PH.findall(t)) or '%' in i['zh']:
            print('PH',i['key'],i['zh'],'|',t); bad+=1
    if cc.convert(t)!=t: print('TRAD',i['key'],t); bad+=1
CANT=re.compile(r'[嘅咗喇啲冇唔佢嚟喺𠮶揿掣咩嘢晒噉瞓攰嗰㗎咁畀俾睇郁攞埋]|先$|返工|银包|士多|好冻|冻晒|礼拜|薪水|帐|讯|萤|伺服|影印|资讯|网路|计程车|宵夜|「|」|・|空调|摊档|颜色')
for i in inp:
    t=out[i['key']]
    m=CANT.findall(t)
    if m: print('WARN',m,i['key'],t)
print('bad',bad)
