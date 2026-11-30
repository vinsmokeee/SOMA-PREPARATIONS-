"""Charts and figure-series pictures for PE batch 20 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b20-inflation (annual CPI inflation 2021-2024, NSB) and b20-trade (2023 goods
exports/imports, Ministry of Finance Bhutan Trade Statistics via BBS) with the source printed on the chart.
Everything else is illustrative.
Usage: python3 -I charts_batch20.py <out dir>"""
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


def inflation():  # REAL: National Statistics Bureau, Consumer Price Index (annual)
    y, v = ["2021", "2022", "2023", "2024"], [7.35, 5.64, 4.23, 2.82]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); ax.plot(y, v, marker="o", color=RED, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}%", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(0, 9); ax.grid(alpha=.4); ax.set_ylabel("% rise in prices", fontweight="bold")
    ax.set_title("Bhutan's Annual Inflation Rate", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    save(fig, "b20-inflation", "Source: National Statistics Bureau, Consumer Price Index")


def trade():  # REAL: Ministry of Finance, Bhutan Trade Statistics 2023 (reported by BBS)
    k, v = ["Exports", "Imports"], [52.9, 108.4]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(k, v, color=[GREEN, BLUE], width=.5); ax.bar_label(r, labels=[f"Nu. {x} bn" for x in v])
    ax.set_ylim(0, 125); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Nu. billion", fontweight="bold")
    ax.set_title("Bhutan's Trade in Goods, 2023", fontweight="bold")
    save(fig, "b20-trade", "Source: Ministry of Finance, Bhutan Trade Statistics 2023 (reported by BBS)")


def students():
    y, v = ["2019", "2020", "2021", "2022", "2023"], [400, 450, 420, 500, 550]
    fig, ax = plt.subplots(figsize=(7.5, 4.3)); ax.plot(y, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}", (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(300, 600); ax.grid(alpha=.4); ax.set_ylabel("Students", fontweight="bold")
    ax.set_title("Number of Students in a Central School", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold"); save(fig, "b20-students")


def wheel():
    from matplotlib.patches import Wedge as W
    vals = [2, 4, 8, 16, 32, None]
    fig, ax = plt.subplots(figsize=(4.2, 4)); ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.axis("off")
    import math
    for i, val in enumerate(vals):
        a0 = 90 - 60 * (i + 1)
        ax.add_patch(W((0, 0), 1, a0, a0 + 60, facecolor="white", edgecolor="black", linewidth=2))
        mid = math.radians(a0 + 30)
        ax.text(.62 * math.cos(mid), .62 * math.sin(mid), "?" if val is None else str(val), ha="center", va="center", fontsize=18, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Going clockwise from the top, find the missing number.", fontweight="bold", fontsize=9); save(fig, "b20-wheel")


def arrows():
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.6))
    dirs = [(0, .8), (.8, 0), (0, -.8), (-.8, 0)]
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        ax.add_patch(Rectangle((-1, -1), 2, 2, fill=False, linewidth=1.5))
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        dx, dy = dirs[k]
        ax.annotate("", xy=(dx, dy), xytext=(-dx, -dy), arrowprops=dict(arrowstyle="-|>", linewidth=3, color="black", mutation_scale=25))
    fig.suptitle("Which way will the arrow in Figure 5 point?", fontweight="bold"); save(fig, "b20-arrows")


for f in (inflation, trade, students, wheel, arrows):
    f()
