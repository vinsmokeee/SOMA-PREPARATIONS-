"""Charts and figure-series pictures for PE batch 41 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b41-parks (area of four national parks, km2: Wangchuck Centennial 4,914; Jigme Dorji
4,316; Jigme Singye Wangchuck 1,730; Royal Manas 1,057; Department of Forests and Park Services (DoFPS) park figures as
reported by the Bhutan Biodiversity Clearing House and Wikipedia's park articles, checked 18 Dec 2026 from web-search
extracts) with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch41.py <out dir>"""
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


def parks():  # REAL: national park areas (DoFPS)
    lab = ["Wangchuck\nCentennial", "Jigme Dorji", "Jigme Singye\nWangchuck", "Royal Manas"]
    v = [4914, 4316, 1730, 1057]
    fig, ax = plt.subplots(figsize=(7.4, 4.5)); r = ax.bar(lab, v, color=[GREEN, BLUE, GOLD, RED], width=.55)
    ax.bar_label(r, labels=[f"{x:,}" for x in v]); ax.set_ylim(0, 5600); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_ylabel("Area (km²)", fontweight="bold")
    ax.set_title("Area of Four National Parks of Bhutan", fontweight="bold")
    save(fig, "b41-parks", "Source: Department of Forests and Park Services (DoFPS), national park areas")


def saplings():
    y, v = ["2020", "2021", "2022", "2023", "2024", "2025"], [1200, 1500, 1350, 1800, 2100, 2400]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(y, v, marker="o", color=GREEN, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(1000, 2700); ax.grid(alpha=.4); ax.set_ylabel("Saplings planted", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_title("Saplings Planted by a School Nature Club (illustrative)", fontweight="bold"); save(fig, "b41-saplings")


def birds():
    d, v = ["Mon", "Tue", "Wed", "Thu", "Fri"], [64, 48, 72, 56, 80]
    fig, ax = plt.subplots(figsize=(7, 4.2)); r = ax.bar(d, v, color=BLUE, width=.55); ax.bar_label(r)
    ax.set_ylim(0, 95); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Birds counted", fontweight="bold")
    ax.set_title("Birds Counted at a Wetland Each Morning (illustrative)", fontweight="bold"); save(fig, "b41-birds")


def trees():
    lab = ["Blue pine 40%", "Oak 25%", "Rhododendron 15%", "Fir 12%", "Others 8%"]
    v = [40, 25, 15, 12, 8]
    fig, ax = plt.subplots(figsize=(7, 4.6))
    ax.pie(v, labels=lab, colors=[GREEN, GOLD, RED, BLUE, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Trees in a Community Forest (1,800 trees in all; illustrative)", fontweight="bold"); save(fig, "b41-trees")


def patrol():
    t, d = [0, 2, 3, 5], [0, 8, 8, 14]
    fig, ax = plt.subplots(figsize=(7, 4.4)); ax.plot(t, d, marker="o", color=RED, linewidth=2)
    ax.set_xlim(0, 5.5); ax.set_ylim(0, 16); ax.set_xticks(range(6)); ax.set_yticks(range(0, 17, 2)); ax.grid(alpha=.4)
    ax.set_xlabel("Time (hours)", fontweight="bold"); ax.set_ylabel("Distance from camp (km)", fontweight="bold")
    ax.set_title("A Ranger's Patrol (illustrative)", fontweight="bold"); save(fig, "b41-patrol")


def dots():
    fig, axs = plt.subplots(1, 5, figsize=(12, 3))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.6, 5.6); ax.set_ylim(-.6, 5.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2.5, 2.5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        n = k + 2
        ax.scatter([x for x in range(n) for _ in range(n)], [y for _ in range(n) for y in range(n)], s=60, color=BLUE)
    fig.suptitle("How many dots will Figure 5 have?", fontweight="bold"); save(fig, "b41-dots")


def grid():
    rows = [[2, 5, 12], [4, 3, 16], [6, 4, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b41-grid")


for f in (parks, saplings, birds, trees, patrol, dots, grid):
    f()
