"""Charts and figure-series pictures for PE batch 11 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b11-markets and b11-budget use published data, with the source printed on the chart.
Everything else is illustrative. Usage: python3 -I charts_batch11.py <out dir>"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, Polygon, Rectangle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def markets():  # REAL: Department of Tourism, Tashel Melong 2025 (via Daily Bhutan); The Bhutanese (2024)
    groups = ["2024", "2025"]; india, other = [94280, 130299], [50785, 79077]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); x = range(2)
    r1 = ax.bar([i - .2 for i in x], india, .4, color=GOLD, label="India"); r2 = ax.bar([i + .2 for i in x], other, .4, color=GREEN, label="Other countries")
    ax.bar_label(r1, labels=[f"{v:,}" for v in india]); ax.bar_label(r2, labels=[f"{v:,}" for v in other])
    ax.set_xticks(list(x), groups); ax.set_ylim(0, 150000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.yaxis.set_major_formatter(plt.FuncFormatter(lambda v, _: f"{int(v):,}"))
    ax.set_title("Tourist Arrivals in Bhutan by Market", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.legend(loc="upper left", frameon=False)
    save(fig, "b11-markets", "Source: Department of Tourism (Tashel Melong 2025), reported by Daily Bhutan; The Bhutanese")


def budget():  # REAL: Ministry of Finance, Budget Report FY 2025-26; The Bhutanese
    lab, v = ["Recurrent\nNu 58,481.2 million", "Capital\nNu 60,730.1 million"], [58481.2, 60730.1]
    fig, ax = plt.subplots(figsize=(6.5, 4.6))
    ax.pie(v, labels=lab, colors=[BLUE, RED], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Bhutan's Estimated Expenditure, FY 2025–26\n(total Nu 119,211.3 million)", fontweight="bold")
    save(fig, "b11-budget", "Source: Ministry of Finance, Budget Report FY 2025-26; The Bhutanese")


def clinic():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [120, 140, 180, 160, 150, 210]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); ax.plot(m, v, marker="o", color=RED, linewidth=2)
    for i, val in enumerate(v): ax.annotate(str(val), (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 240); ax.grid(alpha=.4)
    ax.set_title("Patients Seen at a Health Centre", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold"); save(fig, "b11-clinic")


def frame(ax, k, last):
    ax.set_xticks([]); ax.set_yticks([]); ax.set_aspect("equal")
    for s in ax.spines.values(): s.set_linewidth(1.5)
    ax.set_title(f"Figure {k + 1}", fontsize=10)
    if last: ax.text(.5, .5, "?", ha="center", va="center", fontsize=30, fontweight="bold", transform=ax.transAxes)


def triangles():
    data = [(2, 3, 4, 9), (1, 5, 6, 12), (3, 3, 7, 13), (4, 6, 8, None)]
    fig, axs = plt.subplots(1, 4, figsize=(8.5, 2.8))
    for k, (ax, (a, b, c, d)) in enumerate(zip(axs, data)):
        ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1.05, 1.5); ax.set_xticks([]); ax.set_yticks([]); ax.set_aspect("equal")
        for s in ax.spines.values(): s.set_visible(False)
        ax.set_title(f"Figure {k + 1}", fontsize=10)
        ax.add_patch(Polygon([(0, 1.1), (-1.05, -.75), (1.05, -.75)], closed=True, fill=False, linewidth=2))
        for (x, y), t in zip([(0, 1.32), (-1.2, -.9), (1.2, -.9)], (a, b, c)):
            ax.text(x, y, str(t), ha="center", va="center", fontsize=14, fontweight="bold")
        ax.text(0, -.05, "?" if d is None else str(d), ha="center", va="center", fontsize=18, fontweight="bold", color=RED)
    fig.suptitle("Find the number that goes in the middle of Figure 4.", fontweight="bold"); save(fig, "b11-triangles")


def cycle():
    fig, axs = plt.subplots(1, 5, figsize=(9.5, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(0, 2); ax.set_ylim(0, 2); frame(ax, k, k == 4)
        if k == 4: continue
        shape = ["square", "circle", "triangle"][k % 3]
        if shape == "square": ax.add_patch(Rectangle((.45, .45), 1.1, 1.1, fill=False, linewidth=2.5))
        elif shape == "circle": ax.add_patch(Circle((1, 1), .6, fill=False, linewidth=2.5))
        else: ax.add_patch(Polygon([(1, 1.65), (.35, .4), (1.65, .4)], closed=True, fill=False, linewidth=2.5))
    fig.suptitle("Which shape comes next in Figure 5?", fontweight="bold"); save(fig, "b11-cycle")


for f in (markets, budget, clinic, triangles, cycle):
    f()
