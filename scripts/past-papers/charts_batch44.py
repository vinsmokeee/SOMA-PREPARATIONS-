"""Charts and figure-series pictures for PE batch 44 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b44-profit (Bank of Bhutan net profit: 2023 Nu 1,002.49 million, 2024 Nu 1,540.40
million, 2025 Nu 2,046.79 million; Bank of Bhutan Annual Reports 2024 and 2025, audited) with the source printed on the chart.
The Bank of Bhutan table (loans, deposits, NPL ratio) is printed in the question text (new_pe_batch44.py).
Everything else is illustrative.
Usage: python3 -I charts_batch44.py <out dir>"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle, Circle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def profit():  # REAL: Bank of Bhutan Annual Report 2024 (2023, 2024) and Annual Report 2025 (2025)
    lab, v = ["2023", "2024", "2025"], [1002.49, 1540.40, 2046.79]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); r = ax.bar(lab, v, color=[BLUE, GREEN, GOLD], width=.5)
    ax.bar_label(r, labels=[f"{x:,.2f}" for x in v]); ax.set_ylim(0, 2400); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_ylabel("Nu. million", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_title("Net Profit of Bank of Bhutan, 2023–2025", fontweight="bold")
    save(fig, "b44-profit", "Source: Bank of Bhutan Ltd., Annual Reports 2024 and 2025 (audited)")


def rain():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [10, 20, 35, 60, 110, 240]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(m, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(0, 280); ax.grid(alpha=.4); ax.set_ylabel("Rainfall (mm)", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold")
    ax.set_title("Monthly Rainfall at a Weather Station (illustrative)", fontweight="bold"); save(fig, "b44-rain")


def income():
    lab = ["Food 30%", "Rent 25%", "Savings 15%", "Education 10%", "Transport 10%", "Others 10%"]
    v = [30, 25, 15, 10, 10, 10]
    fig, ax = plt.subplots(figsize=(7, 4.6))
    ax.pie(v, labels=lab, colors=[GOLD, BLUE, GREEN, RED, GREY, "#4bacc6"], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How a Family Uses Its Monthly Income of Nu. 40,000\n(illustrative)", fontweight="bold"); save(fig, "b44-income")


def savings():
    n, v = ["Tashi", "Dema", "Karma", "Yangchen", "Ugyen"], [1200, 900, 1500, 600, 1800]
    fig, ax = plt.subplots(figsize=(7, 4.2)); r = ax.bar(n, v, color=GREEN, width=.55); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 2100); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Savings (Nu.)", fontweight="bold")
    ax.set_title("Money Saved by Five Students in One Year (illustrative)", fontweight="bold"); save(fig, "b44-savings")


def plus():  # figure k: a plus sign of 1 + 4(k - 1) dots
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.9))
    for k, ax in enumerate(axs, 1):
        ax.set_xlim(-4.6, 4.6); ax.set_ylim(-4.6, 4.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k}", fontsize=10)
        if k == 5:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        pts = {(0, 0)} | {(s * d, 0) for d in range(1, k) for s in (1, -1)} | {(0, s * d) for d in range(1, k) for s in (1, -1)}
        for x, y in pts:
            ax.add_patch(Circle((x, y), .38, facecolor=BLUE, edgecolor="black"))
    fig.suptitle("How many dots will Figure 5 have?", fontweight="bold"); save(fig, "b44-plus")


def grid():
    rows = [[2, 3, 7], [4, 1, 17], [3, 5, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b44-grid")


for f in (profit, rain, income, savings, plus, grid):
    f()
