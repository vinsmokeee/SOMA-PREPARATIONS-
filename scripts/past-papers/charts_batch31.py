"""Charts and figure-series pictures for PE batch 31 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b31-growth (real GDP growth 2024 7.84%, 2025 8.52%; NSB National Accounts
Statistics 2026, reported by Kuensel/ANN) and b31-youth (youth unemployment 2022 28.6%, 2025 18.0%; NSB Labour Force
Survey reports) with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch31.py <out dir>"""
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


def growth():  # REAL: NSB National Accounts Statistics 2026 (Kuensel via ANN)
    y, v = ["2024", "2025"], [7.84, 8.52]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(y, v, color=[GREY, GREEN], width=.5); ax.bar_label(r, labels=[f"{x}%" for x in v])
    ax.set_ylim(0, 10); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Real GDP growth (%)", fontweight="bold")
    ax.set_title("Bhutan's Economic Growth", fontweight="bold")
    save(fig, "b31-growth", "Source: National Statistics Bureau, National Accounts Statistics 2026 (reported by Kuensel)")


def youth():  # REAL: NSB Labour Force Survey 2022 and 2025 annual reports
    y, v = ["2022", "2025"], [28.6, 18.0]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(y, v, color=[RED, BLUE], width=.5); ax.bar_label(r, labels=[f"{x}%" for x in v])
    ax.set_ylim(0, 35); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("% of young people in the labour force", fontweight="bold", fontsize=8)
    ax.set_title("Youth Unemployment Rate (ages 15-24)", fontweight="bold")
    save(fig, "b31-youth", "Source: National Statistics Bureau, Labour Force Survey reports 2022 and 2025")


def pocket():
    lab, v = ["Food 30%", "Books 25%", "Transport 20%", "Savings 15%", "Other 10%"], [30, 25, 20, 15, 10]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[GOLD, BLUE, GREEN, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How Sonam Uses Nu. 1,200 of Pocket Money", fontweight="bold"); save(fig, "b31-pocket")


def rowrule():
    rows = [[1, 2, 6], [3, 4, 14], [3, 5, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b31-rowrule")


def plus():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.8))
    for k, ax in enumerate(axs):
        ax.set_xlim(-4.6, 4.6); ax.set_ylim(-4.6, 4.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        cells = {(0, 0)} | {(d * s, 0) for s in (1, -1) for d in range(1, k + 1)} | {(0, d * s) for s in (1, -1) for d in range(1, k + 1)}
        for (x, y) in cells:
            ax.add_patch(Rectangle((x - .5, y - .5), 1, 1, facecolor=GOLD, edgecolor="black"))
    fig.suptitle("How many squares will Figure 5 have?", fontweight="bold"); save(fig, "b31-plus")


for f in (growth, youth, pocket, rowrule, plus):
    f()
