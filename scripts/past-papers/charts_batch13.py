"""Charts and figure-series pictures for PE batch 13 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b13-ages uses the 2005 census age groups (NSB), with the source printed on the chart;
the SDF table is in the question text. Everything else is illustrative. Usage: python3 -I charts_batch13.py <out dir>"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, Rectangle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def ages():  # REAL: NSB, Population and Housing Census of Bhutan 2005
    lab, v = ["0–14 years\n209,959", "15–64 years\n395,278", "65 years and over\n29,745"], [209959, 395278, 29745]
    fig, ax = plt.subplots(figsize=(6.8, 4.6))
    ax.pie(v, labels=lab, colors=[GOLD, BLUE, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Bhutan's Population by Age Group, 2005 Census\n(total 634,982)", fontweight="bold")
    save(fig, "b13-ages", "Source: National Statistics Bureau, Population and Housing Census of Bhutan 2005")


def subjects():
    s, v = ["Economics", "Geography", "History", "IT", "Agriculture"], [45, 60, 35, 80, 30]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); r = ax.bar(s, v, color=GREEN, width=.6); ax.bar_label(r)
    ax.set_ylim(0, 95); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("Students Choosing Each Optional Subject", fontweight="bold"); ax.set_xlabel("Subject", fontweight="bold"); save(fig, "b13-subjects")


def plant():
    w, h = [1, 2, 3, 4, 5, 6], [2, 5, 9, 14, 18, 21]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); ax.plot(w, h, marker="o", color=GREEN, linewidth=2)
    for x, y in zip(w, h): ax.annotate(str(y), (x, y), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_xlim(.5, 6.5); ax.set_ylim(0, 25); ax.grid(alpha=.4); ax.set_xticks(w)
    ax.set_title("Height of a Bean Plant (cm)", fontweight="bold"); ax.set_xlabel("Week", fontweight="bold"); save(fig, "b13-plant")


def grid():
    rows = [[2, 5, 7], [4, 6, 10], [3, 9, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b13-grid")


def dots():
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(0, 6); ax.set_ylim(0, 2); ax.set_aspect("equal"); ax.set_xticks([]); ax.set_yticks([])
        for s in ax.spines.values(): s.set_linewidth(1.5)
        ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(3, 1, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        n = k + 1; black = k % 2 == 0; x0 = 3 - (n - 1) * .6
        for i in range(n):
            ax.add_patch(Circle((x0 + i * 1.2, 1), .45, facecolor="black" if black else "white", edgecolor="black", linewidth=2))
    fig.suptitle("What will Figure 5 look like?", fontweight="bold"); save(fig, "b13-dots")


for f in (ages, subjects, plant, grid, dots):
    f()
