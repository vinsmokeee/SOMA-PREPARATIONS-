"""ME Technical Paper I, BCSE 2020, batch 6 (Dzongkha comprehension) - the part of the 2020 paper that
me_technical1_2020.py left out. PDF sent by the founder (20 Nov 2026; exam held 25 February 2021).
Questions join the 2025 bank (pattern from me_technical1_2025.py); me_technical1_2020.py is NOT changed.

Dzongkha comprehension 2020 (passage on the 21st Century Economic Roadmap): ka 9, kha 3, ga 3 (15). Re-marked to the
latest layout (12 + 4 + 4 = 20), as was done for 2019, 2021 and 2022 (see FIT at the end). The translation (T1) is
already live in me_technical1_2020.py and is not repeated here.
How the text was read: the PDF's ToUnicode map lost the stacked letters, but the embedded Dzongkha font names each
glyph by its Unicode letters (e.g. uni0F600F72 = འི); the passage and questions were decoded from those glyph names
and checked line by line against 300 dpi page images (PDF pages 8-9). Compare with the RCSC PDF before publishing.

New MCQs (marked new) replace the three 2020 GK items left out as uncertain, same kinds:
  N7 for Q7 (Bhutan history: year of a reform under a Wangchuck king) - year the National Assembly (Tshogdu) began;
  N8 for Q8 (membership of an international grouping, "NOT a member") - G7 members;
  N10 for Q10 (Bhutan's parliament / constituencies by dzongkhag) - number of National Council members.
Repeats: none (no live stem, and no 2011/2010 module, has this passage or these items).
Answers and marking guides were written by Claude: please check before publishing. Word references from the DDC
Dzongkha-English Dictionary (2013), printed pages cited in the issues.
"""
import os, runpy
_base = runpy.run_path(os.path.join(os.path.dirname(__file__), "me_technical1_2025.py"))
PATTERN, RUBRIC = _base["PATTERN"], _base["RUBRIC"]
M, C = "mcq", "passage"

BATCH = "ME Paper I (Technical): BCSE 2020, batch 6 (Dzongkha comprehension)"
GROUP_TAG = "2020dz"
PAPER = "me-technical-1"
SUBJECT = "language-general-knowledge"
MIN_WORDS = 0
ADDS_TO_PAPER = True
SOURCE = {"title": "BCSE 2020 Main Examination, Technical category, Paper I (Language and GK)", "year": 2020,
          "url": "https://rcsc.gov.bt/technical-paper-1/"}
DZ = "Dzongkha: please have a fluent Dzongkha reader check it before publishing."
PDF = ("Real RCSC Dzongkha text: the PDF font lost the stacked letters; recovered from the embedded font's glyph names "
       "and checked against the page images - compare with the RCSC PDF.")
D1 = "me-technical-1-2020dz-dz"

