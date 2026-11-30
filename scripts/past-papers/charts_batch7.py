"""Charts and figure-series pictures for PE batch 7 in the BCSE PE style (labelled values, Bhutanese places).
Illustrative figures. Usage: python3 -I charts_batch7.py <out dir>"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyArrow, Rectangle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name):
    fig.tight_layout(); fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def hotel():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [120, 100, 210, 300, 260, 150]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); r = ax.bar(m, v, color=BLUE, width=.6); ax.bar_label(r)
    ax.set_ylim(0, 350); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("Guests at a Hotel in Paro, January–June", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold")
    ax.set_ylabel("Number of guests", fontweight="bold"); save(fig, "b7-hotel")


def taxi():
    t, d = [0, 1, 1.5, 2.5], [0, 40, 40, 72]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); ax.plot(t, d, color=RED, linewidth=2.5, marker="o")
    for x, y in zip(t[1:], d[1:]): ax.annotate(f"({x:g} h, {y} km)", (x, y), textcoords="offset points", xytext=(-10, 8), ha="right")
    ax.set_xlim(0, 3); ax.set_ylim(0, 85); ax.set_xticks([0, .5, 1, 1.5, 2, 2.5, 3]); ax.grid(alpha=.4)
    ax.set_title("A Taxi Journey from Thimphu to Punakha", fontweight="bold")
    ax.set_xlabel("Time (hours)", fontweight="bold"); ax.set_ylabel("Distance from Thimphu (km)", fontweight="bold"); save(fig, "b7-taxi")


def travel():
    lab, v = ["Walk", "Bus", "Car", "Bicycle"], [45, 30, 15, 10]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=[f"{l} {p}%" for l, p in zip(lab, v)], colors=[GREEN, BLUE, RED, GOLD], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How 600 Students Travel to School", fontweight="bold"); save(fig, "b7-travel")


def dots():
    rows = [[1], [1, 2], [1, 2, 3], [1, 2, 3, 4]]
    fig, axs = plt.subplots(1, 5, figsize=(9.5, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(0, 5); ax.set_ylim(0, 5); ax.set_aspect("equal"); ax.set_xticks([]); ax.set_yticks([])
        ax.add_patch(Rectangle((0.1, 0.1), 4.8, 4.8, fill=False, linewidth=1.5))
        ax.set_title(f"Figure {k + 1}" if k < 4 else "Figure 5", fontsize=10)
        if k == 4:
            ax.text(2.5, 2.5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        n = k + 1
        for r in range(n):
            for c in range(r + 1):
                ax.plot(2.5 + (c - r / 2) * 1.0, 4.0 - r * 1.0, "o", color="black", markersize=9)
    fig.suptitle("How many dots will Figure 5 have?", fontweight="bold"); save(fig, "b7-dots")


def arrows():
    fig, axs = plt.subplots(1, 5, figsize=(9.5, 2.6))
    import math
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.set_xticks([]); ax.set_yticks([])
        ax.add_patch(Rectangle((-1.15, -1.15), 2.3, 2.3, fill=False, linewidth=1.5))
        ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        ang = math.radians(90 - 45 * k)  # starts pointing up, turns 45° clockwise each time
        dx, dy = .8 * math.cos(ang), .8 * math.sin(ang)
        ax.add_patch(FancyArrow(-dx, -dy, 2 * dx, 2 * dy, width=.08, head_width=.32, head_length=.32, length_includes_head=True, color="black"))
    fig.suptitle("The arrow turns in the same way each time. Which way will it point in Figure 5?", fontweight="bold", fontsize=10); save(fig, "b7-arrows")


for f in (hotel, taxi, travel, dots, arrows):
    f()
