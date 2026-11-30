"""Charts and figure-series pictures for PE batch 28 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b28-civil (civil service size 31 Dec 2023: 28,406; 31 Dec 2025: 30,159; RCSC
Civil Service Statistics 2023 and 2025) and b28-mobile (mobile subscribers: FY2020-21 762,975, FY2021-22 766,882,
FY2024-25 868,781; BICMA annual reports) with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch28.py <out dir>"""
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


def civil():  # REAL: RCSC Civil Service Statistics 2023, 2025
    y, v = ["31 Dec 2023", "31 Dec 2025"], [28406, 30159]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(y, v, color=[GREY, BLUE], width=.5); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 35000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Number of Civil Servants in Bhutan", fontweight="bold")
    save(fig, "b28-civil", "Source: Royal Civil Service Commission, Civil Service Statistics 2023 and 2025")


def mobile():  # REAL: BICMA annual reports
    y, v = ["2020-21", "2021-22", "2024-25"], [762975, 766882, 868781]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); ax.plot(y, v, marker="o", color=GREEN, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(700000, 920000); ax.grid(alpha=.4); ax.set_xlabel("Financial year (BICMA annual report)", fontweight="bold")
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Mobile Phone Subscribers in Bhutan", fontweight="bold")
    save(fig, "b28-mobile", "Source: Bhutan InfoComm and Media Authority (BICMA), annual reports")


def farm():
    lab, v = ["Paddy 35%", "Maize 25%", "Vegetables 20%", "Orchard 15%", "Fallow 5%"], [35, 25, 20, 15, 5]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[GOLD, GREEN, BLUE, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How a Farmer Uses 40 Acres of Land", fontweight="bold"); save(fig, "b28-farm")


def quad():
    data = [(2, 3, 4, "9"), (5, 1, 6, "12"), (3, 7, "?", "15")]
    fig, axs = plt.subplots(1, 3, figsize=(8, 2.9))
    for ax, (a, b, c, d) in zip(axs, data):
        ax.set_xlim(0, 2); ax.set_ylim(0, 2); ax.set_aspect("equal"); ax.axis("off")
        for (x, y, val) in [(0, 1, a), (1, 1, b), (0, 0, c), (1, 0, d)]:
            ax.add_patch(Rectangle((x, y), 1, 1, fill=False, linewidth=2))
            ax.text(x + .5, y + .5, str(val), ha="center", va="center", fontsize=18, fontweight="bold", color=RED if val == "?" else "black")
    fig.suptitle("The bottom-right number is found from the other three in the same way.", fontweight="bold", fontsize=10); save(fig, "b28-quad")


def pentagon():
    import math
    pos = [0, 2, 4, 1]; names = "ABCDE"
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.7))
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.4, 1.4); ax.set_ylim(-1.3, 1.4); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        pts = [(math.cos(math.radians(90 - 72 * i)), math.sin(math.radians(90 - 72 * i))) for i in range(5)]
        ax.plot([p[0] for p in pts + pts[:1]], [p[1] for p in pts + pts[:1]], color="black", linewidth=1.8)
        for i, (x, y) in enumerate(pts):
            ax.text(1.25 * x, 1.2 * y, names[i], ha="center", va="center", fontsize=10, fontweight="bold")
        x, y = pts[pos[k]]; ax.add_patch(Circle((x, y), .14, color=RED))
    fig.suptitle("At which corner will the dot be in Figure 5?", fontweight="bold"); save(fig, "b28-pentagon")


for f in (civil, mobile, farm, quad, pentagon):
    f()
