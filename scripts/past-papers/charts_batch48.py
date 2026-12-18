"""Charts and figure-series pictures for PE batch 48 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b48-towns (thromde populations, Population and Housing Census of Bhutan 2017, NSB:
Thimphu 114,551; Phuentsholing 27,658; Gelephu 9,858) with the source printed on the chart. The two real tables of the
batch (urban population 2017/2047, BLSS 2022 household size) are in the question stems. Everything else is illustrative.
Usage: python3 -I charts_batch48.py <out dir>"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def towns():  # REAL: NSB, PHCB 2017 thromde populations
    lab, v = ["Thimphu", "Phuentsholing", "Gelephu"], [114551, 27658, 9858]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); r = ax.bar(lab, v, color=[BLUE, GREEN, GOLD], width=.55)
    ax.bar_label(r, labels=[f"{x:,}" for x in v]); ax.set_ylim(0, 130000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, _: f"{int(x):,}"))
    ax.set_ylabel("Population", fontweight="bold"); ax.set_xlabel("Thromde (town)", fontweight="bold")
    ax.set_title("Population of Three Thromdes, Census 2017", fontweight="bold")
    save(fig, "b48-towns", "Source: National Statistics Bureau, Population and Housing Census of Bhutan 2017")


def rooms():
    lab, v = ["1 room", "2 rooms", "3 rooms", "4 or more"], [45, 90, 50, 15]
    fig, ax = plt.subplots(figsize=(7, 4.2)); r = ax.bar(lab, v, color=GREY, width=.55); ax.bar_label(r)
    ax.set_ylim(0, 100); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Number of households", fontweight="bold")
    ax.set_title("Households in a Town Survey by Number of Rooms (illustrative)", fontweight="bold"); save(fig, "b48-rooms")


def rent():
    y, v = ["2019", "2020", "2021", "2022", "2023", "2024"], [9000, 9400, 10000, 10900, 11600, 12300]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(y, v, marker="o", color=RED, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(8000, 13500); ax.grid(alpha=.4); ax.set_ylabel("Average monthly rent (Nu.)", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_title("Average Monthly Rent of a Two-Bedroom Flat in a Town (illustrative)", fontweight="bold"); save(fig, "b48-rent")


def run():
    t, d = [0, 20, 30, 60], [0, 4, 4, 10]
    fig, ax = plt.subplots(figsize=(7, 4.4)); ax.plot(t, d, marker="o", color=BLUE, linewidth=2)
    ax.set_xticks(range(0, 61, 10)); ax.set_yticks(range(0, 13, 2)); ax.set_xlim(0, 62); ax.set_ylim(0, 12); ax.grid(alpha=.4)
    ax.set_xlabel("Time (minutes)", fontweight="bold"); ax.set_ylabel("Distance from start (km)", fontweight="bold")
    ax.set_title("A Runner's Training Run (illustrative)", fontweight="bold"); save(fig, "b48-run")


def spend():
    lab = ["Rent 30%", "Food 25%", "Savings 20%", "Education 15%", "Transport 10%"]
    v = [30, 25, 20, 15, 10]
    fig, ax = plt.subplots(figsize=(7, 4.6))
    ax.pie(v, labels=lab, colors=[RED, GOLD, GREEN, BLUE, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How a Town Family Uses Its Monthly Income of Nu. 40,000\n(illustrative)", fontweight="bold"); save(fig, "b48-spend")


def tshapes():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.6))
    for k, ax in enumerate(axs):
        n = k + 1
        ax.set_xlim(-.5, 11.5); ax.set_ylim(-4.5, 1.5); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {n}", fontsize=10)
        if n == 5:
            ax.text(5.5, -2.5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        w = 2 * n + 1; x0 = (11 - w) / 2
        for i in range(w):  # top bar
            ax.add_patch(Rectangle((x0 + i, 0), 1, 1, facecolor=GREEN, edgecolor="black"))
        for j in range(1, n + 1):  # stem under the middle square
            ax.add_patch(Rectangle((x0 + n, -j), 1, 1, facecolor=GREEN, edgecolor="black"))
    fig.suptitle("How many squares will Figure 5 need?", fontweight="bold"); save(fig, "b48-tshapes")


def grid():
    rows = [[5, 3, 22], [4, 6, 10], [7, 9, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b48-grid")


for f in (towns, rooms, rent, run, spend, tshapes, grid):
    f()
