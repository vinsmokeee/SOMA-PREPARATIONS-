"""Charts and figure-series pictures for PE batch 16 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b16-tourism and b16-budget use published data, with the source printed on the chart.
Everything else is illustrative. Usage: python3 -I charts_batch16.py <out dir>"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, Rectangle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def tourism():  # REAL: NSB (2019); The Bhutanese (2023, 2024); Department of Tourism, Tashel Melong 2025 (2025)
    y, v = ["2019", "2023", "2024", "2025"], [315599, 103066, 145065, 209376]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); ax.plot(y, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(0, 360000); ax.grid(alpha=.4); ax.yaxis.set_major_formatter(plt.FuncFormatter(lambda x, _: f"{int(x):,}"))
    ax.set_title("Tourist Arrivals in Bhutan", fontweight="bold"); ax.set_xlabel("Year (2020–2022 not shown)", fontweight="bold")
    save(fig, "b16-tourism", "Source: NSB (2019); The Bhutanese (2023, 2024); Department of Tourism, Tashel Melong 2025 (2025)")


def budget():  # REAL: The Bhutanese; BBS; Ministry of Finance
    lab, v = ["FY 2025–26\nappropriation", "FY 2025–26\nestimated spending", "FY 2026–27\nappropriation"], [138.5, 119.2, 153.3]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); r = ax.bar(lab, v, color=[BLUE, GREY, BLUE], width=.55); ax.bar_label(r, labels=[f"{x}" for x in v])
    ax.set_ylim(0, 175); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("Bhutan's National Budget (Nu. billion)", fontweight="bold")
    save(fig, "b16-budget", "Source: The Bhutanese; BBS; Ministry of Finance Budget Report FY 2025-26")


def landuse():
    lab, v = ["Forest 55%", "Farmland 25%", "Pasture 12%", "Settlement 8%"], [55, 25, 12, 8]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[GREEN, GOLD, BLUE, RED], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Land Use in a Gewog of 800 Acres", fontweight="bold"); save(fig, "b16-landuse")


def dotgrid():
    fig, axs = plt.subplots(1, 5, figsize=(10.5, 2.8))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.5, 6.5); ax.set_ylim(-.5, 5.5); ax.set_aspect("equal"); ax.set_xticks([]); ax.set_yticks([])
        for s in ax.spines.values(): s.set_linewidth(1.5)
        ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(3, 2.5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        rows, cols = k + 1, k + 2
        for r in range(rows):
            for c in range(cols):
                ax.plot(c + (6 - (cols - 1)) / 2, r + (5 - (rows - 1)) / 2, "o", color="black", markersize=7)
    fig.suptitle("How many dots will Figure 5 have?", fontweight="bold"); save(fig, "b16-dotgrid")


def path():
    order = [(0, 2), (1, 2), (2, 2), (2, 1)]  # top-left, top-middle, top-right, middle-right (clockwise round the edge)
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.set_xticks([]); ax.set_yticks([]); ax.set_title(f"Figure {k + 1}", fontsize=10)
        for i in range(3):
            for j in range(3):
                ax.add_patch(Rectangle((i, j), 1, 1, fill=False, linewidth=1.5))
        if k == 4:
            ax.text(1.5, 1.5, "?", ha="center", va="center", fontsize=28, fontweight="bold"); continue
        x, y = order[k]; ax.add_patch(Circle((x + .5, y + .5), .3, color="black"))
    fig.suptitle("The dot moves the same way each time. Where will it be in Figure 5?", fontweight="bold", fontsize=10); save(fig, "b16-path")


for f in (tourism, budget, landuse, dotgrid, path):
    f()
