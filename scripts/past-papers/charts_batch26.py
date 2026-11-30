"""Charts and figure-series pictures for PE batch 26 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b26-poverty (2022 poverty rate 12.4%; NSB Poverty Analysis Report 2022; World
Bank) and b26-pop2425 (NSB projected population 2024 777,224 and 2025 784,043; NSB Socio-Economic Indicators) with
the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch26.py <out dir>"""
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


def poverty():  # REAL: NSB Poverty Analysis Report 2022; World Bank
    lab, v = ["Poor 12.4%", "Not poor 87.6%"], [12.4, 87.6]
    fig, ax = plt.subplots(figsize=(6.6, 4.4))
    ax.pie(v, labels=lab, colors=[RED, GREEN], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Poverty in Bhutan, 2022 (poverty line Nu. 6,204 per person a month)", fontweight="bold", fontsize=10)
    save(fig, "b26-poverty", "Source: National Statistics Bureau, Poverty Analysis Report 2022; World Bank")


def pop2425():  # REAL: NSB Socio-Economic Indicators (National Population Projection)
    y, v = ["2024", "2025"], [777224, 784043]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(y, v, color=[GREY, BLUE], width=.5); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 900000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Projected Population of Bhutan", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    save(fig, "b26-pop2425", "Source: National Statistics Bureau, Socio-Economic Indicators (National Population Projection)")


def reservoir():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [42, 36, 30, 28, 34, 46]
    fig, ax = plt.subplots(figsize=(7.5, 4.3)); ax.plot(m, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}", (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 55); ax.grid(alpha=.4); ax.set_ylabel("Water depth (m)", fontweight="bold")
    ax.set_title("Water Depth in a Reservoir, January to June", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold"); save(fig, "b26-reservoir")


def diffgrid():
    rows = [[15, 7, 8], [20, 9, 11], [18, None, 5]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b26-diffgrid")


def sectors():
    import math
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        ax.add_patch(Circle((0, 0), 1, fill=False, linewidth=2))
        n = k + 1
        for i in range(n):
            a = math.pi * i / n
            ax.plot([-math.cos(a), math.cos(a)], [-math.sin(a), math.sin(a)], color="black", linewidth=1.8)
    fig.suptitle("Into how many equal sectors will the circle in Figure 5 be divided?", fontweight="bold"); save(fig, "b26-sectors")


for f in (poverty, pop2425, reservoir, diffgrid, sectors):
    f()
