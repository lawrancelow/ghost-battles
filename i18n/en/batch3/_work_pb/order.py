import json
p=json.load(open('plan.json'))
sc=p['scenes']
males=[s for s in sc if not s.endswith('_f')]
out=[]
for s in sc:
    base=s[:-2] if s.endswith('_f') else s
    if base not in out: out.append(base)
    if s.endswith('_f') and s not in out: out.append(s)
# ensure base exists listing even if only female in plan (base may not have new lines but show for context)
json.dump(out,open('order.json','w'))
print(len(out))
