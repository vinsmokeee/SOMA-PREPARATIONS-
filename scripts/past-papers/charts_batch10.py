"""Charts and figure-series pictures for PE batch 10 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b10-tourists and b10-markets use published tourism data, with the source printed
on the chart. Everything else is illustrative. Usage: python3 -I charts_batch10.py <out dir>"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name):
    fig.tight_layout(); fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def tourists():  # REAL: Department of Tourism, Tashel Melong 2025; The Bhutanese (2023, 2024)
    y, v = ["2023", "2024", "2025"], [103066, 145065, 209376]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); r = ax.bar(y, v, color=BLUE, width=.55); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 240000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.yaxis.set_major_formatter(plt.FuncFormatter(lambda x, _: f"{int(x):,}"))
    ax.set_title("Tourist Arrivals in Bhutan", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    fig.text(.01, .01, "Source: Department of Tourism (Tashel Melong 2025); The Bhutanese", fontsize=8, color="#555")
    fig.tight_layout(rect=(0, .04, 1, 1)); fig.savefig(f"{OUT}/b10-tourists.png", dpi=110); plt.close(fig)


def markets():  # REAL: The Bhutanese; Daily Bhutan (Department of Tourism data), 2024
    lab, v = ["India", "Other countries"], [94280, 50785]
    fig, ax = plt.subplots(figsize=(6.5, 4.6))
    ax.pie(v, labels=[f"{l}\n{n:,}" for l, n in zip(lab, v)], colors=[GOLD, GREEN], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Tourist Arrivals in Bhutan, 2024 (total 145,065)", fontweight="bold")
    fig.text(.01, .01, "Source: Department of Tourism data, reported by The Bhutanese and Daily Bhutan", fontsize=8, color="#555")
    fig.tight_layout(rect=(0, .04, 1, 1)); fig.savefig(f"{OUT}/b10-markets.png", dpi=110); plt.close(fig)


def library():
    m, b, g = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [40, 45, 35, 50, 55, 60], [52, 48, 52, 58, 60, 70]
    fig, ax = plt.subplots(figsize=(7.5, 4.2))
    ax.plot(m, b, marker="o", color=BLUE, linewidth=2, label="Boys"); ax.plot(m, g, marker="s", color=RED, linewidth=2, label="Girls")
    for i, (y1, y2) in enumerate(zip(b, g)):
        ax.annotate(str(y1), (i, y1), textcoords="offset points", xytext=(0, -15), ha="center", color=BLUE)
        ax.annotate(str(y2), (i, y2), textcoords="offset points", xytext=(0, 8), ha="center", color=RED)
    ax.set_ylim(0, 80); ax.grid(alpha=.4); ax.legend(frameon=False, loc="lower right")
    ax.set_title("Library Books Borrowed by Boys and Girls", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold"); save(fig, "b10-library")


def frame(ax, k, last):
    ax.set_xticks([]); ax.set_yticks([]); ax.set_aspect("equal")
    for s in ax.spines.values(): s.set_linewidth(1.5)
    ax.set_title(f"Figure {k + 1}", fontsize=10)
    if last: ax.text(.5, .5, "?", ha="center", va="center", fontsize=30, fontweight="bold", transform=ax.transAxes)


def borders():
    fig, axs = plt.subplots(1, 5, figsize=(9.5, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(0, 7); ax.set_ylim(0, 7); frame(ax, k, k == 4)
        if k == 4: continue
        n = k + 3; s = 6.0 / 6; x0 = (7 - n * s) / 2
        for i in range(n):
            for j in range(n):
                edge = i in (0, n - 1) or j in (0, n - 1)
                ax.add_patch(Rectangle((x0 + i * s, x0 + j * s), s, s, facecolor="#555555" if edge else "white", edgecolor="black", linewidth=.8))
    fig.suptitle("How many shaded squares will Figure 5 have?", fontweight="bold"); save(fig, "b10-borders")


def letterf():
    fig, axs = plt.subplots(1, 5, figsize=(9.5, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(0, 1); ax.set_ylim(0, 1); frame(ax, k, k == 4)
        if k == 4: continue
        ax.text(.5, .5, "F", ha="center", va="center", fontsize=54, fontweight="bold", rotation=-90 * k, family="DejaVu Sans")
    fig.suptitle("The letter turns in the same way each time. How will it look in Figure 5?", fontweight="bold", fontsize=10); save(fig, "b10-letterf")


for f in (tourists, markets, library, borders, letterf):
    f()
