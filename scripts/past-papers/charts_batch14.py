"""Charts and figure-series pictures for PE batch 14 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b14-election uses the 2024 National Assembly general-round results, with the
source printed on the chart; the tourism table is in the question text. Everything else is illustrative.
Usage: python3 -I charts_batch14.py <out dir>"""
import math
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


def election():  # REAL: Election Commission of Bhutan (GE results, 10 Jan 2024); Al Jazeera; International IDEA
    fig, ax = plt.subplots(figsize=(6.8, 4.6))
    ax.pie([30, 17], labels=["PDP\n30 seats", "BTP\n17 seats"],
           colors=[BLUE, GOLD], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("National Assembly Seats Won, General Round, 9 January 2024\n(47 seats)", fontweight="bold")
    fig.text(.5, .07, "PDP = People's Democratic Party    BTP = Bhutan Tendrel Party", ha="center", fontsize=9)
    save(fig, "b14-election", "Source: Election Commission of Bhutan; Al Jazeera; International IDEA")


def museum():
    d, v = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat"], [120, 90, 140, 110, 180, 260]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); r = ax.bar(d, v, color=GREY, width=.6); ax.bar_label(r)
    ax.set_ylim(0, 300); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("Visitors to a Museum in One Week", fontweight="bold"); ax.set_xlabel("Day", fontweight="bold"); save(fig, "b14-museum")


def temps():
    t, v = ["6 AM", "9 AM", "12 noon", "3 PM", "6 PM", "9 PM"], [2, 6, 12, 13, 8, 4]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); ax.plot(t, v, marker="o", color=RED, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val} °C", (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 16); ax.grid(alpha=.4)
    ax.set_title("Temperature During One Day in a Mountain Town", fontweight="bold"); ax.set_xlabel("Time", fontweight="bold"); save(fig, "b14-temps")


def corners():
    data = [(2, 4, 6, 8, 10), (1, 3, 5, 7, 8), (3, 5, 7, 9, 12), (4, 6, 8, 10, None)]
    fig, axs = plt.subplots(1, 4, figsize=(9, 2.8))
    for k, (ax, (a, b, c, d, m)) in enumerate(zip(axs, data)):
        ax.set_xlim(-.2, 2.2); ax.set_ylim(-.2, 2.2); ax.set_aspect("equal"); ax.axis("off")
        ax.add_patch(Rectangle((0, 0), 2, 2, fill=False, linewidth=2)); ax.set_title(f"Figure {k + 1}", fontsize=10)
        for (x, y), t in zip([(.25, 1.75), (1.75, 1.75), (.25, .25), (1.75, .25)], (a, b, c, d)):
            ax.text(x, y, str(t), ha="center", va="center", fontsize=13, fontweight="bold")
        ax.text(1, 1, "?" if m is None else str(m), ha="center", va="center", fontsize=18, fontweight="bold", color=RED)
    fig.suptitle("Find the number in the middle of Figure 4.", fontweight="bold"); save(fig, "b14-corners")


def clocks():
    times = [(1, 0), (2, 30), (4, 0), (5, 30), None]
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.6))
    for k, (ax, tm) in enumerate(zip(axs, times)):
        ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        ax.add_patch(Circle((0, 0), 1, fill=False, linewidth=2))
        if tm is None:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        for h in range(12):
            a = math.pi / 2 - 2 * math.pi * h / 12
            ax.plot([.85 * math.cos(a), math.cos(a)], [.85 * math.sin(a), math.sin(a)], color="black", linewidth=1.5)
        hh, mm = tm
        ah = math.pi / 2 - 2 * math.pi * ((hh % 12) + mm / 60) / 12; am = math.pi / 2 - 2 * math.pi * mm / 60
        ax.plot([0, .5 * math.cos(ah)], [0, .5 * math.sin(ah)], color="black", linewidth=4)
        ax.plot([0, .8 * math.cos(am)], [0, .8 * math.sin(am)], color="black", linewidth=2)
    fig.suptitle("What time will the clock in Figure 5 show?", fontweight="bold"); save(fig, "b14-clocks")


for f in (election, museum, temps, corners, clocks):
    f()
