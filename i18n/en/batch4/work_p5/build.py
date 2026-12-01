import json,re,sys
sys.path.insert(0,'.')
TR={}
for m in ['tr_a','tr_b','tr_c','tr_d']:
    TR.update(__import__(m).TR)
NEWOPEN={ # vary the arrival opener per ghost
 'n30_kuchisake':"{N} just moved in?", 'n30_leipi':"{N}'s here?", 'n30_liulian':"New ghost {N}?",
 'n30_maenak':"{N}'s moved in?", 'n30_nopperabo':"A new arrival, {N}?", 'n30_pelesit':"{N} is here?",
 'n30_phiam':"{N} is staying with us?", 'n30_polong':"{N} joined us?", 'n30_qionggui':"{N} joined the village.",
 'n30_rokurokubi':"{N} arrived?", 'n30_shanxiao':"{N}'s in the village?", 'n30_shedu':"{N} showed up?",
 'n30_shidu':"{N} is new here?", 'n30_taozhai':"{N} just signed on?", 'n30_tikbalang':"{N} is coming?",
 'n30_vetala':"{N} has entered the village?", 'n30_wutou':"{N} joined the village?", 'n30_xiangcai':"{N}'s new in town?",
 'n30_xiaosi':"{N}'s new?", 'n30_xiasi':"{N} is h-here?", 'n30_yangui':"{N} joined up?",
 'n30_yecha':"A newcomer named {N}?", 'n30_yesi':"{N} just got here?", 'n30_yezi':"{N} moved in?",
 'n30_yukionna':"{N} has arrived?", 'n30_zhongshu':"{N}'s here?", 'n30_zipai':"{N} just joined?",
 'penanggal':"{N} just arrived?",
}
groups=json.load(open('groups.json'))
inp=json.load(open('../../../batch4/in_5.json'))
out={}
for g,lines in groups.items():
    for i,keys in lines.items():
        t=TR[g][int(i)]
        if g in NEWOPEN and t.startswith("{N} joined the village?") and int(i)==13:
            t=NEWOPEN[g]+t[len("{N} joined the village?"):]
        for k in keys: out[k]=t
res={r['key']:out[r['key']] for r in inp}
json.dump(res,open('../chatter_p5.json','w'),ensure_ascii=False,indent=1)
print(len(res))
