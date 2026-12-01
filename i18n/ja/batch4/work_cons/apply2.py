import lib,json
log=json.load(open('changes.json'))
d=lib.load('b3pb'); k='story.f0bda6a11a'; old=d[k]
new=old.replace('わたし、ごく普通です','私、ごく普通です')
assert new!=old
d[k]=new; lib.save('b3pb',d)
log.append(dict(file='b3pb',key=k,zh=lib.zh(k),old=old,new=new,why='アスワン自稱統一＝私（p4／p6／batch2）'))
json.dump(log,open('changes.json','w'),ensure_ascii=False,indent=1); print(len(log))