DZP = """༉ དུས་རབས་ ༢༡ པའི་ དཔལ་འབྱོར་མདུན་ལམ་དེ་ དུས་ཡུན་ལོ་ངོ་ ༡༠ རྐྱངམ་གཅིག་གི་དོན་ལུ་མེན་པར་ མ་འོངས་ལོ་ངོ་ ༨༠ དེ་ཅིག་ཁྱབ་ཚུགསཔ་བཟོ་དགོཔ་ ཁག་ཆེ་ཟེར་ཨིན་པས། དེ་ཡང་སྤྱི་ཟླ་ ༧ པའི་ཚེས་ ༡༦ གི་ཉིན་མར་ རྒྱལ་ཡོངས་ཚོགས་ཁང་གི་ ཞལ་འཛོམས་ཁང་ནང་སྦེ་ རྒྱལ་ཡོངས་ཚོགས་འདུའི་ དངུལ་རྩིས་དང་དཔལ་འབྱོར་ཚོགས་ཆུང་དང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ལྷན་ཚོགས་ དེ་ལས་དཔལ་འབྱོར་ལས་བྱེད་ཚོགས་ཆུང་ཚུ་གི་བར་ན་ དུས་རབས་༢༡ པའི་དཔལ་འབྱོར་མདུན་ལམ་ ཟུང་ཕྱོགས་གྲོས་སྟོན་ཞལ་འཛོམས་ཅིག་ འགོ་འདྲེན་འཐབ་པའི་སྐབས་ གྲོས་བསྡུར་བྱུང་ནུག གྲོས་སྟོན་ཞལ་འཛོམས་གནང་པའི་སྐབས་ རྒྱལ་ཡོངས་ཚོགས་འདུའི་ དངུལ་རྩིས་དང་དཔལ་འབྱོར་ཚོགས་ཆུང་གི་འཐུས་མི་ ར་ལྡི་སག་སྟེང་གི་འཐུས་མི་ མཁས་དབང་པ་སངས་རྡོ་རྗེ་གིས་སླབ་མིའི་ནང་ འཆར་གཞིའི་གནས་ཡུན་དེ་ཡང་ ཉུང་མཐའ་ལོ་ངོ་ ༨༠ དེ་ཅིག་གི་དོན་ལུ་སྦེ་ བཞག་དགོ་པའི་ཁར་ དམིགས་དོན་དེ་ཡང་ འོང་འབབ་ཡར་སེང་གཏང་ནི་དང་ ལཱ་གཡོག་གི་གོ་སྐབས་བཟོ་ནི་ རྐྱངམ་གཅིག་ལུ་ གཞི་བཞག་པ་ཅིན་ རྒྱ་ཆུང་སུ་ཅིག་སྦེ་ མཐོངམ་མས་ཟེར་སླབ་ཅི།

དེ་དང་འཁྲིལ་འཆར་གཞི་དེ་ལུ་བརྟེན་ འབྲུག་རྒྱལ་ཁབ་འདི་ དཔལ་འབྱོར་ཆེ་བའི་རྒྱལ་ཁབ་ ༢ ཀྱི་བར་ན་ ས་ཁོངས་ཀྱི་ཟམ་ཅིག་སྦེ་ བཟོ་ཚུགས་པ་ཅིན་ཟེར་བའི་ རེ་བ་ཡང་བསྐྱེདཔ་མས་ཟེར་ མཁས་དབང་པ་སངས་རྡོ་རྗེ་གིས་སླབ་ཅི། སྐྱེངས་མཁར་ཝེ་རིང་ལའི་འཐུས་མི་ རིག་འཛིན་རྒྱ་མཚོ་གིས་འབད་བ་ཅིན་ ད་ལྟོ་ཚུད་དེ་ཡོད་མིའི་འཆར་གཞིའི་དམིགས་དོན་ འོང་འབབ་དང་ལཱ་གཡོག་གི་གོ་སྐབས་བཟོ་ནི་གཉིསཔོ་འདི་ ལེགས་ཤོམ་ཡོད་རུང་ དམིགས་དོན་དང་པ་དེ་ རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ་ཚུད་དགོཔ་ད་ རྒྱལ་ཁབ་སྲུང་སྐྱོབ་དང་ལྡན་པའི་བསྒང་ལས་ གཞན་མི་ཆ་ཤས་ཚུ་ རང་བཞིན་གྱིས་འབྱུང་ནི་ཨིན་མི་ལུ་བརྟེན་ཏེ་ཨིན་ཟེར་སླབ་ཅི།

ཁོ་གིས་འབད་བ་ཅིན་ རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ་ཟེར་བའི་སྐབས་ སྤྱིར་བཏང་མི་གི་ཧ་གོ་ཐངས་བཟུམ་སྦེ་ རྒྱལ་ཁབ་མཐའ་འཁོར་སྲུང་སྐྱོབ་ཀྱི་སྐོར་ལས་སླབ་མེན་པར་ དཔལ་འབྱོར་དང་མི་སྡེ་ དེ་ལས་དངུལ་འབྲེལ་གྱི་སྲུང་སྐྱོབ་ཚུ་གི་སྐོར་ལས་ སླབ་ཨིན་ཟེར་ཨིན་པས། དཔེ་འབད་བ་ཅིན་ ད་ལྟོ་ཀོ་ཝིཌ་-༡༩ གི་གནས་སྟངས་ནང་ ཕྱི་རྒྱལ་ལུ་ག་དེམ་ཅིག་རེ་དགོཔ་ཨིན་ན་ ང་བཅས་ཀྱི་ལེགས་ཤོམ་སྦེ་ཧ་གོ་ཚུགས་པས་ཟེར་ཨིན་མས།

དེ་གི་སྐབས་ལུ་ བཅའ་མར་གཏོགས་མི་དག་པ་ཅིག་གིས་ འཆར་གཞི་དེ་དང་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་གཉིས་ག་དེ་སྦེ་ བདེ་སྒྲིག་འགྱོ་དོ་ཡོད་ག་གི་སྐོར་ལས་ དྲི་བཀོད་འབད་ཡོདཔ་བཞིན་དུ་ ལས་བྱེད་ཚོགས་ཆུང་ཅིག་གི་འཐུས་མི་ཨིན་མི་ ཀུན་དགའ་ཚེ་རིང་གིས་ ད་ལྟོའི་དཔལ་འབྱོར་འཆར་གཞི་དེ་གིས་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་ལུ་ གནོད་པ་རྩ་ལས་ར་མི་འབྱུང་ཟེར་བའི་དོགས་སེལ་འབད་ཡི། ལས་བྱེད་ཚོགས་ཆུང་གཞན་ཅིག་གི་འཐུས་མི་ཨིན་མི་ ཌོག་ཊར་ཀརྨ་ཕུན་ཚོགས་ཀྱིས་འབད་བ་ཅིན་ དཔལ་འབྱོར་དེ་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ ཀ་ཆེན་གཅིག་ཡང་ཨིན་པའི་ཁར་ སྤྱིར་བཏང་མི་སྡེ་ནང་ དཔལ་འབྱོར་མེད་པ་ཅིན་ དགའ་སྐྱིད་འབྱུང་ཚུགས་པའི་ཐབས་གཞན་མེདཔ་ལས་ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་ལུ་ གནོད་དགོཔ་རྩ་ལས་ར་མེད་ཟེར་སླབ་ཅི། དུས་རབས་ ༢༡ པའི་དཔལ་འབྱོར་ལམ་སྟོན་འདི་ དུས་ཅི་ར་མཇུག་བསྡུཝ་སྦེ་བཟོ་ནི་དང་ འདི་གིས་ མ་འོངས་ལོ་ངོ་ ༡༠ གྱི་རིང་ རྒྱལ་ཁབ་ཀྱི་དཔལ་འབྱོར་གོང་འཕེལ་གྱི་ལས་སྣ་ཚུ་ལུ་ལམ་སྟོན་འབད་ནི་ཨིན་པས།།"""


