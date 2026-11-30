"""Charts and figure-series pictures for PE batch 19 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b19-sex (2017 census males/females, NSB PHCB 2017) and b19-urban (urban share of
the population, censuses 2005 and 2017, NSB) with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch19.py <out dir>"""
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


def sex():  # REAL: NSB, Population and Housing Census of Bhutan 2017
    k, v = ["Male", "Female"], [380453, 346692]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(k, v, color=[BLUE, RED], width=.5); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 450000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Population of Bhutan by Sex, Census 2017 (total 727,145)", fontweight="bold")
    save(fig, "b19-sex", "Source: National Statistics Bureau, Population and Housing Census of Bhutan 2017")


def urban():  # REAL: NSB (PHCB 2005, 2017; NSB rural-urban migration brief)
    y, v = ["2005", "2017"], [30.9, 37.8]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(y, v, color=[GREY, GREEN], width=.5); ax.bar_label(r, labels=[f"{x}%" for x in v])
    ax.set_ylim(0, 50); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("% living in urban areas", fontweight="bold")
    ax.set_title("Share of Bhutan's Population Living in Urban Areas", fontweight="bold"); ax.set_xlabel("Census year", fontweight="bold")
    save(fig, "b19-urban", "Source: National Statistics Bureau, Population and Housing Census of Bhutan 2005 and 2017")


def grant():
    lab, v = ["Books 30%", "Repairs 25%", "Sports 20%", "Electricity 15%", "Events 10%"], [30, 25, 20, 15, 10]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[GREEN, BLUE, GOLD, GREY, RED], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How a School Spends its Annual Grant of Nu. 8 Lakh", fontweight="bold"); save(fig, "b19-grant")


def temp():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [3, 6, 11, 14, 17, 21]
    fig, ax = plt.subplots(figsize=(7.5, 4.3)); ax.plot(m, v, marker="o", color=RED, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}", (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 25); ax.grid(alpha=.4); ax.set_ylabel("°C", fontweight="bold")
    ax.set_title("Average Daily Temperature in a Town, January to June", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold"); save(fig, "b19-temp")


def grid():
    rows = [[2, 3, 6], [4, 5, 20], [3, 7, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b19-grid")


def polygons():
    from matplotlib.patches import RegularPolygon
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        ax.add_patch(RegularPolygon((0, 0), k + 3, radius=1, facecolor=GOLD, edgecolor="black", linewidth=2))
    fig.suptitle("How many sides will the shape in Figure 5 have?", fontweight="bold"); save(fig, "b19-polygons")


for f in (sex, urban, grant, temp, grid, polygons):
    f()
