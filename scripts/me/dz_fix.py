"""Repair Dzongkha words damaged by the font of some RCSC PDFs, which drops a subjoined letter before the vowel O
(སློབ -> སོབ, རྫོང -> རོང, སྤྲོད -> སོད). Phrase-level fixes, most specific first. Also used on text that was copied
from such PDFs. The result must still be read by a fluent Dzongkha reader."""
import re

PHRASES = [
    # ambiguous syllables, decided by the words around them
    ("གནས་སོར", "གནས་སྤོར"), ("སོང་བརྡར", "སྦྱོང་བརྡར"), ("སོང་སྦྱོང", "སྦྱོང་བརྡར"),
    ("ཉོ་སོད", "ཉོ་སྤྱོད"), ("ཀུན་སོད", "ཀུན་སྤྱོད"), ("ཟ་སོད", "ཟ་སྤྱོད"), ("སོད་ལམ", "སྤྱོད་ལམ"),
    ("ངོ་སོད", "ངོ་སྤྲོད"), ("སོད་ལེན", "སྤྲོད་ལེན"), ("སོད་ཐངས", "སྤྲོད་ཐངས"), ("ཚང་སོད", "ཚང་སྤྲོད"),
    ("ཤེས་ཡོན་སོད", "ཤེས་ཡོན་སྤྲོད"), ("ལམ་སོལ་སོད", "ལམ་སྲོལ་སྤྲོད"), ("རྩིས་སོད", "རྩིས་སྤྲོད"),
    (") སོད་ཡོདཔ", ") སྤྲོད་ཡོདཔ"), (" སོད་དགོ", " སྤྲོད་དགོ"), ("ཕར་ཚུར་སོད", "ཕར་ཚུར་སྤྲོད"),
    ("སོད་གནས", "སྡོད་གནས"), ("ཁར་སོད", "ཁར་སྡོད"), ("ནང་སོད", "ནང་སྡོད"), (" སོད་དོ", " སྡོད་དོ"),
    ("བརྟེན་སོད", "བརྟེན་སྡོད"), ("སོད་སའི", "སྡོད་སའི"), ("མ་སོད་པར", "མ་སྡོད་པར"),
    ("སོས་ཕོར", "སྤོས་ཕོར"), ("དབང་སོ་ནིའི", "དབང་སྤོ་ནིའི"), ("ཁར་ སོ་ནིའི", "ཁར་ སྤོ་ནིའི"),
    ("སོ་བ་ཞན", "སྤྲོ་བ་ཞན"), ("ར་ཁམས", "རྩ་ཁམས"), ("ར་ཁྲིམས", "རྩ་ཁྲིམས"), ("ཁོའི་རར", "ཁོའི་རྩར"),
    ("ཟློ་རོགས", "ཟླ་རོགས"), ("ལྷོ་མོ", "ལྷ་མོ"), ("ཀུན་རོབ", "ཀུན་རྫོབ"), ("མང་འདས", "མྱང་འདས"),
    ("པ་རོ་", "སྤ་རོ་"), ("ས་རོ་ལུ", "སྤ་རོ་ལུ"), ("ས་རོ་ (", "སྤ་རོ་ ("), ("སྤསྤ་རོ", "སྤ་རོ"),
    ("འབྲི་རོམ", "འབྲི་རྩོམ"), ("གསལ་སོན", "གསལ་སྟོན"), ("གེ་གོག", "རྒེད་འོག"), ("སློབ་དོ་ཡོདཔ", "སྟོན་དོ་ཡོདཔ"),
    ("བ་ན་མེད་པའི་བ་མ", "བླ་ན་མེད་པའི་བླ་མ"), ("བ་ཆེན", "བླ་ཆེན"), ("ཤ་བངས", "ཤ་བླངས"), ("རྩུབ་མོས་སོས", "རྩུབ་མོས་སྤྱོས"),
    ("ཡབ་སས", "ཡབ་སྲས"), ("རོ་ཀྱོང", "རྡོ་སྐྱོང"), ("སྦྱང་གསུམ", "སྦྲང་རྩི་གསུམ"), ("སྲོལ་རྒྱུན།གོམས", "སྲོལ་རྒྱུན། གོམས"),
    ("སོད་འཇུག", "སྤྱོད་འཇུག"), ("སོང་ཉིད", "སྟོང་ཉིད"), ("སོང་པ་ཉིད", "སྟོང་པ་ཉིད"), ("འདོད་སོད", "འདོད་སྤྱོད"),
    ("སྡུག་སྔལ", "སྡུག་བསྔལ"), ("གསལ་པོར་ཁོད", "གསལ་པོར་བཀོད"), ("སོན་གྱི་ཆུ་འཛིན", "སྟོན་གྱི་ཆུ་འཛིན"), ("བསམ་བོ", "བསམ་བློ"),
    ("སློབ་སོང", "སློབ་སྦྱོང"), ("རོགས་པའི་སངས་རྒྱས་བོ", "རྫོགས་པའི་སངས་རྒྱས་བློ"), ("བསན་པ", "བསྟན་པ"), ("བསབ་བྱ", "བསླབ་བྱ"),
    ("བ་མའི་ལུང་བསན", "བླ་མའི་ལུང་བསྟན"), ("ལུང་བསན", "ལུང་བསྟན"), ("གནས་སངས", "གནས་སྟངས"), ("རྡུལ་རས", "རྡུལ་རྫས"),
    ("རས་དགུ", "རྫས་དགུ"), ("རས་བཅུ", "རྫས་བཅུ"), ("ཚུལ་ཁྲིམ་རྗེས", "ཚུལ་ཁྲིམས་རྗེས"),
    ("ཐོབ་སོད", "ཐོབ་སྤྱོད"), ("མཁོ་སོད", "མཁོ་སྤྲོད"), ("སར་སོད", "སར་སྡོད"), ("གནས་སོ་འོང", "གནས་སྤོ་འོང"),
    ("ཚོག ས", "ཚོགས"), ("གནོ ད", "གནོད"), ("རོག ས", "རོགས"), ("འོག མ", "འོགམ"), ("ཏོག ་ཏོ", "ཏོག་ཏོ"), ("སོ ད", "སོད"),
    ("བམས", "བྱམས"), ("སྔོན་བོན", "སྔོན་བྱོན"), ("བ་བ་སོད་ལམ", "བྱ་བ་སྤྱོད་ལམ"), ("བསམ་པ་དང་སོད་པ", "བསམ་པ་དང་སྤྱོད་པ"),
    ("བསམ་སོད", "བསམ་སྤྱོད"), ("ཏོ་སོད་ནི", "ཏོ་སྡོད་ནི"), ("དཔྱེ", "དཔེ"), ("ལག་གི་ཡིག་རྒྱུགས", "ལྟག་གི་ཡིག་རྒྱུགས"),
    ("རྒྱབ་སོར", "རྒྱབ་སྐྱོར"), ("ཡིག་སོར", "ཡིག་སྦྱོར"), ("གུའི་སོར", "གུའི་སྦྱོར"),
]
SYLLABLES = {"སོབ": "སློབ", "རོང": "རྫོང", "སོལ": "སྲོལ", "རོ་རྗེ": "རྡོ་རྗེ", "སོམ": "སྦོམ", "བསོམས": "བསྡོམས",
             "ཕོགས": "ཕྱོགས", "ཕག": "ཕྱག", "སོག": "སྲོག", "སོབས": "སྟོབས", "སོང་བརྡར": "སྦྱོང་བརྡར"}


