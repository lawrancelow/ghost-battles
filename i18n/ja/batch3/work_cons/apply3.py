import json,collections
exec(open('apply.py').read().split('# ---------- 1 Pontianak')[0])
log=json.load(open('changes.json'))
for i in (158,161): R(4,i,'あんた','あなた','媽嘅手機訊息二人稱＝あなた（跟 p1 xo_ch2／xo_ch3b 同類聊天）')
for p in range(1,5):
    json.dump(data[p],open(B+f'ja/batch3/story_p{p}.json','w'),ensure_ascii=False,indent=1)
json.dump(log,open('changes.json','w'),ensure_ascii=False,indent=1)
print(len(log))
