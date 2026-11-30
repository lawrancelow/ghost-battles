#!/bin/bash
# 舊存檔升級檢查：補丁 55 源碼跑 qaudit 產生存檔 → 整合版載入 → 比對
P=/home/claude/wt/p55/godot; G=/home/claude/wt/int2/godot; R=/tmp/int_upg.res; : > $R
cd $P && timeout 900 xvfb-run -a /opt/godot/Godot_v4.3-stable_linux.x86_64 --headless --path . --import >/dev/null 2>&1
bash /home/claude/setup/edtest.sh $P upg55 res://tools/tests/qaudit_test.gd play 1500 >> $R 2>&1
S=$(find /tmp/edt/upg55/x -name localStorage.json | head -1); echo "save55=$S" >> $R
rm -rf /tmp/upg_new; mkdir -p /tmp/upg_new; cp -r /tmp/edt/upg55/x /tmp/upg_new/x; cp "$S" /tmp/upg_before.json
echo '[["wait",6],["notitle"],["wait",25],["shot","/tmp/upg_new/after.png"],["wait",2],["quit"]]' > /tmp/upg_new/t.json
cd $G && setsid env XDG_DATA_HOME=/tmp/upg_new/x GB_UPDATE_URL=http://127.0.0.1:8799/none.json GB_TEST=/tmp/upg_new/t.json timeout 300 xvfb-run -a -s '-screen 0 450x975x24' /opt/godot/Godot_v4.3-stable_linux.x86_64 --path . --rendering-driver opengl3 > /tmp/upg_new/log 2>&1
echo "upg SE=$(grep -c 'SCRIPT ERROR' /tmp/upg_new/log)" >> $R
cp "$(find /tmp/upg_new/x -name localStorage.json | head -1)" /tmp/upg_after.json
python3 - >> $R <<'P'
import json
def L(p): return json.loads(json.load(open(p))['ghostBattles_v1'])
a=L('/tmp/upg_before.json'); b=L('/tmp/upg_after.json')
print('lv',a.get('lv'),b.get('lv'),'exp',a.get('exp'),b.get('exp'),'qi',a.get('qi'),b.get('qi'))
ra,rb=a.get('res',{}),b.get('res',{})
print('res diff',{k:(ra.get(k),rb.get(k)) for k in set(ra)|set(rb) if ra.get(k)!=rb.get(k)})
print('bld diff',{k:(a['bld'].get(k),b['bld'].get(k)) for k in set(a['bld'])|set(b['bld']) if a['bld'].get(k)!=b['bld'].get(k)})
print('ghosts',len(a.get('ghosts',[])),len(b.get('ghosts',[])),'cleared',len(a.get('cleared',[])) if hasattr(a.get('cleared'),'__len__') else a.get('cleared'),len(b.get('cleared',[])) if hasattr(b.get('cleared'),'__len__') else b.get('cleared'))
print('new keys',sorted(set(b)-set(a)),'lost keys',sorted(set(a)-set(b)))
print('rb',json.dumps(b.get('rb'),ensure_ascii=False)[:300]); print('kpi',json.dumps(b.get('kpi'),ensure_ascii=False)[:300]); print('ob',json.dumps(b.get('ob'),ensure_ascii=False)[:200])
P
echo UPGDONE >> $R
