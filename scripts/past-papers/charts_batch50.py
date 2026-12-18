"""Charts and figure-series pictures for PE batch 50 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b50-passengers (air passengers carried by airlines registered in Bhutan, domestic and
international, 2019-2023: 276,092; 48,825; 22,380; 130,457 (130,456.7 rounded); 189,878; ICAO Civil Aviation Statistics
as published by the World Bank, World Development Indicators IS.AIR.PSGR) with the source printed on the chart.
The Drukair 2022/2023 flights-and-passengers table is in the question text (no picture). Everything else is illustrative.
Usage: python3 -I charts_batch50.py <out dir>"""
import sys
import math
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


def passengers():  # REAL: ICAO via World Bank WDI IS.AIR.PSGR
    y, v = ["2019", "2020", "2021", "2022", "2023"], [276092, 48825, 22380, 130457, 189878]
    fig, ax = plt.subplots(figsize=(7.4, 4.5)); ax.plot(y, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v):
        ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(0, 320000); ax.grid(alpha=.4); ax.set_xlabel("Year", fontweight="bold")
    ax.set_ylabel("Passengers carried", fontweight="bold")
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, _: f"{int(x):,}"))
    ax.set_title("Air Passengers Carried by Bhutan's Airlines\n(domestic and international)", fontweight="bold")
    save(fig, "b50-passengers", "Source: ICAO Civil Aviation Statistics, via World Bank, World Development Indicators (air transport, passengers carried)")


def flights():
    d, v = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"], [8, 6, 10, 7, 12, 14, 6]
    fig, ax = plt.subplots(figsize=(7.2, 4.2)); r = ax.bar(d, v, color=BLUE, width=.55); ax.bar_label(r)
    ax.set_ylim(0, 16); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Number of flights", fontweight="bold")
    ax.set_title("Departing Flights at an Airport in One Week (illustrative)", fontweight="bold"); save(fig, "b50-flights")


def cargo():
    qs = ["Q1", "Q2", "Q3", "Q4"]; imp, exp = [120, 135, 150, 95], [40, 45, 30, 35]
    fig, ax = plt.subplots(figsize=(7.2, 4.3)); x = range(4); w = .36
    r1 = ax.bar([i - w / 2 for i in x], imp, w, color=BLUE, label="Imports"); r2 = ax.bar([i + w / 2 for i in x], exp, w, color=GOLD, label="Exports")
    ax.bar_label(r1); ax.bar_label(r2); ax.set_xticks(list(x)); ax.set_xticklabels(qs); ax.set_ylim(0, 175); ax.legend()
    ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Air cargo (tonnes)", fontweight="bold"); ax.set_xlabel("Quarter of the year", fontweight="bold")
    ax.set_title("Air Cargo Handled at an Airport, by Quarter (illustrative)", fontweight="bold"); save(fig, "b50-cargo")


def purpose():
    lab = ["Tourism 45%", "Business 20%", "Study 15%", "Visiting family 12%", "Medical 8%"]; v = [45, 20, 15, 12, 8]
    fig, ax = plt.subplots(figsize=(7, 4.6))
    ax.pie(v, labels=lab, colors=[GREEN, BLUE, GOLD, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Purpose of Travel of the 200 Passengers on One Flight\n(illustrative)", fontweight="bold"); save(fig, "b50-purpose")


def drive():
    t, d = [0, 30, 45, 75], [0, 20, 20, 50]
    fig, ax = plt.subplots(figsize=(7, 4.3)); ax.plot(t, d, marker="o", color=RED, linewidth=2)
    ax.set_xticks(range(0, 90, 15)); ax.set_yticks(range(0, 60, 10)); ax.set_xlim(0, 80); ax.set_ylim(0, 55); ax.grid(alpha=.4)
    ax.set_xlabel("Time (minutes after leaving home)", fontweight="bold"); ax.set_ylabel("Distance from home (km)", fontweight="bold")
    ax.set_title("A Car Journey to the Airport (illustrative)", fontweight="bold"); save(fig, "b50-drive")


def triangles():
    data = [(5, 3, 4, 11), (6, 4, 2, 22), (7, 3, 5, None)]
    fig, axs = plt.subplots(1, 3, figsize=(9, 3.2))
    for ax, (a, b, c, mid) in zip(axs, data):
        ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1, 1.5); ax.set_aspect("equal"); ax.axis("off")
        ax.add_patch(Polygon([(0, 1.2), (-1.1, -.7), (1.1, -.7)], closed=True, fill=False, linewidth=2))
        ax.text(0, 1.32, str(a), ha="center", fontsize=16, fontweight="bold")
        ax.text(-1.2, -.95, str(b), ha="center", fontsize=16, fontweight="bold"); ax.text(1.2, -.95, str(c), ha="center", fontsize=16, fontweight="bold")
        ax.text(0, -.05, "?" if mid is None else str(mid), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if mid is None else "black")
    fig.suptitle("Find the missing number.", fontweight="bold"); save(fig, "b50-triangles")


def dots():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.9))
    for k, ax in enumerate(axs):
        n = k + 1
        ax.set_xlim(-.8, 5.8); ax.set_ylim(-.8, 5.8); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {n}", fontsize=10)
        if n == 5:
            ax.text(2.5, 2.5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        for r in range(n):
            for c in range(n):
                ax.plot(c, r, "o", color=BLUE, markersize=9)
        ax.plot(n, n, "o", color=RED, markersize=9)
    fig.suptitle("How many dots in all will Figure 5 have?", fontweight="bold"); save(fig, "b50-dots")


for f in (passengers, flights, cargo, purpose, drive, dots, triangles):
    f()
