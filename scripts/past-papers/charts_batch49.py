"""Charts and figure-series pictures for PE batch 49 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b49-meat (meat production in Bhutan, 2023, in metric tonnes: pork 1,590; beef 1,475;
chicken 1,165; chevon 231; yak meat 142; fish 43; mutton 22; total 4,668), National Statistics Bureau, Integrated
Agriculture and Livestock Census of Bhutan 2023 (summary, https://nsb.gov.bt/?p=13094), with the source printed on the
chart. (The two real livestock-product tables are in the question stems, not pictures.)
Everything else is illustrative.
Usage: python3 -I charts_batch49.py <out dir>"""
import sys
import math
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


def meat():  # REAL: IALC 2023 (NSB) meat production, MT
    lab = ["Pork", "Beef", "Chicken", "Chevon", "Yak meat", "Fish", "Mutton"]
    v = [1590, 1475, 1165, 231, 142, 43, 22]
    fig, ax = plt.subplots(figsize=(7.6, 4.5)); r = ax.bar(lab, v, color=[RED, BLUE, GOLD, GREEN, GREY, BLUE, GREEN], width=.6)
    ax.bar_label(r, labels=[f"{x:,}" for x in v]); ax.set_ylim(0, 1800); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_ylabel("Production (metric tonnes)", fontweight="bold")
    ax.set_title("Meat Production in Bhutan, 2023", fontweight="bold")
    save(fig, "b49-meat", "Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2023")


def eggs():
    w, v = ["Week 1", "Week 2", "Week 3", "Week 4", "Week 5", "Week 6"], [840, 910, 880, 980, 1050, 1120]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(w, v, marker="o", color=GOLD, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(700, 1200); ax.grid(alpha=.4); ax.set_ylabel("Eggs collected", fontweight="bold"); ax.set_xlabel("Week", fontweight="bold")
    ax.set_title("Eggs Collected at a Poultry Farm (illustrative)", fontweight="bold"); save(fig, "b49-eggs")


def trek():
    t, d = [0, 2, 3, 5], [0, 8, 8, 14]
    fig, ax = plt.subplots(figsize=(7, 4.4)); ax.plot(t, d, marker="o", color=BLUE, linewidth=2)
    ax.set_xlim(0, 5.5); ax.set_ylim(0, 16); ax.set_xticks(range(6)); ax.set_yticks(range(0, 17, 2)); ax.grid(alpha=.4)
    ax.set_xlabel("Time (hours after setting out)", fontweight="bold"); ax.set_ylabel("Distance from camp (km)", fontweight="bold")
    ax.set_title("A Volunteer Team's Walk to a Flooded Village (illustrative)", fontweight="bold"); save(fig, "b49-trek")


def trees():
    k, v = ["Team A", "Team B", "Team C", "Team D", "Team E"], [120, 150, 90, 180, 160]
    fig, ax = plt.subplots(figsize=(7, 4.2)); r = ax.bar(k, v, color=GREEN, width=.55); ax.bar_label(r)
    ax.set_ylim(0, 210); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Saplings planted", fontweight="bold")
    ax.set_title("Saplings Planted by Five Volunteer Teams (illustrative)", fontweight="bold"); save(fig, "b49-trees")


def farm():
    lab = ["Hens 50%", "Cattle 20%", "Goats 15%", "Pigs 10%", "Horses 5%"]
    fig, ax = plt.subplots(figsize=(7, 4.6))
    ax.pie([50, 20, 15, 10, 5], labels=lab, colors=[GOLD, BLUE, GREEN, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("The 600 Animals on a Farm (illustrative)", fontweight="bold"); save(fig, "b49-farm")


def rects():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.9))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.5, 6.5); ax.set_ylim(-.5, 5.5); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(3, 2.5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        for c in range(k + 2):
            for r in range(k + 1):
                ax.add_patch(Rectangle((c, r), 1, 1, facecolor=BLUE, edgecolor="black"))
    fig.suptitle("How many squares will Figure 5 have?", fontweight="bold"); save(fig, "b49-rects")


def wheel():
    vals = [7, 9, 13, 21, None, 69]
    fig, ax = plt.subplots(figsize=(4.2, 4.2)); ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.axis("off")
    for i, val in enumerate(vals):
        a0 = 90 - 60 * (i + 1); ax.add_patch(Wedge((0, 0), 1, a0, a0 + 60, facecolor="white", edgecolor="black", linewidth=2))
        mid = math.radians(a0 + 30)
        ax.text(.62 * math.cos(mid), .62 * math.sin(mid), "?" if val is None else str(val), ha="center", va="center",
                fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.add_patch(Circle((0, 0), .12, color="black"))
    ax.annotate("", xy=(.55, 1.12), xytext=(-.55, 1.12), arrowprops=dict(arrowstyle="->", lw=1.5))
    ax.set_title("Read clockwise from the top. Find the missing number.", fontsize=10, fontweight="bold"); save(fig, "b49-wheel")


for f in (meat, eggs, trek, trees, farm, rects, wheel):
    f()
