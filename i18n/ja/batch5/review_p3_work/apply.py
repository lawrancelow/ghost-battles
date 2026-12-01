import json,re
B='/home/claude/ghost-battles/i18n/'
W=B+'ja/batch5/work_p3/'
d=json.load(open(B+'batch5/in_3.json'))
F={
97:"用心棒ならやってやる。一体追い払うごとに、お前の借りに一つ付けとく。",
238:"映画のチケットは出口に近い列で。びっくりしても早く逃げられるから。",
258:"映画のチケット、二枚……やっぱり一枚。慣れてるから。",
306:"受領した。署名、押印、日付を記入。一式三部でな。",
323:"柵へ？いいぞ。煙をふた口吐けば、あいつらは道が見えなくなる。",
347:"出張で魂のお迎えです。今月3002件目。ベッドの領収書をお願いします、経費で落とすので。",
732:"黒白無常の当直室",
789:"映画のチケットは真ん中の席で。じゃなきゃ観ない",
797:"書類は一式三部で。一部でも欠けたら受け付けません",
832:"アフク兄さんの昔のメッセージ",
}
o=json.load(open(B+'ja/batch5/data_p3.json'))
log=[]
for i,t in F.items():
    k=d[i]['key']; log.append((i,k,d[i]['zh'],o[k],t)); o[k]=t
json.dump(o,open(B+'ja/batch5/data_p3.json','w'),ensure_ascii=False,indent=1)
# sync work files
for fn in ['tr_b.py','tr_d.py']:
    s=open(W+fn).read()
    for i,t in F.items():
        if i==832: continue
        s2=re.sub(r'(?m)^%d: ".*",$'%i, lambda m: '%d: %s,'%(i,json.dumps(t,ensure_ascii=False)), s)
        s=s2
    open(W+fn,'w').write(s)
b=open(W+'build.py').read().replace("T[832]='阿福先輩の昔のメッセージ'","T[832]='アフク兄さんの昔のメッセージ'")
open(W+'build.py','w').write(b)
json.dump(log,open(B+'ja/batch5/review_p3_work/changes.json','w'),ensure_ascii=False,indent=1)
print(len(log))
