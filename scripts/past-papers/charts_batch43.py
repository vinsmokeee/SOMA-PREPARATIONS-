"""Charts and figure-series pictures for PE batch 43 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b43-rain (Bhutan's area-averaged annual rainfall: 2022 2,006.55 mm, 2023 1,794.30 mm,
2024 1,802.37 mm; National Centre for Hydrology and Meteorology (NCHM), Climate Highlights 2022 and State of the Climate
reports 2023 and 2024) with the source printed on the chart. The temperature table of batch 43 (real NCHM figures) is text
in the question, not a picture. Everything else is illustrative.
Usage: python3 -I charts_batch43.py <out dir>"""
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


def rain():  # REAL: NCHM area-averaged annual rainfall (mm)
    y, v = ["2022", "2023", "2024"], [2006.55, 1794.30, 1802.37]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); r = ax.bar(y, v, color=[BLUE, GREEN, GOLD], width=.5)
    ax.bar_label(r, labels=[f"{x:,.2f}" for x in v]); ax.set_ylim(0, 2400); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_ylabel("Rainfall (mm)", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_title("Bhutan's Annual Rainfall (average over the country)", fontweight="bold")
    save(fig, "b43-rain", "Source: National Centre for Hydrology and Meteorology (NCHM), Climate Highlights 2022; State of the Climate 2023 and 2024")


def raindays():
    m, v = ["May", "Jun", "Jul", "Aug", "Sep"], [14, 22, 27, 25, 18]
    fig, ax = plt.subplots(figsize=(7, 4.2)); r = ax.bar(m, v, color=BLUE, width=.55); ax.bar_label(r)
    ax.set_ylim(0, 32); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Number of rainy days", fontweight="bold")
    ax.set_title("Rainy Days per Month at a Weather Station (illustrative)", fontweight="bold"); save(fig, "b43-raindays")


def temps():
    m = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"]
    p, q = [10, 13, 17, 22, 24, 26], [20, 22, 25, 28, 30, 31]
    fig, ax = plt.subplots(figsize=(7.4, 4.5))
    ax.plot(m, p, marker="o", color=BLUE, linewidth=2, label="Town P")
    ax.plot(m, q, marker="s", color=RED, linewidth=2, label="Town Q")
    for i in range(6):
        ax.annotate(str(p[i]), (i, p[i]), textcoords="offset points", xytext=(0, -15), ha="center", color=BLUE)
        ax.annotate(str(q[i]), (i, q[i]), textcoords="offset points", xytext=(0, 8), ha="center", color=RED)
    ax.set_ylim(0, 36); ax.grid(alpha=.4); ax.legend(loc="lower right")
    ax.set_ylabel("Average maximum temperature (°C)", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold")
    ax.set_title("Average Maximum Temperature in Two Towns (illustrative)", fontweight="bold"); save(fig, "b43-temps")


def seasons():
    lab = ["Monsoon (Jun–Sep) 70%", "Pre-monsoon (Mar–May) 18%", "Post-monsoon (Oct–Nov) 8%", "Winter (Dec–Feb) 4%"]
    v = [70, 18, 8, 4]
    fig, ax = plt.subplots(figsize=(7.2, 4.6))
    ax.pie(v, labels=lab, colors=[BLUE, GREEN, GOLD, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("A District's Yearly Rainfall of 2,000 mm by Season\n(illustrative)", fontweight="bold"); save(fig, "b43-seasons")


def sheets():  # aptitude figure series: square sheets of stamps 1, 4, 9, 16, ...
    fig, axs = plt.subplots(1, 4, figsize=(10, 3.1))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.5, 4.5); ax.set_ylim(-.5, 4.5); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        n = k + 1
        for col in range(n):
            for row in range(n):
                ax.add_patch(Rectangle((col, row), 1, 1, facecolor=GOLD, edgecolor="black", hatch=".."))
    fig.suptitle("Each figure is a square sheet of stamps. How many stamps will Figure 6 have?", fontweight="bold"); save(fig, "b43-sheets")


def grid():  # DI figure: (a + b)^2
    rows = [[2, 3, 25], [4, 2, 36], [3, 4, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b43-grid")


for f in (rain, raindays, temps, seasons, sheets, grid):
    f()
