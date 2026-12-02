#!/usr/bin/env python3
"""開機畫面／語言包下載畫面自帶細表（程序組第二期 A 組）

ui/launch.gd、core/langpack.gd 喺語言表、語言包載入之前就要顯示字，所以各自帶一個細表 BOOT＝{繁中原句: {loc: 譯文}}。
本工具由語言表（tools/i18n/tables/<loc>.json＋index.json，即 build_tables.py 輸出、翻譯組譯文）生成細表，寫入兩個檔
「# <boot-table>」…「# </boot-table>」之間；同時輸出 report/charset_boot_<loc>.txt（build_fonts.py 做開機小字庫用）。
次序：build_tables.py → build_boot.py → build_fonts.py。
"""
import os, re, json, sys
HERE = os.path.dirname(os.path.abspath(__file__))
GODOT = os.path.abspath(os.path.join(HERE, '..', '..'))
TAB = os.path.join(HERE, 'tables'); REP = os.path.join(HERE, 'report')
FILES = [os.path.join(GODOT, 'ui', 'launch.gd'), os.path.join(GODOT, 'core', 'langpack.gd')]
LOCS = ['zh_Hans', 'en', 'ja', 'ko']
CALL = re.compile(r'_bt\("((?:[^"\\]|\\.)*)"')

def main():
    idx = json.load(open(os.path.join(TAB, 'index.json'), encoding='utf-8'))
    T = {l: json.load(open(os.path.join(TAB, l + '.json'), encoding='utf-8')) for l in LOCS}
    chars = {l: set() for l in LOCS}; miss = []
    for fp in FILES:
        src = open(fp, encoding='utf-8').read()
        strs = sorted(set(CALL.findall(src)))
        table = {}
        for z in strs:
            k = idx['zh'].get(z)
            m = {}
            for l in LOCS:
                v = T[l].get(k) if k else None
                if v: m[l] = v; chars[l].update(v)
                else: miss.append((os.path.basename(fp), l, z))
            table[z] = m
        body = 'const BOOT := ' + json.dumps(table, ensure_ascii=False, indent='\t', sort_keys=True).replace('\n', '\n' + ('\t' if 'launch' in fp else ''))
        ind = '\t' if 'launch' in fp else ''
        new = re.sub(r'(# <boot-table>\n).*?(\n\s*# </boot-table>)', lambda mm: mm.group(1) + ind + body + mm.group(2), src, flags=re.S)
        assert new != src or 'const BOOT' in src
        open(fp, 'w', encoding='utf-8').write(new)
        print('%s：%d 句' % (os.path.relpath(fp, GODOT), len(strs)))
    for l in LOCS:
        open(os.path.join(REP, 'charset_boot_%s.txt' % l), 'w', encoding='utf-8').write(''.join(sorted(chars[l])))
    for f, l, z in miss: print('  缺譯 %s %s %s' % (f, l, z))

if __name__ == '__main__':
    main()
