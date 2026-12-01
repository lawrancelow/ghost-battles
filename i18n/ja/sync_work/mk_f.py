import json, re
B = '/home/claude/ghost-battles/i18n/'
ja = json.load(open(B + 'ja/batch2/quest.json', encoding='utf-8'))
src = json.load(open(B + 'batch2/in_quest.json', encoding='utf-8'))
q = json.load(open('/home/claude/wt/int/godot/data/quests.json', encoding='utf-8'))['recruit']

# 女主版阿福台詞（私＋平敘；二人称あなた）。key＝原 key，程序存成 key@f。
F = {
 # 窮鬼
 'quest.059e28f5b6': 'うちの村は、懐具合で人を判断しない。',
 'quest.681d790a1d': '貧乏なら、生きてた頃にもう経験済み。怖くない。',
 # 膽小鬼
 'quest.d635782d2b': 'あなた、幽霊でしょ。',
 # 冒失鬼
 'quest.dd9f340c40': 'ぶつかったの、これで三回目。',
 'quest.79ac6f1081': '……わかった。中華まん屋が人手不足なの。',
 # 煙鬼
 'quest.91fffd4966': 'だめ。',
 'quest.b4ffa2c93c': 'じゃあ今、私が言う。',
 # 酒鬼
 'quest.7c8fe03795': '飲まない。生きてた頃、付き合いで飲みすぎて胃から出血したから。',
 # 賭鬼
 'quest.79ad6a285d': '負け慣れてるの？',
 'quest.89eeea193d': '……採用。ただし倉庫の鍵は渡さない。',
 # 孤寒鬼
 'quest.28f64120ed': 'まかない付き、寮付き、給料なし。',
 'quest.5c5450262b': 'いらない。',
 'quest.ca942de3ac': 'いらない。',
 # 討債鬼
 'quest.5ec402de19': 'あなたに借金はないけど。',
 'quest.22132e2e94': 'うちの村で取り立てをやって。村の貸しは、全部桃まん。',
 # 吊死鬼
 'quest.01063ee3e4': '触らない。ただ聞きたいの。あなた、すごく疲れてない？',
 'quest.38d0e52049': 'うちの村には、もうあなたを追い詰める人はいない。ゆっくりでいい。',
 # 無頭鬼
 'quest.a14c82b1a5': '見えた。こっちを見てる。',
 'quest.4ffda8368b': '見えた。こっちを見てる。',
 # 倀鬼
 'quest.d603873cda': 'うちの村に親分はいない。',
 'quest.eed23f54e1': '自分の。行きたい所へ、自分を案内すればいい。',
 'quest.6bdf1388a1': '大丈夫。村に帰って、ゆっくり考えればいい。',
 'quest.4ca7e87004': '大丈夫。村に帰って、ゆっくり考えればいい。',
 # 鬼新娘
 'quest.d298af67bb': '結婚しに来たわけじゃない。',
 'quest.6ff630355a': 'うちの村。',
 # 白骨精
 'quest.c17f7a1b92': '見破れない。でもうちの村は、あなたが元々どんな姿かなんて気にしない。',
 # 山魈
 'quest.cc4d6f8a2a': '誰も鳴らしてない。',
 'quest.d1a0d9753f': 'うちの村では正月に爆竹を鳴らさない。代わりに鍋を囲む。',
 # 夜叉
 'quest.95d1bfdbfc': '私。',
 'quest.73b24e6145': 'どのくらい見張ってたの？',
 'quest.0d5a3b62e2': '今、私が言う。上がって。村に帰って夜番をして。交代制だから。',
 # 旱魃
 'quest.599d5ae566': 'あなたが通った所は、どこも干上がってる。',
 # Pelesit
 'quest.4ebfddb959': 'うちの村は夜とても静か。歌うにはちょうどいい。',
 # Polong
 'quest.6e74001d5c': '出てきていいんだよ。',
 'quest.0507b68504': 'じゃあ瓶ごと村に連れて帰る。出たくなったら出ればいい。',
 'quest.09f71cef36': 'うちの村では桃まんをあげる。',
 # Jenglot
 'quest.683f281c65': '触らない。でも髪が地面を引きずってる。つまずくよ。',
 # Hantu Galah
 'quest.05fe7239dd': '（見上げて）……高い。',
 'quest.3b6b40585f': 'うちの村のお化け屋敷には屋根がない。',
 # Hantu Jerangkung
 'quest.690c51d5b0': 'よく骨が外れるの？',
 # Orang Bunian（[4] で「どこにいる」と引用されるので語形を合わせる）
 'quest.e6d99ad1a9': 'どこにいる？',
 'quest.08989312ad': 'どうして声をかけなかったの？',
 # Hantu Raya
 'quest.7443eeae5a': 'あなたの主人は？',
 'quest.a2afabeb78': 'うちの村に主人はいない。いるのは同僚だけ。',
 'quest.a9558d75eb': '休んで。',
 # Genderuwo
 'quest.05d95b3412': '村に戻ったら、ひと房弁償する。',
 # Phi Am
 'quest.4dd9ad74b2': '一晩中人の胸に座ってたら、その人はどうやって寝るの？',
 'quest.9315c2aa1a': '……うちの村には椅子がある。',
 # Churel
 'quest.0bf12cbf43': 'あなたの足、どうして逆向きなの？',
 'quest.3d027da138': 'だったら逆方向に歩けば、家に着くはずでしょ？',
 # Tikbalang
 'quest.e2757cb5c4': 'しょっちゅう人を迷わせてるの？',
 'quest.6dc6a3e02a': '村に戻ったら、ゆっくり歩くのを教えてあげる。',
 # Mae Nak
 'quest.1cc0a3d99e': 'あの人は、とっくに仕事を上がったよ。',
 'quest.7e1bc3794e': 'あの人は、とっくに仕事を上がったよ。',
 'quest.1bde0918e1': 'わからない。でもうちの村では、みんな仕事が終わったらご飯を食べに帰ってくる。',
 # Aswang
 'quest.021aa269f5': 'あの世に昼はない。',
 # Vetala（fem.json：公司茶水間→宿舍廚房）
 'quest.ee1f124a6a': '水。',
 'quest.4161906d93': '生きてた頃の、寮のキッチンの台ふきん。',
 # Banshee
 'quest.bb160d6a3c': 'あなたが叫ぶと、人が死ぬの？',
 'quest.30a821af4e': 'うちの村は全員死んでる。叫んでも叫ばなくても同じ。',
 # 唐傘妖
 'quest.bf2f5a697c': '誰かに捨てられたの？',
 'quest.ee08317ab4': '誰かに捨てられたの？',
 'quest.c50b431ce3': 'わかった。訂正、「忘れられた」。うちの村には傘立てがある。',
 # 提燈妖
 'quest.be98c2c361': '破れて、穴が開いてる。',
 'quest.8b85da68e4': 'うちの村は夜、真っ暗。',
 # 河童
 'quest.995f934fd0': 'もち米と桃まんならある。',
 # 無臉鬼
 'quest.150cb1b1ac': 'あなた、顔がないけど。',
 # 轆轤首
 'quest.54f0c58ec1': '首、どこまで伸びていったの？',
 'quest.f4cd0d2245': 'うちの村にはテレビがない。',
 # 裂口女
 'quest.676432ddff': '何人に聞いたの？',
 'quest.02272ced2f': '私の答え：あなたが答えたいように答えればいい。',
 # 雪女
 'quest.0a484f1e3b': '……寒い。',
 # 般若
 'quest.618cb73869': '何が欲しいの？',
 'quest.ef90ac75c0': '村でしばらく暮らして、自分が何を欲しいか思いついたら、また教えて。',
 # 餓者髑髏
 'quest.b4c10a17fa': '何人？',
 'quest.b56be1f928': 'うちの村には場所がある。一人ひとりに居場所がある。',
 # 自拍跌死鬼
 'quest.f5d6868ee7': '何枚撮ったの？',
 'quest.fdf9fda02a': 'それでも撮るの？',
 'quest.14096052e0': 'それでも撮るの？',
 # 笑死鬼
 'quest.4d214855b7': 'どのくらい笑ってるの？',
 'quest.c05f8c77c1': 'そんなに面白かったの？',
 # 噎死鬼
 'quest.0cbf423dee': 'うちの村に白玉団子はない。',
 # 食物中毒鬼
 'quest.0ae9918dbf': 'ある。',
 'quest.ed689e1718': '中華まん屋のすぐ隣。',
 # 打機猝死鬼
 'quest.6f8d0b04a6': '自分が死んでるって、わかってる？',
 'quest.3088001254': 'うちの村にネカフェはない。',
 # 嚇死鬼
 'quest.e8846b3e7e': '私、幽霊なんだけど。',
 'quest.ddab1074d2': '……村に帰ったら、猫に肩へ飛び乗らないよう言っておく。',
 # 車禍鬼（[4] の引用も女主版あり）
 'quest.a201038c4a': 'あなたはもう……届けられないの。',
 'quest.6c5b99208a': 'うちの村に時間制限はない。ゆっくり行って。着くまででいい。',
 # 椰子砸死鬼
 'quest.4d63171bbc': 'かなり長いこと。',
 # 榴槤砸死鬼
 'quest.998b387d91': '……それで？',
 'quest.80e1a4cf72': 'うちの村にはドリアン会がある。',
 # 中暑鬼
 'quest.e3460bb4a6': '何の行列に並んで熱中症になったの？',
 'quest.2e8ad29d50': 'うちの村は並ばなくていい。',
 'quest.9eee866a2b': 'お腹が空いてる人から。',
 # 撐死鬼
 'quest.29c6ff03ec': 'もう何皿食べたの？',
 'quest.673e10954a': 'うちの村のご飯はタダ。だから元を取らなくていい。',
 'quest.82fb33b01d': 'いい。',
 # 蛇咬鬼
 'quest.5e62b5b342': 'どのくらい噛まれてるの？',
 'quest.e7ae744b9e': '……二人まとめて引き取る。',
 # 電死鬼
 'quest.0d6a000e95': '髪、まだ電気が通ってるの？',
 # 凍死鬼
 'quest.11603b9d93': 'サンダルに短パンで雪を見に行ったの？',
 'quest.96e83b6622': '村に帰ろう。暖炉がある。',
 # 雷劈鬼
 'quest.06b5fb2c0f': '山頂で金属の骨の傘を掲げて、写真を撮ったの？',
 'quest.37aafb555c': '……代償が大きすぎる。',
 # 大象踩扁鬼
 'quest.4b1b4496be': 'あなた……立てるの？',
 # 推磨鬼
 'quest.9302b771b7': 'うちの村ではそうはならない。あなたがやったことには、あなたの名前を書く。',
 # 被賣鬼（fem.json：被人賣了一輩子→分組報告每次都被組員出賣）
 'quest.20d841edd2': '私は陳大福。生きてた頃、グループ発表のたびにメンバーに売られてきた。それがどういう気持ちか、知ってる。',
 # 聻
 'quest.2c3763bdfc': '少しだけ。すごく薄い。',
 'quest.9fc8d35b05': '次の仕事は、うちの村でひと息つくこと。',
 'quest.a73c5cbd58': '入る。正社員。',
 # 前女友鬼
 'quest.7e2f6deaab': '……私は違う。',
 'quest.31bf25c183': '食べた。お母さんが燃やして届けてくれたお弁当。あなたは？',
 # 二房東
 'quest.39231e50a6': '一人。',
 'quest.3b4c044ed1': 'いらない。どの幽霊にも自分の一軒がある。',
 'quest.31545bbab2': '今から住めばいい。',
}

