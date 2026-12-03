# Crop TAT 2015/2014 figures (boxes in inches) into public/papers/me/bed3-<year>-<name>.png
import subprocess, os, sys
from PIL import Image
B = "/tmp/claude-0/-home-user/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/bed_r2"
OUT = "/home/user/SOMA-PREPARATIONS-/public/papers/me"
DPI = 200
JOBS = {
 2015: {6: {"wheel": (1.45, 3.6, 3.85, 5.05)},
        7: {"absentees": (1.4, 1.1, 5.75, 3.35), "voters": (1.4, 5.17, 5.58, 7.15)},
        8: {"cosmetics-bar": (1.5, 3.72, 7.7, 6.7)},
        9: {"qualified-line": (1.0, 6.1, 4.85, 8.5)},
        10: {"sports-pie": (0.95, 7.35, 3.95, 8.84)},
        14: {"two-circles": (1.6, 3.35, 4.35, 4.8), "circle-line": (4.65, 7.98, 7.42, 9.62)}},
 2014: {5: {"magazine-pie": (1.57, 2.53, 5.78, 5.63)},
        6: {"bhsec-bar": (1.39, 1.42, 7.37, 4.73)},
        7: {"teacher-age": (1.57, 1.28, 6.63, 4.32)},
        8: {"periods-line": (1.57, 1.28, 6.93, 4.04)},
        10: {"parent-occupation": (1.57, 1.34, 7.45, 4.97)},
        13: {"odd-figure": (1.3, 8.2, 6.95, 9.65)},
        14: {"venn": (1.22, 3.25, 6.93, 7.1)}},
}
tmp = os.path.join(B, "tatwork", "pages"); os.makedirs(tmp, exist_ok=True)
for year, pages in JOBS.items():
    for p, crops in pages.items():
        base = os.path.join(tmp, f"p{year}")
        subprocess.run(["pdftoppm", "-r", str(DPI), "-png", "-f", str(p), "-l", str(p), os.path.join(B, "pdf", f"TAT_{year}.pdf"), base], check=True)
        f = [x for x in os.listdir(tmp) if x.startswith(f"p{year}-") and int(x.split('-')[1].split('.')[0]) == p][0]
        im = Image.open(os.path.join(tmp, f)).convert("RGB")
        for name, (x0, y0, x1, y1) in crops.items():
            out = os.path.join(OUT, f"bed3-{year}-{name}.png")
            im.crop(tuple(int(v * DPI) for v in (x0, y0, x1, y1))).save(out, optimize=True)
            print(out, os.path.getsize(out))
