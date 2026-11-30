# 新工作区搭环境（11-30 22:4x 验证过，约 10 分钟）
1. Godot：`mkdir -p /opt/godot`，下载 github godotengine/godot 4.3-stable 的 linux.x86_64.zip 解压；export_templates.tpz 解压到 `~/.local/share/godot/export_templates/4.3.stable/`
2. 代码：`git clone --depth 1 --branch hotfix60 … /home/claude/wt/int`；`git clone --depth 1 --branch main … /home/claude/wt/main`；`ln -sfn int /home/claude/wt/int2`
3. 工具：`cp -r wt/int/godot/tools/devkit/* /home/claude/setup/`；`cp devkit/session_20261128/{edtest.sh,ed56.sh} /home/claude/setup/`；`cp devkit/session_20261128/gbslot.sh /home/claude/gbslot.sh`；再把本目录 prep.sh、mkpatch.sh、st.sh 覆盖到 /home/claude/setup/
4. 导入：`cd wt/int/godot && godot --headless --path . --import`（约 3 分钟，跑两次，第二次 0 错误）
5. 出补丁：`bash gbslot.sh bash setup/prep.sh <commit> /tmp/newNN 0.10.2` → `mkdir /tmp/patch_candNN && cp wt/main/godot-update/version.json /tmp/patch_candNN/` → `NEW=/tmp/newNN OUT=/tmp/patch_candNN bash setup/mkpatch.sh wt/int/godot/tools/devkit/base_0102 0.10.2 NN` → 自检 `NEW=/tmp/newNN PT=/tmp/vNN bash setup/st.sh`
6. 验证：重出 911647d 当 83，与线上 83 同大小 67959072、同 1026 档；只有 .godot 导入产物（ogg/字体/scn）内容不同，属正常。
