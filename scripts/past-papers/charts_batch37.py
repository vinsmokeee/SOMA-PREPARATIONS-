"""Charts and figure-series pictures for PE batch 37 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b37-dzpop (2017 census populations of Thimphu 138,736, Chhukha 68,966, Samtse
62,590, Paro 46,316 and Sarpang 46,004; NSB Population and Housing Census of Bhutan 2017) with the source printed on the
chart; the age-structure table (NSB projections) is in the question text. Everything else is illustrative.
Usage: python3 -I charts_batch37.py <out dir>"""
import sys
import matplotlib
import matplotlib.ticker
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


def dzpop():  # REAL: NSB, Population and Housing Census of Bhutan 2017
    k, v = ["Thimphu", "Chhukha", "Samtse", "Paro", "Sarpang"], [138736, 68966, 62590, 46316, 46004]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); r = ax.bar(k, v, color=[BLUE, GREEN, GOLD, RED, GREY], width=.6); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 160000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Population", fontweight="bold")
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Population of Five Dzongkhags, Census 2017", fontweight="bold"); ax.set_xlabel("Dzongkhag", fontweight="bold")
    save(fig, "b37-dzpop", "Source: National Statistics Bureau, Population and Housing Census of Bhutan 2017")


def rain():
    m, v = ["Apr", "May", "Jun", "Jul", "Aug", "Sep"], [120, 280, 650, 880, 760, 450]
    fig, ax = plt.subplots(figsize=(7.5, 4.3)); ax.plot(m, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}", (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 1000); ax.grid(alpha=.4); ax.set_ylabel("Rainfall (mm)", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold")
    ax.set_title("Monthly Rainfall at a Town in Southern Bhutan (illustrative)", fontweight="bold"); save(fig, "b37-rain")


def water():
    lab, v = ["Piped 55%", "Spring 25%", "Stream 15%", "Rainwater tank 5%"], [55, 25, 15, 5]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[BLUE, GREEN, GOLD, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Main Source of Drinking Water for 240 Households in a Gewog", fontweight="bold", fontsize=10); save(fig, "b37-water")


def truck():
    t, d = [0, 2, 2.5, 4], [0, 80, 80, 140]
    fig, ax = plt.subplots(figsize=(7, 4.3)); ax.plot(t, d, color=RED, linewidth=2, marker="o")
    ax.set_xlim(0, 4.5); ax.set_ylim(0, 160); ax.set_xticks([0, .5, 1, 1.5, 2, 2.5, 3, 3.5, 4]); ax.grid(alpha=.4)
    ax.set_xlabel("Time (hours)", fontweight="bold"); ax.set_ylabel("Distance from start (km)", fontweight="bold")
    ax.set_title("A Truck's Journey", fontweight="bold"); save(fig, "b37-truck")


def sticks():
    fig, axs = plt.subplots(1, 5, figsize=(12, 2.4), gridspec_kw={"width_ratios": [1, 2, 3, 4, 2]})
    for k, ax in enumerate(axs):
        ax.set_aspect("equal"); ax.axis("off")
        if k == 4:
            ax.set_xlim(0, 2); ax.set_ylim(-.3, 1.3); ax.text(1, .5, "Figure 6\n?", ha="center", va="center", fontsize=16, fontweight="bold"); continue
        n = k + 1; ax.set_xlim(-.2, n + .2); ax.set_ylim(-.3, 1.3); ax.set_title(f"Figure {n}", fontsize=10)
        for i in range(n + 1):
            ax.plot([i, i], [0, 1], color="#8b5a2b", linewidth=3)
        for i in range(n):
            ax.plot([i, i + 1], [0, 0], color="#8b5a2b", linewidth=3); ax.plot([i, i + 1], [1, 1], color="#8b5a2b", linewidth=3)
    fig.suptitle("How many matchsticks will Figure 6 need?", fontweight="bold"); save(fig, "b37-sticks")


def stairs():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.8))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.3, 4.3); ax.set_ylim(-.3, 4.3); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2, 2, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        n = k + 1
        for col in range(n):
            for row in range(n - col):
                ax.add_patch(Rectangle((col, row), 1, 1, facecolor=GREEN, edgecolor="black"))
    fig.suptitle("How many squares will Figure 5 have?", fontweight="bold"); save(fig, "b37-stairs")


for f in (dzpop, rain, water, truck, sticks, stairs):
    f()
