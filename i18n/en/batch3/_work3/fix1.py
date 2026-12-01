import json
F={
700:"Folk tradition calls the phosphorescent lights that float over graveyards at night \"ghost fire.\" Zhang Hua's Western Jin Bowuzhi: \"Where men and horses died in battle, their blood turns over the years into phosphorus.\"",
704:"Guo Pu's Eastern Jin Xuanzhongji: \"At fifty, a fox can change into a woman; at a hundred, a beautiful woman... at a thousand, it communes with Heaven and becomes a celestial fox.\" Pu Songling's Qing-dynasty Strange Tales from a Chinese Studio is also full of fox-spirit stories.",
732:"\"The Painted Skin,\" from Pu Songling's Qing-dynasty Strange Tales from a Chinese Studio: a blue-faced, fanged demon spreads a human skin on a couch, paints it with a colored brush, then puts it on and becomes a beautiful woman. This character's design is deliberately distinct from the boss's own \"Painted Skin\" short drama series.",
736:"\"Ame-onna,\" the Rain Woman, from Toriyama Sekien's Konjaku Hyakki Shui: a yokai who arrives with the rain. Wherever she goes, it pours.",
740:"Folk legends of snake spirits: a snake that cultivates long enough can take human form. The best known is Feng Menglong's Ming-dynasty story \"Madame White Is Kept Forever Under Leifeng Pagoda.\"",
748:"The phrase \"ti si gui\"—scapegoat, literally \"substitute-death ghost\"—comes from the folk legend of water ghosts seeking replacements: a drowned ghost must pull someone into the water as a substitute before it can be reborn. Ji Yun's Qing-dynasty Notes from the Thatched Cottage of Close Observation records many drowned ghosts seeking substitutes.",
760:"\"Hone-onna,\" the Bone Woman, from Toriyama Sekien's Konjaku Gazu Zoku Hyakki, drawn from the ghost story \"The Peony Lantern\": a woman who becomes a skeleton after death and visits her old lover every night carrying a peony lantern.",
802:"Underworld Onboarding Office · Take-a-Number Desk",
803:"Eight hundred years handing out numbered tickets in the Underworld lobby, and he still hasn't found the start of the line. Line-cutters get headbutted right out.",
944:"Any 2 together: deal +25% to Stealth, Clone and Reanimating enemies.",
959:"Any 2 paper offerings together: \"Afraid of Lamps (Fire)\" weakness halved; at the start of battle, the whole team gets a shield worth 8%.",
994:"Records of the Grand Historian, \"Treatise on the Celestial Offices\": \"By the sea, the vapor of the shen takes the shape of towers and terraces; on the open plains, vapor forms palaces.\" The ancients believed mirages at sea were breathed out by the shen (a giant clam), hence the Chinese word for mirage: \"sea market, clam tower.\"",
1002:"\"Nie Xiaoqian,\" from Pu Songling's Qing-dynasty Strange Tales from a Chinese Studio: the ghost Nie Xiaoqian is coerced by a demon into harming people, until the scholar Ning Caichen helps rebury her remains and she is finally set free.",
1010:"Gan Bao's Eastern Jin Soushenji, Book 12: the Wu general Zhu Huan had a maid whose head flew off every night after she fell asleep, using her ears as wings, and flew back just before dawn. Once, a blanket covered her neck, the head couldn't get back on, and she nearly died. The book says there was a \"head-dropping people\" in the south.",
1046:"\"Makura-gaeshi,\" the Pillow Flipper, painted in Toriyama Sekien's Gazu Hyakki Yagyo: a yokai that flips the pillow of a sleeping person at night or moves it to their feet. Old Japanese belief held that the soul leaves the body during sleep, and if the pillow is flipped, it can't find its way back.",
1058:"\"Jinmenken,\" the human-faced dog, a Japanese urban legend popular in 1989-1990: a dog with a human face that, when spotted in the street, says \"Hottoite kure\" (leave me alone).",
}
import glob,sys,json
F.update(json.load(open(sys.argv[1]))) if len(sys.argv)>1 else None
F={int(k):v for k,v in F.items()}
for p in sorted(glob.glob('c0*.tsv')):
    L=open(p).read().rstrip('\n').split('\n'); out=[]
    for l in L:
        i,t=l.split('\t',1)
        if int(i) in F: t=F[int(i)]
        out.append(i+'\t'+t)
    open(p,'w').write('\n'.join(out)+'\n')
