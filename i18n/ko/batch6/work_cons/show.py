import sys,json
R='/home/claude/ghost-battles/i18n'
for a in sys.argv[1:]:
    p,i=a.split('#'); p=int(p); i=int(i)
    e=json.load(open(f'{R}/batch6/in_{p}.json'))[i]
    ko=json.load(open(f'{R}/ko/batch6/ui_p{p}.json'))[e['key']]
    print(f'== p{p}#{i} {e["key"]} {e["flags"]} spk={e["speaker"]}\n zh={e["zh"]!r}\n yue={e["yue"]!r}\n ko={ko!r}')
    for r in e['refs'][:3]: print('   ',r['at'],r.get('ctx','')[:150])
