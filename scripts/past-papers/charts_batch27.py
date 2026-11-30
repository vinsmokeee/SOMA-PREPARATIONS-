"""Charts and figure-series pictures for PE batch 27 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b27-roads (road network 2020: 18,355.62 km; farm roads 61%, national highways 15%,
dzongkhag roads 11%, others 13%; Royal Government of Bhutan national report to the UN, 2022) and b27-crops (2023
production: paddy 40,804 t, potato 37,749 t; NSB Integrated Agriculture and Livestock Census 2023; Business Bhutan)
with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch27.py <out dir>"""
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


def roads():  # REAL: RGoB national report on the Vienna Programme of Action (UN-OHRLLS, 2022), 2020 figures
    lab, v = ["Farm roads 61%", "National highways 15%", "Dzongkhag roads 11%", "Other roads 13%"], [61, 15, 11, 13]
    fig, ax = plt.subplots(figsize=(6.8, 4.5))
    ax.pie(v, labels=lab, colors=[GREEN, BLUE, GOLD, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Bhutan's Road Network, 2020 (total 18,355.62 km)", fontweight="bold")
    save(fig, "b27-roads", "Source: Royal Government of Bhutan, national report to the UN (2022)")


def crops():  # REAL: NSB IALC 2023; Business Bhutan
    k, v = ["Paddy (rice)", "Potato"], [40804, 37749]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(k, v, color=[GOLD, GREY], width=.5); ax.bar_label(r, labels=[f"{x:,} t" for x in v])
    ax.set_ylim(0, 48000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Tonnes", fontweight="bold")
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Production of Two Crops in Bhutan, 2023", fontweight="bold")
    save(fig, "b27-crops", "Source: National Statistics Bureau, Agriculture and Livestock Census 2023; Business Bhutan")


def library():
    w, v = ["Week 1", "Week 2", "Week 3", "Week 4", "Week 5", "Week 6"], [50, 65, 40, 80, 70, 85]
    fig, ax = plt.subplots(figsize=(7.5, 4.3)); ax.plot(w, v, marker="o", color=RED, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}", (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 100); ax.grid(alpha=.4); ax.set_ylabel("Books borrowed", fontweight="bold")
    ax.set_title("Books Borrowed from a School Library", fontweight="bold"); save(fig, "b27-library")


def wheel():
    import math
    vals = [3, 4, 2, 7, 6, None]
    fig, ax = plt.subplots(figsize=(4.2, 4)); ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1.3, 1.3); ax.set_aspect("equal"); ax.axis("off")
    ax.add_patch(Circle((0, 0), 1, fill=False, linewidth=2))
    for i, val in enumerate(vals):
        a = math.radians(90 - 60 * i)
        ax.plot([0, math.cos(a + math.radians(30))], [0, math.sin(a + math.radians(30))], color="black", linewidth=1.5)
        ax.text(.6 * math.cos(a), .6 * math.sin(a), "?" if val is None else str(val), ha="center", va="center", fontsize=18, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Numbers opposite each other follow the same rule.", fontweight="bold", fontsize=9); save(fig, "b27-wheel")


def doubling():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.6))
    layout = {1: (1, 1), 2: (1, 2), 4: (2, 2), 8: (2, 4)}
    for k, ax in enumerate(axs):
        ax.set_xlim(-.6, 4.6); ax.set_ylim(-.6, 2.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2, 1, "?", ha="center", va="center", fontsize=28, fontweight="bold"); continue
        n = 2 ** k; r, c = layout[n]
        for i in range(r):
            for j in range(c):
                ax.add_patch(Circle((j + (4 - c) / 2, i + (2 - r) / 2 + .5), .3, color=BLUE))
    fig.suptitle("How many dots will Figure 5 have?", fontweight="bold"); save(fig, "b27-doubling")


for f in (roads, crops, library, wheel, doubling):
    f()
