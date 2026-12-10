"""Charts and figure-series pictures for PE batch 39 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b39-budget (FY 2026-27 budget appropriation by type: recurrent Nu 63.03 bn, capital
72.54 bn, loan repayment 16.68 bn, on-lending 1.05 bn; total 153.3 bn; Ministry of Finance budget as adopted by
Parliament, reported by The Bhutanese) and b39-rate (annual average ngultrum per US dollar 2021-2024: 73.9, 78.6, 82.6,
83.7; IMF International Financial Statistics period-average rate as published by the World Bank (PA.NUS.FCRF) and FRED;
the ngultrum is pegged to the Indian rupee at par by the Royal Monetary Authority) with the source printed on the chart.
Everything else is illustrative.
Usage: python3 -I charts_batch39.py <out dir>"""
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


def budget():  # REAL: FY 2026-27 appropriation (Ministry of Finance; The Bhutanese, National Council adoption report)
    lab, v = ["Recurrent", "Capital", "Loan\nrepayment", "On-lending"], [63.03, 72.54, 16.68, 1.05]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); r = ax.bar(lab, v, color=[BLUE, GREEN, RED, GOLD], width=.55)
    ax.bar_label(r, labels=[f"{x:.2f}" for x in v]); ax.set_ylim(0, 85); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_ylabel("Nu. billion", fontweight="bold")
    ax.set_title("Bhutan's Budget Appropriation, FY 2026–27\n(total Nu. 153.3 billion)", fontweight="bold")
    save(fig, "b39-budget", "Source: Ministry of Finance, Budget FY 2026-27 as adopted by Parliament (reported by The Bhutanese)")


def rate():  # REAL: annual average Nu per US$ (IMF IFS via World Bank PA.NUS.FCRF / FRED)
    y, v = ["2021", "2022", "2023", "2024"], [73.9, 78.6, 82.6, 83.7]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(y, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(70, 88); ax.grid(alpha=.4); ax.set_ylabel("Ngultrum per US dollar", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_title("Ngultrum–US Dollar Exchange Rate (yearly average)", fontweight="bold")
    save(fig, "b39-rate", "Source: IMF International Financial Statistics, via World Bank (official exchange rate, period average)")


def stipend():
    lab = ["Rice and cereals 35%", "Vegetables and fruit 25%", "Eggs, meat and dairy 20%", "Oil and spices 10%", "Cooking fuel 10%"]
    v = [35, 25, 20, 10, 10]
    fig, ax = plt.subplots(figsize=(7, 4.6))
    ax.pie(v, labels=lab, colors=[GOLD, GREEN, RED, BLUE, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How a School Spends Nu. 3,100 per Boarder per Month\n(illustrative)", fontweight="bold"); save(fig, "b39-stipend")


def meals():
    d, v = ["Mon", "Tue", "Wed", "Thu", "Fri"], [420, 380, 450, 400, 350]
    fig, ax = plt.subplots(figsize=(7, 4.2)); r = ax.bar(d, v, color=BLUE, width=.55); ax.bar_label(r)
    ax.set_ylim(0, 500); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Lunches served", fontweight="bold")
    ax.set_title("Lunches Served in a School Canteen in One Week (illustrative)", fontweight="bold"); save(fig, "b39-meals")


def steps():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.9))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.5, 5.5); ax.set_ylim(-.5, 5.5); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2.5, 2.5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        for col in range(k + 1):
            for row in range(col + 1):
                ax.add_patch(Rectangle((col, row), 1, 1, facecolor=GREEN, edgecolor="black"))
    fig.suptitle("How many squares will Figure 5 have?", fontweight="bold"); save(fig, "b39-steps")


def grid():
    rows = [[2, 3, 5], [4, 5, 19], [6, 3, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b39-grid")


for f in (budget, rate, stipend, meals, steps, grid):
    f()