def new(key, stem, opts, ans, exp, src):
    return dict(key=key, new=True, type=M, topic="General knowledge", stem=stem, opts=opts, ans=ans, exp=exp,
                issues=["New question (replaces 2020 GK %s, left out as uncertain). Source: %s" % (key[1:], src)])


Q = [
dict(key="D1", real=True, type=C, marks=9, topic="Dzongkha comprehension", issues=[DZ, PDF,
     "Items ༢ and ༤ are inferential/opinion items: accept any two sound points linked to the passage."], group=D1, pos=1, stem=DZP + """

ལྟག་གི་ཡིག་རྒྱུགས་ལྷག་ཞིན་ན་ དྲི་བ་ ཀ་ ཁ་ ག་ གསུམ་གྱི་ལན་བྲིས།

ཀ༽ འོག་གི་དྲི་བ་ཚུ་གི་ལན་བྲིས། (སྐུགས་ ༩)
༡ དུས་རབས་ ༢༡ པའི་ དཔལ་འབྱོར་མདུན་ལམ་དེ་ བཟོ་དགོ་པའི་དམིགས་ཡུལ་ག་ཅི་སྨོ? གནད་དོན་ ༢ བཀོད། (༢)
༢ དུས་རབས་ ༢༡ པའི་ དཔལ་འབྱོར་མདུན་ལམ་དེ་མེད་པ་ཅིན་ གདོང་ལེན་ག་དེ་སྦེ་ར་འབྱུང་ནི་མས? (༢)
༣ དཔལ་འབྱོར་མདུན་ལམ་གྱི་འཆར་གཞི་དེ་གིས་ གཞན་ག་ཅི་ལུ་གནོད་པ་མི་འབྱུང་ཟེར་ གསུང་གྲོས་བྱུང་ནུག་གོ? (༡)
༤ ཁྱོད་ཀྱིས་འབད་བ་ཅིན་ དུས་རབས་ ༢༡ པའི་ དཔལ་འབྱོར་མདུན་ལམ་དེ་ནང་ ག་ཅི་ར་ཚུད་དགོཔ་འདུག? གནད་དོན་ ༢ བཀོད། (༢)
༥ ཡིག་རྒྱུགས་དེ་ནང་ རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ་ཟེར་བའི་སྐབས་ ག་ཅིའི་སྲུང་སྐྱོབ་ལུ་ཧ་གོ་དགོཔ་ཨིན་པས? (༢)""",
     key_points=[("༡ དམིགས་ཡུལ་ ༢ - འོང་འབབ་ཡར་སེང་གཏང་ནི། ལཱ་གཡོག་གི་གོ་སྐབས་བཟོ་ནི། (ཡང་ན་ མ་འོངས་ལོ་ངོ་ ༡༠ གྱི་དཔལ་འབྱོར་གོང་འཕེལ་ལུ་ལམ་སྟོན་འབད་ནི། ལོ་ངོ་ ༨༠ གི་ཡུན་རིང་མཐོང་སྣང་། འབྲུག་འདི་ རྒྱལ་ཁབ་ཆེན་པོ་ ༢ གི་བར་ན་ ས་ཁོངས་ཀྱི་ཟམ་བཟོ་ནི།) (༡ རེ།)", 2),
                 ("༢ གདོང་ལེན་ ༢ - ཡུན་རིང་གི་ལམ་སྟོན་མེད་པར་ གོང་འཕེལ་ ཕྱོགས་མེད་འགྱོ་ནི། འོང་འབབ་དང་ལཱ་གཡོག་ཉུང་སུ། ཀོ་ཝིཌ་བཟུམ་གྱི་ཉེན་ཁ་ནང་ ཕྱི་རྒྱལ་ལུ་རེ་བའི་ཚད་མ་ཤེས་ནི། དཔལ་འབྱོར་ མི་སྡེ་ དངུལ་འབྲེལ་གྱི་སྲུང་སྐྱོབ་ ཉམས་ནི། (༡ རེ།)", 2),
                 ("༣ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་ལུ།", 1),
                 ("༤ རང་གི་བསམ་འཆར་ ༢ རྒྱུ་མཚན་དང་བཅས་ (དཔེར་ན་ རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ། བཟའ་འཐུང་རང་བཞེས། ན་གཞོན་ལུ་ལཱ་གཡོག། མཐའ་འཁོར་སྲུང་སྐྱོབ། རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས།) (༡ རེ།)", 2),
                 ("༥ རྒྱལ་ཁབ་མཐའ་འཁོར་ (ས་མཚམས་) གྱི་སྲུང་སྐྱོབ་མེན་པར་ དཔལ་འབྱོར་དང་ མི་སྡེ་ དེ་ལས་ དངུལ་འབྲེལ་གྱི་སྲུང་སྐྱོབ།", 2)],
     model="""༡ དཔལ་འབྱོར་མདུན་ལམ་དེ་ བཟོ་དགོ་པའི་དམིགས་ཡུལ་ཚུ་ འོང་འབབ་ཡར་སེང་གཏང་ནི་དང་ ལཱ་གཡོག་གི་གོ་སྐབས་བཟོ་ནི་ཨིན། དེ་མ་ཚད་ མ་འོངས་ལོ་ངོ་ ༡༠ གི་རིང་ རྒྱལ་ཁབ་ཀྱི་དཔལ་འབྱོར་གོང་འཕེལ་གྱི་ལས་སྣ་ཚུ་ལུ་ ལམ་སྟོན་འབད་ནི་ཨིན།
༢ མདུན་ལམ་དེ་མེད་པ་ཅིན་ རྒྱལ་ཁབ་ཀྱི་གོང་འཕེལ་འདི་ ཡུན་རིང་གི་དམིགས་ཡུལ་མེད་པར་ ཕྱོགས་མེད་འགྱོ་ནི་དང་ འོང་འབབ་དང་ལཱ་གཡོག་ ཡར་སེང་མི་འགྱོ་ནི། ཀོ་ཝིཌ་-༡༩ བཟུམ་གྱི་ཉེན་ཁ་བྱུང་པའི་སྐབས་ ཕྱི་རྒྱལ་ལུ་ ག་དེམ་ཅིག་རེ་དགོཔ་ཨིན་ན་ མ་ཤེས་པར་ དཔལ་འབྱོར་དང་ དངུལ་འབྲེལ་གྱི་སྲུང་སྐྱོབ་ ཉམས་ནིའི་ཉེན་ཁ་ཡོད།
༣ རྒྱལ་ཡོངས་དགའ་སྐྱིད་དཔལ་འཛོམས་ཀྱི་ལྟ་བ་ལུ་ གནོད་པ་མི་འབྱུང་ཟེར་ གསུང་གྲོས་བྱུང་ནུག
༤ ང་གིས་འབད་བ་ཅིན་ བཟའ་འཐུང་དང་ མཁོ་ཆས་ནང་ རང་བཞེས་ཚུགས་ནི་ (ཕྱི་རྒྱལ་ལུ་རེ་བ་ཉུང་སུ་བཟོ་ནི) དང་ ན་གཞོན་ཚུ་ལུ་ ལག་ཤེས་དང་ལཱ་གཡོག་གི་གོ་སྐབས་ ཚུད་དགོ། དེ་མ་ཚད་ མཐའ་འཁོར་ཉམས་སྲུང་ཡང་ ཚུད་དགོ།
༥ རྒྱལ་ཁབ་ཀྱི་སྲུང་སྐྱོབ་ཟེར་མི་འདི་ རྒྱལ་ཁབ་མཐའ་འཁོར་ (ས་མཚམས་) སྲུང་སྐྱོབ་ཀྱི་སྐོར་ལས་མེན་པར་ དཔལ་འབྱོར་དང་ མི་སྡེ་ དེ་ལས་ དངུལ་འབྲེལ་གྱི་སྲུང་སྐྱོབ་ལུ་ ཧ་གོ་དགོཔ་ཨིན།"""),
dict(key="D2", real=True, type=C, marks=3, topic="Dzongkha comprehension", issues=[DZ, PDF,
     "Word meanings checked in the DDC Dzongkha-English Dictionary (2013): མདུན་ལམ p.445; གྲོས་སྟོན p.126; གནས་ཡུན p.506; ལྟ་བ p.333; བདེ་སྒྲིག p.438; ཟུང་ཕྱོགས p.839 (ཟུང་ཕྱོགས་མཐུན་འབྲེལ = bilateral relation)."],
     group=D1, pos=2, stem="""ཁ༽ འོག་གི་མིང་ཚིག་ཚུ་གི་ རྗོད་ཚིག་བཟོ། (ཡིག་རྒྱུགས་ནང་ལས་ འདྲ་བཤུས་རྐྱབ་མི་ཆོག) (སྐུགས་ ༦x༠.༥=༣)
༡) མདུན་ལམ།  ༢) གྲོས་སྟོན།  ༣) གནས་ཡུན།  ༤) ལྟ་བ།  ༥) བདེ་སྒྲིག  ༦) ཟུང་ཕྱོགས།""",
     key_points=[("ཚིག་ ༦ ལུ་ རྗོད་ཚིག་ ཀྲིག་ཀྲི་ གོ་དོན་ངོ་མ་ཐོག་ ཡིག་རྒྱུགས་ནང་ལས་ མ་བཤུས་པར་ (ཚིག་རེ་ལུ་ ༠.༥)", 3)],
     model="""༡ ཨ་ལོ་ཚུ་གི་ མདུན་ལམ་ ལེགས་ཤོམ་ཡོང་ནིའི་དོན་ལུ་ ཤེས་ཡོན་ ལེགས་ཤོམ་སྦེ་ སྦྱང་དགོ།
༢ ལཱ་འགོ་མ་བཙུགས་པའི་ཧེ་མ་ རྒན་ཤོས་ཚུ་ལས་ གྲོས་སྟོན་ ཞུ་དགོ།
༣ རྒྱལ་ཡོངས་ཚོགས་འདུའི་འཐུས་མི་ཚུ་གི་ གནས་ཡུན་འདི་ ལོ་ངོ་ ༥ ཨིན།
༤ ནང་པའི་ལྟ་བ་ལུ་ ཡིད་ཆེས་ཡོད་མི་ཚུ་གིས་ སྲོག་ཆགས་ལུ་ གནོད་པ་མི་འབད།
༥ ཁྱིམ་ཚང་གཉིས་ཀྱི་བར་ན་ཡོད་པའི་ རྩོད་རྙོག་འདི་ བདེ་སྒྲིག་འབད་དེ་ མཇུག་བསྡུ་ཡི།
༦ འབྲུག་དང་ རྒྱ་གར་གཉིས་ཀྱི་བར་ན་ ཟུང་ཕྱོགས་མཐུན་འབྲེལ་ ལེགས་ཤོམ་ཡོད།"""),
dict(key="D3", real=True, type=C, marks=3, topic="Dzongkha comprehension", issues=[DZ, PDF,
     "Synonyms checked in the DDC Dzongkha-English Dictionary (2013): རེ་དོན p.927 (hope, expectation; = རེ་བ); གོ་བསྡུར p.111 and གྲོས་བསྡུར p.127 (discussion); འབབ་ཁུངས p.638 and འོང་འབབ p.862 (income); ཉུང་ཤོས and ཉུང་མཐའ p.291 (minimum); ཁག་ཆེ p.65 (important); ཡར་རྒྱས p.873 (development, progress; accept གོང་འཕེལ or ཡར་སེང p.876). A Dzongkha teacher should confirm the expected words."],
     group=D1, pos=3, stem="""ག༽ འོག་གི་མིང་ཚིག་ཚུ་གི་ རྣམ་གྲངས་ ཡིག་རྒྱུགས་ནང་ལས་འཚོལ་ཏེ་བྲིས། (སྐུགས་ ༦x༠.༥=༣)
༡) རེ་དོན།  ༢) གོ་བསྡུར།  ༣) འབབ་ཁུངས།  ༤) ཉུང་ཤོས།  ༥) གལ་ཆེ།  ༦) ཡར་རྒྱས།""",
     key_points=[("རེ་དོན → རེ་བ། གོ་བསྡུར → གྲོས་བསྡུར། འབབ་ཁུངས → འོང་འབབ། ཉུང་ཤོས → ཉུང་མཐའ། གལ་ཆེ → ཁག་ཆེ། ཡར་རྒྱས → གོང་འཕེལ / ཡར་སེང (ཚིག་རེ་ལུ་ ༠.༥)", 3)],
     model="རེ་དོན = རེ་བ། གོ་བསྡུར = གྲོས་བསྡུར། འབབ་ཁུངས = འོང་འབབ། ཉུང་ཤོས = ཉུང་མཐའ། གལ་ཆེ = ཁག་ཆེ། ཡར་རྒྱས = གོང་འཕེལ (ཡང་ན་ ཡར་སེང)"),
new("N7", "The National Assembly (Tshogdu) of Bhutan was established by His Majesty The Third King, Jigme Dorji Wangchuck, in the year",
    ["1949", "1953", "1959", "1968"], 1,
    "The Third King set up the National Assembly (Tshogdu) in 1953; its first session is dated 1953 by the Parliament of Bhutan.",
    "Parliament of Bhutan, History - https://parliament.bt/history ; Britannica, Tshogdu - https://www.britannica.com/topic/Tshogdu"),
new("N8", "Which one of the following countries is NOT a member of the G7 (Group of Seven)?",
    ["Canada", "Italy", "Japan", "China"], 3,
    "The G7 members are Canada, France, Germany, Italy, Japan, the United Kingdom and the United States (the EU also takes part). China is not a member.",
    "deutschland.de, Which countries make up the G7? - https://deutschland.de/en/g7-members-facts-and-figures ; FRED, Group of Seven - https://fred.stlouisfed.org/categories/32959"),
new("N10", "How many members does the National Council of Bhutan have under the Constitution?",
    ["20", "25", "47", "55"], 1,
    "The National Council has 25 members: one elected from each of the 20 dzongkhags and 5 eminent members nominated by the Druk Gyalpo (Constitution of Bhutan, Article 11). 47 is the number of National Assembly seats; 55 is the Assembly's maximum.",
    "Constitution of the Kingdom of Bhutan 2008, Article 11 - https://www.constituteproject.org/constitution/Bhutan_2008.html ; National Council of Bhutan, Composition and functions - https://nationalcouncil.bt/page/composition-and-functions"),
]

# ---- Founder rule (21 Nov 2026): older-year questions follow the marks of the LATEST paper (2025: Dzongkha
# comprehension 20, translation 15). The parts below are re-marked to fit; key points are scaled to match and the
# original marks are noted in the stem.
FIT = {'D1': 12, 'D2': 4, 'D3': 4}
for _q in Q:
    if _q["key"] in FIT:
        _old, _new = _q["marks"], FIT[_q["key"]]
        _kp = [(p, round(m * _new / _old * 2) / 2) for p, m in _q["key_points"]]
        _kp[0] = (_kp[0][0], _kp[0][1] + _new - sum(m for _, m in _kp))
        _q.update(marks=_new, key_points=_kp, stem=_q["stem"] + "\n\n(Marks: %s - set to the latest RCSC layout; the 2020 paper gave %s.)" % (_new, _old))
