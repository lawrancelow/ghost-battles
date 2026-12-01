import json,sys,subprocess,io,contextlib,re
sys.argv=[sys.argv[0]]+sys.argv[1:]
start=int(sys.argv[1]); end=int(sys.argv[2])
import ctx
order=json.load(open('order.json'))
for s in order[start:end]:
    if s in ctx.sv['scenes']:
        g=ctx.sv['scenes'][s].get('gag')
        if g: print('  GAG:',g)
        ctx.show_scene(s)
