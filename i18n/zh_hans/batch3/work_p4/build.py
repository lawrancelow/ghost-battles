import json,re
B='/home/claude/ghost-battles/i18n/zh_hans/batch3/'
OV={}
for k in range(1,8): exec(open(B+f'work_p4/ov{k}.py').read())
G=[('脚软','腿软'),('牠','它'),('认帐','认账'),('算帐','算账'),('赊帐','赊账'),('转帐','转账'),('自修室','自习室'),('分组群组','小组群'),('分组作业','小组作业'),('分组报告','小组报告'),('分组组长','小组组长'),('分组会议','小组会议'),('功课','作业'),('温书','复习'),('课室','教室'),('手提电脑','笔记本电脑'),('笔电','笔记本电脑'),('纪录','记录'),('一个钟头','一个小时'),('上个礼拜','上个星期'),('整间大学','整所大学'),('没分别','没区别'),('送俾','送给'),('小小声','小声'),('（小声）','（小声）')]
d=json.load(open(B+'work_p4/draft.json'))
out={}
for i in d:
    n=i['n']
    if 'dict_key' in i['fl'] or 'internal_cmp' in i['fl']:
        out[i['key']]=i['zh'] if n not in OV else OV[n]; continue
    t=OV.get(n)
    if t is None:
        t=i['d']
        for a,b in G: t=t.replace(a,b)
    out[i['key']]=t
json.dump(out,open(B+'story_p4.json','w'),ensure_ascii=False,indent=1)
print(len(out))
