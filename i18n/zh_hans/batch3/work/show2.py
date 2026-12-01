import sys
exec(open('build.py').read())
a,b=int(sys.argv[1]),int(sys.argv[2])
for n in range(a,min(b,len(d))):
    i=d[n]; f=i['at'].split(':.')[1][:38]
    print(f"{n}|{i['sp']}|{out[n]}{'  ⟵'+i['zh'] if src[n]=='d' and sys.argv[3:] else ''}  ‹{f}›{'[LZ]' if src[n]=='lz' else ''}")
