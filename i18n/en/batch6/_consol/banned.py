import re,sys
from corpus import *
zh,tr,files,meta=load()
B=['Gates of Hell','Yellow Springs','Yin-Yang Customs Office',"CEO's Office",'Untimely Death Crossroads','blessed','blessing','My man','Mr. Ox-Head','worker ghost','the Brain','the seventh night','Pallbearer','weak at the knees','Seventh Grade','tiffin carrier','Collected at First Sight','Uncle Tang','shoe-shiner','old security guard','Ah Fat\\b','Michelin','Ho ho ho','Chirrup','Chirp-chirp','driving test','queue','docket','two cents','red envelope','shichen','Inky','Blackie','Whitey','Young man','News Network','Ghost Story Hotline','Spooky Hotline','\\bbro\\b','\\bBro\\b','bonnet','\\bloo\\b','set square','\\bsweets\\b','\\brota\\b','lost property','plant room','rubbish','colour','favour','honour','harbour','neighbour','behaviour','centre','theatre','metre','litre','grey','tyre','pyjama','mum\\b','\\bMum\\b','cheque','jewellery','travell','cancell','labour','armour','flavour','realise','organise','apologise','recognise','\\bwhilst\\b','\\bamongst\\b','knocked up','Big Brother','lunchbox','Hawker Centre','Fear Gain','\\bflat\\b','garbage','petrol','lorry','mobile phone','holiday','fortnight','\\bqueue','takeaway','trainers','postcode','car park']
pat=[(b,re.compile(b if '\\' in b else re.escape(b))) for b in B]
scope=sys.argv[1] if len(sys.argv)>1 else 'b5'
for n,d in tr.items():
    if not n.startswith(scope): continue
    for k,v in d.items():
        for b,p in pat:
            if p.search(v): print(b,'|',n,k,'|',zh.get(k,k)[:50],'=>',v[:160])
