"""Charts and figure-series pictures for PE batch 42 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026), with the source printed on the chart:
  b42-nonindia: Bhutan's 2024 trade with countries other than India (exports Nu 12,051 million, imports Nu 19,861 million,
    balance -7,810 million; Bhutan Trade Statistics 2024 as used by the Agricultural Marketing division, reported by Kuensel via
    Asia News Network).
  b42-thailand: Bhutan's exports to Thailand, Nu 11.25 million (2023) and Nu 84 million (2024) (Department of Revenue and Customs,
    reported by The Nation, Thailand, April 2025).
Everything else is illustrative.
Usage: python3 -I charts_batch42.py <out dir>"""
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


def nonindia():  # REAL: Bhutan Trade Statistics 2024 (trade with countries other than India)
    lab, v = ["Exports", "Imports"], [12051, 19861]
    fig, ax = plt.subplots(figsize=(6.8, 4.4)); r = ax.bar(lab, v, color=[GREEN, BLUE], width=.5)
    ax.bar_label(r, labels=[f"{x:,}" for x in v]); ax.set_ylim(0, 24000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_ylabel("Nu. million", fontweight="bold")
    ax.set_title("Bhutan's Trade with Countries Other Than India, 2024", fontweight="bold")
    save(fig, "b42-nonindia", "Source: Bhutan Trade Statistics 2024 (Agricultural Marketing division; reported by Kuensel)")


def thailand():  # REAL: Department of Revenue and Customs via The Nation (Thailand), April 2025
    lab, v = ["2023", "2024"], [11.25, 84]
    fig, ax = plt.subplots(figsize=(6.8, 4.4)); r = ax.bar(lab, v, color=[GOLD, RED], width=.5)
    ax.bar_label(r, labels=["11.25", "84.00"]); ax.set_ylim(0, 100); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_ylabel("Nu. million", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_title("Bhutan's Exports to Thailand", fontweight="bold")
    save(fig, "b42-thailand", "Source: Department of Revenue and Customs, Bhutan (reported by The Nation, Thailand, April 2025)")


def sales():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [110, 135, 150, 140, 175, 220]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(m, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(80, 250); ax.grid(alpha=.4); ax.set_ylabel("Sales (Nu. thousand)", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold")
    ax.set_title("Monthly Sales of a Handicraft Shop (illustrative)", fontweight="bold"); save(fig, "b42-sales")


def expenses():
    lab = ["Stock purchases 50%", "Rent 20%", "Wages 15%", "Transport 10%", "Electricity 5%"]
    v = [50, 20, 15, 10, 5]
    fig, ax = plt.subplots(figsize=(7, 4.6))
    ax.pie(v, labels=lab, colors=[BLUE, GOLD, GREEN, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("A Grocery Shop's Monthly Expenses of Nu. 60,000\n(illustrative)", fontweight="bold"); save(fig, "b42-expenses")


def van():
    t, d = [0, 2, 2.5, 4], [0, 60, 60, 120]
    fig, ax = plt.subplots(figsize=(7, 4.4)); ax.plot(t, d, marker="o", color=RED, linewidth=2)
    ax.set_xlim(0, 4.5); ax.set_ylim(0, 140); ax.set_xticks([0, .5, 1, 1.5, 2, 2.5, 3, 3.5, 4]); ax.set_yticks(range(0, 141, 20))
    ax.grid(alpha=.4); ax.set_xlabel("Time (hours)", fontweight="bold"); ax.set_ylabel("Distance from warehouse (km)", fontweight="bold")
    ax.set_title("Journey of a Delivery Van (illustrative)", fontweight="bold"); save(fig, "b42-van")


def cross():
    fig, axs = plt.subplots(1, 5, figsize=(12, 3.0))
    for k, ax in enumerate(axs):
        ax.set_xlim(-4.6, 4.6); ax.set_ylim(-4.6, 4.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        cells = {(0, 0)} | {(d * i, 0) for i in range(1, k + 1) for d in (1, -1)} | {(0, d * i) for i in range(1, k + 1) for d in (1, -1)}
        for x, y in cells:
            ax.add_patch(Rectangle((x - .5, y - .5), 1, 1, facecolor=GREEN, edgecolor="black"))
    fig.suptitle("Each figure is a cross made of squares. How many squares will Figure 5 have?", fontweight="bold"); save(fig, "b42-cross")


def grid():
    rows = [[3, 4, 13], [5, 2, 27], [6, 3, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b42-grid")


for f in (nonindia, thailand, sales, expenses, van, cross, grid):
    f()
