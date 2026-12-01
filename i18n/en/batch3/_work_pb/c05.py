import json
d = {
# 孤寒鬼
"story.1eb48626c6": "Ah Fook hands the goods over to Paper Fai. Brother Fai flicks the abacus twice: one Hell Money apiece.",
"story.90224b9d83": "(Off to the side, biting a Hell Money to check it's real) Count it right. Not one cent short.",
"story.f49d2a67f7": "Ding! Workplace translation: \"Please provide a quotation, in triplicate.\"",
"story.4639eedb6d": "No haggling!",
"story.db5ac22329": "I'm not haggling. I'm discussing a discount.",
"story.ee3b3aeef7": "The two of them go back and forth, line for line, until a bead pops right off Brother Fai's abacus.",
"story.671bb64b97": "...Fine, fine, fine! I'll throw in one more!",
"story.26dec2acbf": "(Turns to Ah Fook) Deal. Negotiation service fee: two Hell Money.",
"story.4a8b35a2be": "You got me one extra, and you're charging me two?",
"story.e35811646c": "The one I got back is yours. The service fee is mine. Two separate matters. Don't lump them together.",
"story.bd5cbc493c": "Net result: I'm down one.",
# 冒失鬼
"story.16f44fdd27": "Ah Fook has just cleared away a pile of junk, turns around—and there's another pile in the same spot.",
"story.bda2dc2a19": "Sorry! I didn't mean to! (Charges over with a tall stack of boxes, and trips again)",
"story.c1804e0bf2": "Ding! Workplace translation: \"Incident report number three, filed.\"",
"story.f5bb23043f": "The Underworld Moving Company sent me to make a delivery.",
"story.f6db10735c": "(Checks the slip) Young Master, the delivery address is the next village over.",
"story.6b0042c117": "Doesn't matter! The company KPI counts \"items delivered,\" not \"items delivered correctly.\"",
"story.81ec1b217a": "So how many have you delivered?",
"story.446484d7a5": "Four hundred this month. (Thinks) Correctly... counting this pile, zero.",
"story.a6ecbb48ae": "He hands Ah Fook a delivery receipt. In the \"Customer Feedback\" box, \"Very Satisfied\" is already ticked.",
"story.619779ffb7": "Just sign here. If you don't, I've already signed it for you.",
"story.668fd4705c": "(Checks the slip) Miss, the delivery address is the next village over.",
"story.5bbd7ff237": "So what's your misdelivery rate?",
# join: Poltergeist
"story.729d99024e": "Ich war's nicht! (German: It wasn't me!)",
"story.4dca1beb7d": "Every bowl, plate, chair, and paper doll in the village flies up into the air at once.",
"story.47249a3c84": "(In midair) ...He's really very sincere.",
# Dokkaebi
"story.97240b6dcd": "Geum nawara, ttukttak! (Korean: Gold, come out! Ta-dah!)",
"story.0091e48f3c": "Ta-dah—a stack of KPI reports appears on the ground.",
"story.b66146e80f": "...I've used this club in the Underworld too long. It doesn't make gold anymore.",
# Nuno
"story.7b1001c712": "Tabi tabi po. (Filipino: Excuse me, pardon me.)",
"story.07f8990ae4": "(Pokes his head out of the anthill) ...You know how to say it?",
"story.dd7439c598": "I've waited a hundred years to hear that. All right. I'm coming with you.",
"story.136d0ede3f": "Tabi tabi po. (Filipino: Excuse me, pardon me.) (Read it in a book)",
# Manananggal
"story.a0d4d8e4d9": "Teka, naiwan ko ang kalahati ko! (Filipino: Wait, I left my other half behind!)",
"story.8c96bbf0fd": "At the village entrance, a pair of legs stands by itself, waiting.",
"story.d0aa3808dd": "Her legs are very patient.",
# Nang Tani
"story.4adb567b1f": "Hio mai? (Thai: Hungry?)",
"story.f40cc591aa": "Every ghost in the village immediately sits down under the banana tree in a neat row.",
"story.9293a864de": "...I haven't cooked yet.",
# Bonceng
"story.8b70082e4d": "Tumpang, bang. (Malay: Give me a ride, big brother.)",
"story.5aff3eb685": "(Trudging, struggling) ...Why am I so heavy today?",
"story.2f0e2eb10c": "Young Master, you've picked up a passenger on your back.",
"story.5ba0f158ff": "Tumpang, dik. (Malay: Give me a ride, little sister.)",
"story.81383471fb": "Miss, you've picked up a passenger on your back.",
# Banaspati
"story.b87fc34f83": "Awas, panas! (Indonesian: Careful, it's hot!)",
"story.60f8ffc648": "A ball of fire walks into the village on its hands, both feet shooting flames at the sky. The whole village applauds.",
"story.18cf03302c": "...It's not a performance. That's just how I walk.",
# Harimau Jadian
"story.d915394a50": "Dah pukul lima. Aku balik dulu. (Malay: It's five o'clock. I'm heading home.)",
"story.8d59c36ba6": "The moment the clock hits five, he turns into a tiger.",
"story.f876a0a166": "(Tiger) ...Don't ask me to work overtime.",
}
json.dump(d, open(__file__.replace('.py','.json'),'w'), ensure_ascii=False, indent=1)
print(len(d))
