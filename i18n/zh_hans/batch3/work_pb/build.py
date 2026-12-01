import json,re
B='/home/claude/ghost-battles/i18n/'
W=B+'zh_hans/batch3/work_pb/'
TR=json.load(open(W+'tr_all.json'))
OV={}
for k in range(1,10):
    try: exec(open(W+f'ov{k}.py').read())
    except FileNotFoundError: pass
d=json.load(open(W+'draft.json'))
G=[('妳','你'),('〔日文：','〔日语：'),('〔韩文：','〔韩语：'),('〔德文：','〔德语：'),('〔英文：','〔英语：'),('劈哩啪啦','噼里啪啦'),('分组报告','小组报告'),('自修室','自习室'),('机率','概率'),('想像','想象'),('整条村','整个村'),('这条村','这个村'),('煞车','刹车'),('屋簷','屋檐')]
JP=re.compile(r'[぀-ヿ가-힯]')
out={}
for i in d:
    n=i['n']
    if 'dict_key' in i['fl'] or 'internal_cmp' in i['fl']:
        out[i['key']]=i['zh']; continue
    t=OV.get(n)
    if t is None:
        t=i['d']
        for a,b in G: t=t.replace(a,b)
        if JP.search(i['zh']) and '〔' in i['zh']:
            pre=i['zh'].split('〔')[0]
            t=pre+'〔'+t.split('〔',1)[1]
    out[i['key']]=t
json.dump(out,open(B+'zh_hans/batch3/story_pb.json','w'),ensure_ascii=False,indent=1)
print(len(out),'overrides',len(OV))
