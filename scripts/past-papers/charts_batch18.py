"""Charts and figure-series pictures for PE batch 18 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b18-gnh (GNH Index 2010/2015/2022) and b18-happy (share of happy people 2010/2022)
use the Centre for Bhutan & GNH Studies 2022 GNH Index results, with the source printed on the chart. Everything else
is illustrative.
Usage: python3 -I charts_batch18.py <out dir>"""
import sys
import matplotlib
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


def gnh():  # REAL: Centre for Bhutan & GNH Studies, 2022 GNH Index results (press release, July 2023)
    y, v = ["2010", "2015", "2022"], [0.743, 0.756, 0.781]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); ax.plot(y, v, marker="o", color=GREEN, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:.3f}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(0.70, 0.80); ax.grid(alpha=.4)
    ax.set_title("Bhutan's Gross National Happiness (GNH) Index", fontweight="bold"); ax.set_xlabel("Survey year", fontweight="bold")
    save(fig, "b18-gnh", "Source: Centre for Bhutan & GNH Studies, GNH Survey results (2022)")


def happy():  # REAL: same source
    y, v = ["2010", "2022"], [40.9, 48.1]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(y, v, color=[BLUE, GOLD], width=.5); ax.bar_label(r, labels=[f"{x}%" for x in v])
    ax.set_ylim(0, 60); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("% of people", fontweight="bold")
    ax.set_title("Share of Bhutanese Counted as Happy in the GNH Survey", fontweight="bold"); ax.set_xlabel("Survey year", fontweight="bold")
    save(fig, "b18-happy", "Source: Centre for Bhutan & GNH Studies, GNH Survey results (2022)")


def visitors():
    d, v = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"], [40, 60, 50, 90, 60]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); r = ax.bar(d, v, color=GREY, width=.6); ax.bar_label(r)
    ax.set_ylim(0, 105); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("Visitors to a Dzongkhag Library in One Week", fontweight="bold"); ax.set_xlabel("Day", fontweight="bold"); save(fig, "b18-visitors")


def pyramid():
    rows = [[None], [15, 15], [7, 8, 7], [2, 5, 3, 4]]
    fig, ax = plt.subplots(figsize=(5.2, 4)); ax.set_xlim(0, 4); ax.set_ylim(0, 4); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        off = (4 - len(row)) / 2
        for c, val in enumerate(row):
            x, y = off + c, 3 - r
            ax.add_patch(Rectangle((x, y), 1, 1, fill=False, linewidth=2))
            ax.text(x + .5, y + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=18, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Each block is the sum of the two blocks below it.", fontweight="bold", fontsize=10); save(fig, "b18-pyramid")


def stairs():
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.8))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.2, 5.2); ax.set_ylim(-.2, 5.2); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2.5, 2.5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        for col in range(k + 1):
            for row in range(k + 1 - col):
                ax.add_patch(Rectangle((col, row), 1, 1, facecolor=BLUE, edgecolor="black"))
    fig.suptitle("How many squares will Figure 5 have?", fontweight="bold"); save(fig, "b18-stairs")


for f in (gnh, happy, visitors, pyramid, stairs):
    f()
