"""Charts and figure-series pictures for PE batch 8 in the BCSE PE style (labelled values, Bhutanese places).
Illustrative figures. Usage: python3 -I charts_batch8.py <out dir>"""
import math
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, Rectangle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name):
    fig.tight_layout(); fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def crops():
    d = ["Punakha", "Paro", "Samtse", "Mongar"]; rice, maize = [30, 20, 15, 10], [5, 4, 25, 30]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); x = range(len(d))
    r1 = ax.bar([i - .2 for i in x], rice, .4, color=GREEN, label="Rice"); r2 = ax.bar([i + .2 for i in x], maize, .4, color=GOLD, label="Maize")
    ax.bar_label(r1); ax.bar_label(r2); ax.set_xticks(list(x), d); ax.set_ylim(0, 36); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("Rice and Maize Production (hundred tonnes)", fontweight="bold"); ax.set_xlabel("Dzongkhag", fontweight="bold")
    ax.legend(loc="center left", bbox_to_anchor=(1, .5), frameon=False); save(fig, "b8-crops")


def internet():
    y, v = ["2019", "2020", "2021", "2022", "2023", "2024"], [8, 12, 15, 22, 26, 31]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); ax.plot(y, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(str(val), (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 36); ax.grid(alpha=.4)
    ax.set_title("Internet Users in a Town (thousands)", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold"); save(fig, "b8-internet")


def spending():
    lab, v = ["Food", "Rent", "Education", "Transport", "Savings"], [40, 25, 15, 10, 10]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=[f"{l} {p}%" for l, p in zip(lab, v)], colors=[GOLD, BLUE, GREEN, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("A Family's Monthly Income of Nu. 50,000", fontweight="bold"); save(fig, "b8-spending")


def frame(ax, k, last):
    ax.set_xticks([]); ax.set_yticks([]); ax.set_aspect("equal")
    for s in ax.spines.values(): s.set_linewidth(1.5)
    ax.set_title(f"Figure {k + 1}", fontsize=10)
    if last: ax.text(.5, .5, "?", ha="center", va="center", fontsize=30, fontweight="bold", transform=ax.transAxes)


def squares():
    fig, axs = plt.subplots(1, 5, figsize=(9.5, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(0, 5); ax.set_ylim(0, 5); frame(ax, k, k == 4)
        if k == 4: continue
        n = k + 1; s = 4.0 / 4; x0 = (5 - n * s) / 2
        for i in range(n):
            for j in range(n):
                ax.add_patch(Rectangle((x0 + i * s, x0 + j * s), s, s, facecolor="#bbbbbb", edgecolor="black"))
    fig.suptitle("How many small squares will Figure 5 have?", fontweight="bold"); save(fig, "b8-squares")


def shapes():
    fig, axs = plt.subplots(1, 5, figsize=(9.5, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1.3, 1.3); frame(ax, k, k == 4)
        if k == 4: continue
        n = k + 3
        pts = [(math.cos(math.pi / 2 + 2 * math.pi * i / n), math.sin(math.pi / 2 + 2 * math.pi * i / n)) for i in range(n)]
        ax.add_patch(Polygon(pts, closed=True, facecolor="white", edgecolor="black", linewidth=2))
    fig.suptitle("Which shape comes next in Figure 5?", fontweight="bold"); save(fig, "b8-shapes")


for f in (crops, internet, spending, squares, shapes):
    f()
