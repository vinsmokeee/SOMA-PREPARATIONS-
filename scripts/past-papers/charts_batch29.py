"""Charts and figure-series pictures for PE batch 29 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b29-nc (National Council election 2023 turnout 54.64%; Election Commission of
Bhutan) and b29-sdf (Sustainable Development Fee revenue Q3 2024 USD 4.70 m, Q4 2024 USD 12.10 m; NSB Socio-Economic
Indicators, from the Department of Tourism) with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch29.py <out dir>"""
import sys
import matplotlib
import matplotlib.ticker
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle, Wedge, Circle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def nc():  # REAL: ECB, Declaration of NC 2023 results
    lab, v = ["Voted 54.64%", "Did not vote 45.36%"], [54.64, 45.36]
    fig, ax = plt.subplots(figsize=(6.6, 4.4))
    ax.pie(v, labels=lab, colors=[BLUE, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Voter Turnout, National Council Election 2023", fontweight="bold")
    save(fig, "b29-nc", "Source: Election Commission of Bhutan, National Council Elections 2023 results")


def sdf():  # REAL: NSB Socio-Economic Indicators Q4 2024 (Department of Tourism estimates)
    k, v = ["Q3 2024", "Q4 2024"], [4.70, 12.10]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(k, v, color=[GREY, GREEN], width=.5); ax.bar_label(r, labels=[f"USD {x:.2f} m" for x in v])
    ax.set_ylim(0, 14); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("USD million", fontweight="bold")
    ax.set_title("Revenue from the Sustainable Development Fee (SDF)", fontweight="bold")
    save(fig, "b29-sdf", "Source: National Statistics Bureau, Socio-Economic Indicators Q4 2024 (Department of Tourism)")


def shops():
    m = ["Jan", "Feb", "Mar", "Apr", "May"]; a, b = [20, 25, 30, 35, 40], [40, 35, 35, 30, 25]
    fig, ax = plt.subplots(figsize=(7.5, 4.3))
    ax.plot(m, a, marker="o", color=BLUE, linewidth=2, label="Shop A"); ax.plot(m, b, marker="s", color=RED, linewidth=2, label="Shop B")
    for i in range(5):
        up = a[i] > b[i]
        ax.annotate(f"{a[i]}", (i, a[i]), textcoords="offset points", xytext=(0, 8 if up else -15), ha="center", color=BLUE)
        ax.annotate(f"{b[i]}", (i, b[i]), textcoords="offset points", xytext=(0, -15 if up else 8), ha="center", color=RED)
    ax.set_ylim(0, 50); ax.grid(alpha=.4); ax.legend(loc="lower right"); ax.set_ylabel("Bicycles sold", fontweight="bold")
    ax.set_title("Bicycles Sold by Two Shops", fontweight="bold"); save(fig, "b29-shops")


def colgrid():
    rows = [[8, 6, 3], [5, 9, None], [7, 5, 9]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Every column has the same total.", fontweight="bold", fontsize=10); save(fig, "b29-colgrid")


def lines():
    import math, itertools
    fig, axs = plt.subplots(1, 4, figsize=(9, 2.8))
    for k, ax in enumerate(axs):
        n = k + 2
        ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1.3, 1.3); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        pts = [(math.cos(math.radians(90 + 360 * i / n)), math.sin(math.radians(90 + 360 * i / n))) for i in range(n)]
        if k < 3:
            for p, q in itertools.combinations(pts, 2):
                ax.plot([p[0], q[0]], [p[1], q[1]], color="black", linewidth=1.5)
        else:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=26, fontweight="bold")
        for x, y in pts:
            ax.add_patch(Circle((x, y), .1, color=RED))
    fig.suptitle("Every pair of dots is joined by a line. How many lines will Figure 4 have?", fontweight="bold", fontsize=10); save(fig, "b29-lines")


for f in (nc, sdf, shops, colgrid, lines):
    f()
