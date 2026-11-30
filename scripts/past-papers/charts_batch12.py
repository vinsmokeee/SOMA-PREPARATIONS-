"""Charts and figure-series pictures for PE batch 12 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b12-hydro uses published installed capacities, with the source printed on the
chart; the population table is in the question text. Everything else is illustrative.
Usage: python3 -I charts_batch12.py <out dir>"""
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


def hydro():  # REAL: Druk Green Power Corporation corporate profile 2024; Wikipedia; Embassy of India, Thimphu
    p, v = ["Tala", "Mangdechhu", "Chhukha", "Dagachhu", "Kurichhu"], [1020, 720, 336, 126, 60]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); r = ax.bar(p, v, color=BLUE, width=.6); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 1150); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("Installed Capacity of Five Hydropower Plants (MW)", fontweight="bold"); ax.set_xlabel("Power plant", fontweight="bold")
    save(fig, "b12-hydro", "Source: Druk Green Power Corporation, Corporate Profile 2024; Embassy of India, Thimphu")


def rice():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [48, 50, 54, 60, 58, 60]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); ax.plot(m, v, marker="o", color=GOLD, linewidth=2)
    for i, val in enumerate(v): ax.annotate(str(val), (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 70); ax.grid(alpha=.4)
    ax.set_title("Price of Rice at a Market (Nu. per kg)", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold"); save(fig, "b12-rice")


def day():
    lab, v = ["Sleep 8 h", "School 7 h", "Homework 3 h", "Play 2 h", "Other 4 h"], [8, 7, 3, 2, 4]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[BLUE, GOLD, GREEN, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How a Student Spends a 24-hour Day", fontweight="bold"); save(fig, "b12-day")


def pyramid():
    rows = [[2, 5, 3, 4], [7, 8, 7], [15, 15], [None]]
    fig, ax = plt.subplots(figsize=(6, 3.6)); ax.set_xlim(0, 4); ax.set_ylim(0, 4); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        x0 = r * .5
        for i, val in enumerate(row):
            ax.add_patch(Rectangle((x0 + i, r * .9), 1, .9, fill=False, linewidth=2))
            ax.text(x0 + i + .5, r * .9 + .45, "?" if val is None else str(val), ha="center", va="center", fontsize=16, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Each brick is the sum of the two bricks below it.", fontweight="bold"); save(fig, "b12-pyramid")


def circles():
    fig, axs = plt.subplots(1, 5, figsize=(9.5, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.set_xticks([]); ax.set_yticks([])
        for s in ax.spines.values(): s.set_linewidth(1.5)
        ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        ax.add_patch(Circle((0, 0), 1, fill=False, linewidth=2))
        parts = [2, 4, 6, 8][k]
        if parts > 1:
            for i in range(parts):
                a = math.pi / 2 + 2 * math.pi * i / parts
                ax.plot([0, math.cos(a)], [0, math.sin(a)], color="black", linewidth=2)
    fig.suptitle("Into how many equal parts will the circle in Figure 5 be divided?", fontweight="bold", fontsize=10); save(fig, "b12-circles")


for f in (hydro, rice, day, pyramid, circles):
    f()
