import json,glob,os
B='/home/claude/ghost-battles/i18n/ja/'
files=['batch1/names_ghost.json','batch1/names_item.json','batch2/quest.json']+sorted(glob.glob(B+'batch3/story_p*.json'))+[B+'batch3/story_rekey.json']+sorted(glob.glob(B+'batch4/chatter_p*.json'))+sorted(glob.glob(B+'batch5/data_p*.json'))+sorted(glob.glob(B+'batch6/ui_p*.json'))+['batch7/delta.json','batch8/dictkey.json']
TM={}
for f in files:
    p=f if f.startswith('/') else B+f
    for k,v in json.load(open(p)).items(): TM[k]=v
QF=json.load(open(B+'batch2/quest_f.json'))
