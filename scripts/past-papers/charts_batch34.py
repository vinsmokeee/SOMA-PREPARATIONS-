"""Charts and figure-series pictures for PE batch 34 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b34-regional (regional and international tourist arrivals 2017-2019; Tourism Council
of Bhutan, Bhutan Tourism Monitor 2017-2019, reported by The Bhutanese and Business Bhutan) and b34-ports (tourist arrivals
by port of entry, August 2025; Department of Tourism, Monthly Tourism Bulletin August 2025, reported by The Bhutanese)
with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch34.py <out dir>"""
import sys
import matplotlib
import matplotlib.ticker
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, Circle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def regional():  # REAL: Bhutan Tourism Monitor 2017, 2018, 2019 (Tourism Council of Bhutan), via The Bhutanese / Business Bhutan
    y, reg, intl = ["2017", "2018", "2019"], [183287, 202290, 243400], [71417, 71807, 72199]
    fig, ax = plt.subplots(figsize=(7, 4.4)); x = range(len(y)); w = .38
    r1 = ax.bar([i - w / 2 for i in x], reg, w, color=BLUE, label="Regional tourists")
    r2 = ax.bar([i + w / 2 for i in x], intl, w, color=GOLD, label="International tourists")
    ax.bar_label(r1, labels=[f"{v:,}" for v in reg], fontsize=8); ax.bar_label(r2, labels=[f"{v:,}" for v in intl], fontsize=8)
    ax.set_xticks(list(x)); ax.set_xticklabels(y); ax.set_ylim(0, 280000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda v, _: f"{int(v):,}"))
    ax.set_ylabel("Number of arrivals", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_title("Regional and International Tourist Arrivals in Bhutan", fontweight="bold"); ax.legend(fontsize=8, loc="upper left")
    save(fig, "b34-regional", "Source: Tourism Council of Bhutan, Bhutan Tourism Monitor 2017-2019 (reported by The Bhutanese and Business Bhutan)")


def ports():  # REAL: Department of Tourism, Monthly Tourism Bulletin, August 2025 (reported by The Bhutanese); "other" = remainder
    lab = ["Paro (airport)\n4,670", "Phuentsholing\n4,447", "Other entry points\n893"]
    fig, ax = plt.subplots(figsize=(6.5, 4.6))
    ax.pie([4670, 4447, 893], labels=lab, colors=[BLUE, GREEN, GOLD], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Tourist Arrivals by Port of Entry, August 2025\n(total 10,010)", fontweight="bold")
    save(fig, "b34-ports", "Source: Department of Tourism, Monthly Tourism Bulletin, August 2025 (reported by The Bhutanese)")


def occupancy():  # illustrative
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [30, 45, 70, 85, 60, 40]
    fig, ax = plt.subplots(figsize=(6.8, 4.2)); ax.plot(m, v, marker="o", color=RED, linewidth=2)
    for a, b in zip(m, v):
        ax.annotate(f"{b}%", (a, b), textcoords="offset points", xytext=(0, 7), ha="center", fontsize=9)
    ax.set_ylim(0, 100); ax.grid(alpha=.4); ax.set_ylabel("Rooms occupied (%)", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold")
    ax.set_title("Room Occupancy at a Guest House (40 rooms)", fontweight="bold"); save(fig, "b34-occupancy")


def triangle():  # illustrative number puzzle: centre = product of the three corners
    sets = [(2, 3, 4, "24"), (1, 5, 6, "30"), (3, 2, 7, "?")]
    fig, axs = plt.subplots(1, 3, figsize=(9, 3.4))
    for ax, (a, b, c, mid) in zip(axs, sets):
        ax.set_xlim(-.2, 2.2); ax.set_ylim(-.35, 2); ax.set_aspect("equal"); ax.axis("off")
        ax.add_patch(Polygon([(0, 0), (2, 0), (1, 1.73)], closed=True, fill=False, linewidth=2))
        for (x, y, t) in [(1, 1.83, a), (-.08, -.2, b), (2.08, -.2, c)]:
            ax.text(x, y, str(t), ha="center", va="center", fontsize=16, fontweight="bold")
        ax.text(1, .6, mid, ha="center", va="center", fontsize=18, fontweight="bold", color=RED if mid == "?" else "black")
    fig.suptitle("Find the missing number.", fontweight="bold"); save(fig, "b34-triangle")


def dots():  # illustrative figure series: Figure n is a rectangle of n rows and n + 1 columns of dots
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.9))
    for k, ax in enumerate(axs, 1):
        ax.set_xlim(-.6, 5.6); ax.set_ylim(-.6, 4.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k}", fontsize=10)
        if k == 5:
            ax.text(2.5, 2, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        for r in range(k):
            for c in range(k + 1):
                ax.add_patch(Circle((c, 4 - r), .3, facecolor=BLUE, edgecolor="black"))
    fig.suptitle("How many dots will Figure 5 have?", fontweight="bold"); save(fig, "b34-dots")


for f in (regional, ports, occupancy, triangle, dots):
    f()
