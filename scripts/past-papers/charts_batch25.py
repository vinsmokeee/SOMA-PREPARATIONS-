"""Charts and figure-series pictures for PE batch 25 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b25-pop (population: 2017 census 727,145; NSB projections 2025 784,043 and
2047 883,866) and b25-pop2025 (2025 projected males 407,663 / females 376,380; NSB Socio-Economic Indicators Q2 2025;
The Bhutanese) with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch25.py <out dir>"""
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


def pop():  # REAL: NSB PHCB 2017; NSB National Population Projection 2017-2047
    y, v = ["2017\n(census)", "2025\n(projected)", "2047\n(projected)"], [727145, 784043, 883866]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); ax.plot(y, v, marker="o", color=GREEN, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(600000, 950000); ax.grid(alpha=.4)
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Population of Bhutan: Census and NSB Projections", fontweight="bold")
    save(fig, "b25-pop", "Source: National Statistics Bureau (Census 2017; National Population Projection 2017-2047)")


def pop2025():  # REAL: NSB Socio-Economic Indicators Q2 2025 (projection)
    k, v = ["Male", "Female"], [407663, 376380]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(k, v, color=[BLUE, RED], width=.5); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 470000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Projected Population of Bhutan by Sex, 2025 (total 784,043)", fontweight="bold")
    save(fig, "b25-pop2025", "Source: National Statistics Bureau, Socio-Economic Indicators Q2 2025 (projection)")


def votes():
    lab, v = ["Candidate A 40%", "Candidate B 30%", "Candidate C 20%", "Invalid 10%"], [40, 30, 20, 10]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[BLUE, GOLD, GREEN, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("600 Votes Cast for School Captain", fontweight="bold"); save(fig, "b25-votes")


def squares():
    data = [(2, "4"), (3, "9"), (4, "16"), (5, "?")]
    fig, axs = plt.subplots(1, 4, figsize=(9, 2.4))
    for ax, (a, b) in zip(axs, data):
        ax.set_xlim(0, 2); ax.set_ylim(0, 1); ax.set_aspect("equal"); ax.axis("off")
        ax.add_patch(Rectangle((0, 0), 1, 1, fill=False, linewidth=2)); ax.add_patch(Rectangle((1, 0), 1, 1, fill=False, linewidth=2))
        ax.text(.5, .5, str(a), ha="center", va="center", fontsize=18, fontweight="bold")
        ax.text(1.5, .5, b, ha="center", va="center", fontsize=18, fontweight="bold", color=RED if b == "?" else "black")
    fig.suptitle("Each pair follows the same rule. Find the missing number.", fontweight="bold", fontsize=10); save(fig, "b25-pairs")


def clocks():
    import math
    times = [(12, 0), (1, 30), (3, 0), (4, 30)]
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        ax.add_patch(Circle((0, 0), 1, fill=False, linewidth=2))
        for h in range(12):
            a = math.radians(90 - 30 * h); ax.plot([.85 * math.cos(a), math.cos(a)], [.85 * math.sin(a), math.sin(a)], color="black", linewidth=1.5)
        h, m = times[k]
        ha = math.radians(90 - (30 * (h % 12) + m / 2)); ma = math.radians(90 - 6 * m)
        ax.plot([0, .5 * math.cos(ha)], [0, .5 * math.sin(ha)], color="black", linewidth=4)
        ax.plot([0, .8 * math.cos(ma)], [0, .8 * math.sin(ma)], color="black", linewidth=2)
    fig.suptitle("Each clock is 1 hour 30 minutes later. What time will Figure 5 show?", fontweight="bold"); save(fig, "b25-clocks")


for f in (pop, pop2025, votes, squares, clocks):
    f()
