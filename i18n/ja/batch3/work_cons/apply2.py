import json,collections
exec(open('apply.py').read().split('# ---------- 1 Pontianak')[0])
log=json.load(open('changes.json'))
R(2,16,'陰陽通関署','あの世・この世通関署','陰陽通關署＝あの世・この世通関署（跟 p1、batch1 通商許可証）')
R(3,802,'冥界入社窓口','冥界入社受付','陰間入職處＝冥界入社受付（跟 p1）')
R(3,806,'冥界入社窓口','冥界入社受付','陰間入職處＝冥界入社受付（跟 p1）')
R(4,976,'入職手続きの審査官','入社受付の審査官','入職處＝入社受付；女主版跟男主版 p1#472')
W='拔營：女主版跟男主版 p3（車禍鬼＝村長、野営撤収；DJ＝引っ越し）'
for i in (1005,1006): S(4,i,'村長、野営撤収の件につき、フォローアップ事項を三点申し上げます。第一に、道を渡るときは三回確認。第二に、スピードは控えめに。',W)
for i in (1016,1017): S(4,i,'陳さん、また引っ越されるそうですね？',W)
for p in range(1,5):
    json.dump(data[p],open(B+f'ja/batch3/story_p{p}.json','w'),ensure_ascii=False,indent=1)
json.dump(log,open('changes.json','w'),ensure_ascii=False,indent=1)
print(len(log))
