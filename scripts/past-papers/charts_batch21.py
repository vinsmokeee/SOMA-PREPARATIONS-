"""Charts and figure-series pictures for PE batch 21 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b21-plan (13th Five Year Plan outlay, current/capital; BBS, Business Bhutan,
UN DESA) and b21-gdppc (GDP per capita 2023/2024, NSB National Accounts Statistics 2025) with the source printed on the
chart. Everything else is illustrative.
Usage: python3 -I charts_batch21.py <out dir>"""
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


def plan():  # REAL: 13th FYP outlay Nu 512,283 million = current 267,283 + capital 245,000
    lab, v = ["Current\nNu. 267,283 million", "Capital\nNu. 245,000 million"], [267283, 245000]
    fig, ax = plt.subplots(figsize=(6.8, 4.6))
    ax.pie(v, labels=lab, colors=[BLUE, GOLD], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("13th Five Year Plan (2024-2029) Outlay: Nu. 512,283 Million", fontweight="bold")
    save(fig, "b21-plan", "Sources: BBS; Business Bhutan; UN DESA (13th Five Year Plan figures)")


def gdppc():  # REAL: NSB National Accounts Statistics 2025
    y, v = ["2023", "2024"], [323083, 360267]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(y, v, color=[GREY, GREEN], width=.5); ax.bar_label(r, labels=[f"Nu. {x:,}" for x in v])
    ax.set_ylim(0, 420000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Bhutan's GDP per Person (Nu., rounded)", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    save(fig, "b21-gdppc", "Source: National Statistics Bureau, National Accounts Statistics 2025")


def rice():
    m, v = ["January", "February", "March", "April", "May"], [120, 150, 90, 180, 160]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); r = ax.bar(m, v, color=BLUE, width=.6); ax.bar_label(r)
    ax.set_ylim(0, 210); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("Bags of Rice Sold by a Shop", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold"); save(fig, "b21-rice")


def triangles():
    from matplotlib.patches import Polygon
    data = [(2, 3, 4, "24"), (1, 5, 3, "15"), (2, 2, 5, "?")]
    fig, axs = plt.subplots(1, 3, figsize=(9, 3.2))
    for ax, (a, b, c, m) in zip(axs, data):
        ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1.1, 1.3); ax.set_aspect("equal"); ax.axis("off")
        ax.add_patch(Polygon([(0, 1), (-1, -.7), (1, -.7)], closed=True, fill=False, linewidth=2))
        ax.text(0, 1.12, str(a), ha="center", fontsize=16, fontweight="bold"); ax.text(-1.15, -.85, str(b), ha="center", fontsize=16, fontweight="bold")
        ax.text(1.15, -.85, str(c), ha="center", fontsize=16, fontweight="bold")
        ax.text(0, -.1, m, ha="center", va="center", fontsize=18, fontweight="bold", color=RED if m == "?" else "black")
    fig.suptitle("Find the missing number.", fontweight="bold"); save(fig, "b21-triangles")


def dotsq():
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.8))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.6, 4.6); ax.set_ylim(-.6, 4.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2, 2, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        for i in range(k + 1):
            for j in range(k + 1):
                ax.add_patch(Circle((i, j), .28, color="black"))
    fig.suptitle("How many dots will Figure 5 have?", fontweight="bold"); save(fig, "b21-dotsq")


for f in (plan, gdppc, rice, triangles, dotsq):
    f()
