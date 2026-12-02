import json,sys
d=json.load(open('/home/claude/ghost-battles/i18n/batch6/in_6.json'))
a,b=int(sys.argv[1]),int(sys.argv[2])
for i,e in enumerate(d[a:b],a):
    fl=','.join(e['flags'])
    refs=e['refs'][:2]
    r=' | '.join(f"{x['at']}: {x['ctx'][:160]}" for x in refs)
    print(f"#{i} [{fl}] {e['zh']!r}  yue={e['yue']!r} sp={e['speaker']}\n    {r}")