def fix(text: str) -> str:
    text = re.sub(r"(?<![ཀ-ྼ])ས་སོང", "ས་སྟོང", text)  # blank space; not inside ཉམས་སོང
    for a, b in PHRASES:
        text = text.replace(a, b)
    for a, b in SYLLABLES.items():
        text = re.sub(r"(?<![ཀ-ྼ])" + a + r"(?![ཀ-ྼ])", b, text)
        text = re.sub(r"(?<![ཀ-ྼ])" + a + r"(?=[འིའུའོ]?[་།\s])", b, text)
    return text


if __name__ == "__main__":
    import sys
    print(fix(sys.stdin.read()), end="")


# Another RCSC font (Technical Paper I 2025) ADDS a subjoined YA before the vowel O: སོན -> སྱོན, ཐོབ -> ཐྱོབ.
# Remove it, except in syllables where the YA is real.
YA_KEEP = ("ཁྱོ", "མྱོ", "ཕྱོ", "བྱོ", "སྐྱོ", "འགྱོ", "དཔྱོ", "སྤྱོ", "སྦྱོ", "འབྱོ", "སྐྱོ", "ཀྱོ", "རྒྱོ", "དབྱོ", "སྒྱོ")


def fix_extra_ya(text: str) -> str:
    text = text.replace("ྱྱ", "ྱ")

    def one(m):
        syl = m.group(0)
        if "ྱོ" not in syl or any(k in syl for k in YA_KEEP):
            return syl
        return syl.replace("ྱོ", "ོ")
    return re.sub(r"[ཀ-ྼ]+", one, text)


def join_lines(text: str) -> str:
    """Join a PDF's wrapped lines into paragraphs (blank line = new paragraph). Tibetan lines join with no space."""
    out = []
    for para in re.split(r"\n\s*\n", text):
        lines = [l.strip() for l in para.split("\n") if l.strip()]
        acc = ""
        for l in lines:
            if not acc:
                acc = l
            elif re.match(r"[ༀ-࿿]", l) and re.search(r"[ༀ-࿿]$", acc):
                acc += l
            else:
                acc += " " + l
        if acc:
            out.append(re.sub(r"[ \t]{2,}", " ", acc))
    return "\n\n".join(out)


# Another RCSC font (Technical Paper I 2019) stores some stacked letters as private-use code points that pdftotext
# copies as-is (they show as empty boxes). Map the ones seen so far back to real letters; add more as they turn up.
PUA = {"": "སྟ", "": "དྲ", "": "སྡ", "": "བྱ"}


def fix_pua(text: str) -> str:
    for a, b in PUA.items():
        text = text.replace(a, b)
    return text


# Another RCSC font (Dzongkha category Paper I 2021) ADDS a subjoined TSA before the vowel O in most syllables
# (ལོ -> ལྩོ, ཐོག -> ཐྩོག). Remove it, except after RA where རྩ is real (རྩོམ, རྩོད). Run this BEFORE fix().
def fix_extra_tsa(text: str) -> str:
    return re.sub(r"(?<=[ཀ-ཬྐ-ྼ])(?<!ར)ྩ(?=ོ)", "", text)
