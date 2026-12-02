# 用各 part 譯者 build 腳本（複製、改輸出路徑到 /tmp）由工作檔重建，同現行 ui_pN.json 比對：確保工作檔同成品一致（唔會覆蓋成品）
import json,re,subprocess,sys,os
W='/home/claude/ghost-battles/i18n/ja/batch6/'
S={1:'work_p1/build_check.py',2:'work_p2/build_check.py',3:'work_p3/build_check.py',4:'work_p4/build.py',5:'work_p5/build_check.py',6:'work_p6/build_check.py'}
bad=0
for p,s in S.items():
    src=open(W+s,encoding='utf-8').read()
    out='/tmp/cons/out_p%d.json'%p
    if os.path.exists(out): os.remove(out)
    src2=re.sub(r"[A-Z]+\+'ja/batch6/ui_p%d\.json'"%p,repr(out),src)
    src2=re.sub(r"OUT='[^']*'","OUT=%r"%out,src2)
    assert src2!=src
    assert 'ui_p%d.json'%p not in src2.replace('ui_p%d.json_'%p,''), p
    fn='/tmp/cons/b%d.py'%p; open(fn,'w').write(src2)
    args=['python3',fn]+(['--write'] if p in(2,3) else [])+(['-w'] if p==1 else [])
    r=subprocess.run(args,cwd=os.path.dirname(W+s),capture_output=True,text=True)
    if not os.path.exists(out): print('P%d 無輸出'%p,r.stdout[-500:],r.stderr[-500:]); bad+=1; continue
    a=json.load(open(out)); b=json.load(open(W+'ui_p%d.json'%p))
    diff=[k for k in set(a)|set(b) if a.get(k)!=b.get(k)]
    print('P%d rebuild vs json: %d 差異'%(p,len(diff)))
    for k in diff[:8]: print('   ',k,repr(a.get(k))[:80],'|',repr(b.get(k))[:80])
    bad+=len(diff)
print('TOTAL DIFF',bad)
