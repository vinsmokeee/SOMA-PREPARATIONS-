# Crop TAT 2012/2011 figures (boxes in inches) into public/papers/me/bed3-<year>-<name>.png
# Usage: python3 bed3_crop_tat_2011_2012.py <dir holding TAT_2012.pdf and TAT_2011.pdf> <work dir>
import subprocess, os, sys
from PIL import Image
PDF, WORK = sys.argv[1], sys.argv[2]
OUT = os.path.join(os.path.dirname(__file__), "..", "..", "..", "..", "public", "papers", "me")
DPI = 200
JOBS = {
 2012: {5: {"_seq": (1.0, 7.9, 7.5, 9.35)},
        6: {"_seqopts": (1.3, 0.75, 7.8, 3.3), "triangles": (1.0, 3.9, 6.5, 5.0)},
        7: {"shapes": (1.6, 1.25, 7.35, 2.95)},
        10: {"library-pie": (1.6, 4.3, 7.15, 7.6)},
        11: {"teacher-bar": (1.5, 2.1, 7.6, 5.4)},
        12: {"fruit-pie": (1.45, 1.45, 7.25, 4.65)},
        13: {"village-bar": (1.0, 3.1, 6.05, 6.36)},
        14: {"telecom-line": (1.0, 5.1, 8.25, 8.6)}},
 2011: {5: {"glasses": (1.95, 1.2, 6.45, 2.42)},
        10: {"smiley-pictogram": (1.1, 0.95, 6.0, 2.8), "cube-steps": (2.15, 6.25, 4.15, 7.85)},
        11: {"college-pie": (1.4, 0.75, 6.95, 4.7)},
        12: {"youth-convention": (1.0, 1.1, 6.8, 4.3)},
        14: {"girls-line": (1.3, 1.6, 7.55, 4.33)},
        15: {"number-lines": (1.4, 0.88, 4.42, 2.7), "drinks-bar": (1.35, 4.38, 6.5, 7.45)},
        16: {"price-graphs": (1.25, 3.05, 5.3, 3.85)},
        17: {"houses-pictogram": (2.2, 6.05, 4.67, 7.77)},
        18: {"bank-bar": (1.1, 1.05, 6.3, 3.42)},
        19: {"temperature-line": (1.3, 1.1, 7.3, 4.1)},
        20: {"staff-pie": (2.1, 0.85, 5.3, 2.95), "membership-bar": (2.08, 5.03, 5.46, 8.1)},
        21: {"dot-triangles": (2.55, 3.88, 6.0, 5.2)}},
}
os.makedirs(WORK, exist_ok=True)
for year, pages in JOBS.items():
    for p, crops in pages.items():
        base = os.path.join(WORK, f"p{year}")
        subprocess.run(["pdftoppm", "-r", str(DPI), "-png", "-f", str(p), "-l", str(p), os.path.join(PDF, f"TAT_{year}.pdf"), base], check=True)
        f = [x for x in os.listdir(WORK) if x.startswith(f"p{year}-") and int(x.split('-')[1].split('.')[0]) == p][0]
        im = Image.open(os.path.join(WORK, f)).convert("RGB")
        for name, box in crops.items():
            c = im.crop(tuple(int(v * DPI) for v in box))
            if name.startswith("_"):
                c.save(os.path.join(WORK, f"{year}{name}.png"))
                continue
            if name == "dot-triangles":  # blank out the end of the question line that runs into the box
                c.paste((255, 255, 255), (0, 0, int(1.2 * DPI), int(0.2 * DPI)))
            out = os.path.join(OUT, f"bed3-{year}-{name}.png")
            c.save(out, optimize=True)
            print(out, os.path.getsize(out))
# 2012 Q16: question row stacked above the four option figures
a = Image.open(os.path.join(WORK, "2012_seq.png")); b = Image.open(os.path.join(WORK, "2012_seqopts.png"))
w = max(a.width, b.width); s = Image.new("RGB", (w, a.height + b.height + 20), "white")
s.paste(a, (0, 0)); s.paste(b, (0, a.height + 20))
out = os.path.join(OUT, "bed3-2012-dot-sequence.png"); s.save(out, optimize=True); print(out, os.path.getsize(out))
