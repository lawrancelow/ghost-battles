import sys
exec(open('/home/claude/ghost-battles/i18n/ko/batch7/work/find_old.py').read().split("new=json.load")[0])
for pat in sys.argv[1:]:
    print('##',pat)
    for zz,vs in zh2ko.items():
        if pat in zz and len(zz)<80: print('   ',zz,'=>',vs[0])
