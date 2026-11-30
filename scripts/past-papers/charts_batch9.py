"""Charts and figure-series pictures for PE batch 9 in the BCSE PE style (labelled values, Bhutanese places).
Illustrative figures. Usage: python3 -I charts_batch9.py <out dir>"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name):
    fig.tight_layout(); fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def cranes():
    y, v = ["2019", "2020", "2021", "2022", "2023"], [400, 450, 520, 480, 600]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); r = ax.bar(y, v, color=GREY, width=.6); ax.bar_label(r)
    ax.set_ylim(0, 700); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("Black-necked Cranes Counted in a Valley", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_ylabel("Number of cranes", fontweight="bold"); save(fig, "b9-cranes")


def shops():
    m, a, b = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [20, 25, 30, 28, 35, 40], [30, 28, 27, 32, 30, 34]
    fig, ax = plt.subplots(figsize=(7.5, 4.2))
    ax.plot(m, a, marker="o", color=BLUE, linewidth=2, label="Shop A"); ax.plot(m, b, marker="s", color=RED, linewidth=2, label="Shop B")
    for i, (y1, y2) in enumerate(zip(a, b)):
        up = y1 >= y2
        ax.annotate(str(y1), (i, y1), textcoords="offset points", xytext=(0, 8 if up else -15), ha="center", color=BLUE)
        ax.annotate(str(y2), (i, y2), textcoords="offset points", xytext=(0, -15 if up else 8), ha="center", color=RED)
    ax.set_ylim(0, 48); ax.grid(alpha=.4); ax.legend(frameon=False, loc="lower right")
    ax.set_title("Monthly Sales of Two Shops (Nu. thousand)", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold"); save(fig, "b9-shops")


def results():
    lab, v = ["Distinction", "First division", "Second division", "Third division", "Fail"], [15, 35, 30, 15, 5]
    fig, ax = plt.subplots(figsize=(6.8, 4.4))
    ax.pie(v, labels=[f"{l} {p}%" for l, p in zip(lab, v)], colors=[GOLD, GREEN, BLUE, GREY, RED], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Results of 240 Candidates", fontweight="bold"); save(fig, "b9-results")


def frame(ax, k, last):
    ax.set_xticks([]); ax.set_yticks([]); ax.set_aspect("equal")
    for s in ax.spines.values(): s.set_linewidth(1.5)
    ax.set_title(f"Figure {k + 1}", fontsize=10)
    if last: ax.text(.5, .5, "?", ha="center", va="center", fontsize=30, fontweight="bold", transform=ax.transAxes)


def quarters():
    order = [(0, 1), (1, 1), (1, 0), (0, 0)]  # top-left, top-right, bottom-right, bottom-left (clockwise)
    fig, axs = plt.subplots(1, 5, figsize=(9.5, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(0, 2); ax.set_ylim(0, 2); frame(ax, k, k == 4)
        if k == 4: continue
        for i in range(2):
            for j in range(2):
                ax.add_patch(Rectangle((i, j), 1, 1, facecolor="black" if (i, j) == order[k] else "white", edgecolor="black", linewidth=1.5))
    fig.suptitle("Which part of the square will be shaded in Figure 5?", fontweight="bold"); save(fig, "b9-quarters")


def sticks():
    fig, axs = plt.subplots(1, 5, figsize=(10.5, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.3, 2.8); ax.set_ylim(-.6, 1.4); frame(ax, k, k == 4)
        if k == 4: continue
        n = k + 1  # triangles in a row, alternating up/down, sharing sides: 2n + 1 sticks
        pts_top = [(.5 + i, 1) for i in range(5)]; pts_bot = [(i, 0) for i in range(5)]
        segs = []
        for t in range(n):
            if t % 2 == 0:
                i = t // 2; a, b, c = pts_bot[i], pts_bot[i + 1], pts_top[i]
                segs += [(a, c), (a, b), (b, c)]
            else:
                i = t // 2; a, b, c = pts_top[i], pts_top[i + 1], pts_bot[i + 1]
                segs += [(a, b), (a, c), (b, c)]
        for s in {tuple(sorted(s)) for s in segs}:
            ax.plot([s[0][0], s[1][0]], [s[0][1], s[1][1]], color="#8b5a2b", linewidth=3, solid_capstyle="round")
    fig.suptitle("Matchstick triangles: how many matchsticks will Figure 5 need?", fontweight="bold"); save(fig, "b9-sticks")


for f in (cranes, shops, results, quarters, sticks):
    f()
