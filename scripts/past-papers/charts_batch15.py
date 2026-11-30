"""Charts and figure-series pictures for PE batch 15 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b15-elections uses National Assembly results (2013, 2018, 2024), with the source
printed on the chart; the hydropower timeline table is in the question text. Everything else is illustrative.
Usage: python3 -I charts_batch15.py <out dir>"""
import math
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def elections():  # REAL: Wikipedia election pages; Al Jazeera (2013, 2018); IFES ElectionGuide; ECB (2024)
    yrs = ["2013", "2018", "2024"]; win, opp = [32, 30, 30], [15, 17, 17]
    wl, ol = ["PDP", "DNT", "PDP"], ["DPT", "DPT", "BTP"]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); x = range(3)
    r1 = ax.bar([i - .2 for i in x], win, .4, color=BLUE, label="Ruling party"); r2 = ax.bar([i + .2 for i in x], opp, .4, color=GOLD, label="Opposition party")
    ax.bar_label(r1, labels=[f"{p} {v}" for p, v in zip(wl, win)]); ax.bar_label(r2, labels=[f"{p} {v}" for p, v in zip(ol, opp)])
    ax.set_xticks(list(x), yrs); ax.set_ylim(0, 40); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("National Assembly Seats Won (47 seats)", fontweight="bold"); ax.set_xlabel("Election year", fontweight="bold")
    ax.legend(loc="upper right", frameon=False)
    save(fig, "b15-elections", "Source: Election Commission of Bhutan; Al Jazeera; IFES ElectionGuide")


def savings():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [10, 12, 15, 13, 18, 22]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); ax.plot(m, v, marker="o", color=GREEN, linewidth=2)
    for i, val in enumerate(v): ax.annotate(str(val), (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 26); ax.grid(alpha=.4)
    ax.set_title("Money in Pema's Savings Account (Nu. thousand)", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold"); save(fig, "b15-savings")


def captain():
    lab, v = ["Dechen 40%", "Karma 35%", "Sonam 20%", "Spoilt votes 5%"], [40, 35, 20, 5]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[BLUE, GOLD, GREEN, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Votes in a School Captain Election (600 votes)", fontweight="bold"); save(fig, "b15-captain")


def products():
    data = [(2, 3, 6), (4, 5, 20), (3, 7, 21), (6, 4, None)]
    fig, axs = plt.subplots(1, 4, figsize=(9, 2.8))
    for k, (ax, (a, b, c)) in enumerate(zip(axs, data)):
        ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1.1, 1.5); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        ax.add_patch(Polygon([(0, 1.0), (-1.0, -.7), (1.0, -.7)], closed=True, fill=False, linewidth=2))
        ax.text(0, 1.25, "?" if c is None else str(c), ha="center", va="center", fontsize=15, fontweight="bold", color=RED)
        ax.text(-1.05, -.95, str(a), ha="center", va="center", fontsize=14, fontweight="bold")
        ax.text(1.05, -.95, str(b), ha="center", va="center", fontsize=14, fontweight="bold")
    fig.suptitle("Find the number at the top of Figure 4.", fontweight="bold"); save(fig, "b15-products")


def hexagons():
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        pts = [(math.cos(math.pi / 2 + i * math.pi / 3), math.sin(math.pi / 2 + i * math.pi / 3)) for i in range(6)]
        for i in range(6):
            ax.add_patch(Polygon([(0, 0), pts[i], pts[(i + 1) % 6]], closed=True, facecolor="#555555" if i < k + 1 else "white", edgecolor="black", linewidth=1.5))
    fig.suptitle("How many of the six parts will be shaded in Figure 5?", fontweight="bold"); save(fig, "b15-hexagons")


for f in (elections, savings, captain, products, hexagons):
    f()