# 非阿福台詞但女主版要跟住改
OTHER = {
 # 車禍鬼引用阿福「ゆっくり行って」
 'quest.f2005cb843': '（ひび割れたヘルメットを脱ぐ）……ゆっくり行って、か。そんな言葉、ずいぶん聞いてなかったな。',
 # 前女友鬼：fem.json「你們男人」→「你們這些年輕人」
 'quest.8d59e94c21': 'あんたたち若い子って、みんな「へえ」としか返さない。',
}

# 小紙「坊ちゃま」→「お嬢さま」：程序本身會換，呢度照出一份，等 @f 自足
out = {}
afu_keys = []
xiaozhi = {}
for x in src:
    for r in x['refs']:
        m = re.match(r'data/quests.json:\.recruit\.(\w+)\[(\d+)\]\[1\]', r['at'])
        if not m: continue
        sp = q[m.group(1)][int(m.group(2))][0]
        if sp == '阿福': afu_keys.append(x['key'])
        if sp == '小紙' and '坊ちゃま' in ja[x['key']]:
            xiaozhi[x['key']] = ja[x['key']].replace('坊ちゃま', 'お嬢さま')
        break
afu_keys = list(dict.fromkeys(afu_keys))
missing = [k for k in afu_keys if k not in F]
extra = [k for k in F if k not in afu_keys]
assert not missing and not extra, (missing, extra)
for x in src:
    k = x['key']
    if k in F: out[k] = F[k]
    elif k in OTHER: out[k] = OTHER[k]
    elif k in xiaozhi: out[k] = xiaozhi[k]
json.dump(out, open(B + 'ja/batch2/quest_f.json', 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
same = [k for k in F if F[k] == ja[k]]
print('阿福', len(F), '其他', len(OTHER), '小紙', len(xiaozhi), '合計', len(out), '同男主版一樣', len(same))
