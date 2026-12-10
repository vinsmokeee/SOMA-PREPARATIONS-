"""Charts and figure-series pictures for PE batch 33 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026), area EDUCATION, with the source printed on the chart:
- b33-schools: government schools by level, 2024:
  HSS 78, MSS 63, LSS 32, PS 318 = 491. National Statistics Bureau, Socio-Economic Indicators, 4th quarter 2024
  (education data from the Ministry of Education and Skills Development, Annual Education Statistics 2024).
- b33-enrol: students in schools and institutes 2022 = 190,621 and 2023 = 182,137 (fall of 8,484). Ministry of Education and
  Skills Development, Annual Education Statistics 2023 (reported by Business Bhutan).
Everything else is illustrative.
Usage: python3 -I charts_batch33.py <out dir>"""
import sys
import matplotlib
import matplotlib.ticker
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle, Circle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .05, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def schools():  # REAL: NSB Socio-Economic Indicators Q4 2024 (from Annual Education Statistics 2024)
    lab, v = ["Higher\nsecondary", "Middle\nsecondary", "Lower\nsecondary", "Primary"], [78, 63, 32, 318]
    fig, ax = plt.subplots(figsize=(6.8, 4.4)); r = ax.bar(lab, v, color=[BLUE, GREEN, GOLD, RED], width=.55); ax.bar_label(r)
    ax.set_ylim(0, 360); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Number of schools", fontweight="bold")
    ax.set_title("Government Schools in Bhutan by Level, 2024", fontweight="bold")
    save(fig, "b33-schools", "Source: National Statistics Bureau, Socio-Economic Indicators Q4 2024 (Annual Education Statistics 2024)")


def enrol():  # REAL: Annual Education Statistics 2023 (MoESD), reported by Business Bhutan
    y, v = ["2022", "2023"], [190621, 182137]
    fig, ax = plt.subplots(figsize=(6.5, 4.3)); r = ax.bar(y, v, color=[GREY, BLUE], width=.5); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 220000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Number of students", fontweight="bold")
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, _: f"{int(x):,}"))
    ax.set_title("Students in Schools and Institutes, Bhutan", fontweight="bold")
    save(fig, "b33-enrol", "Source: Ministry of Education and Skills Development, Annual Education Statistics 2023")


def herd():
    y, v = ["2019", "2020", "2021", "2022", "2023", "2024"], [40, 46, 43, 52, 38, 45]
    fig, ax = plt.subplots(figsize=(6.8, 4.2)); ax.plot(y, v, marker="o", color=BLUE, linewidth=2)
    for a, b in zip(y, v):
        ax.annotate(str(b), (a, b), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 60); ax.grid(alpha=.4); ax.set_ylabel("Number of yaks", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_title("Yaks Owned by One Herding Family", fontweight="bold"); save(fig, "b33-herd")


def trek():
    t, d = [0, 2, 3, 6], [0, 8, 8, 17]
    fig, ax = plt.subplots(figsize=(6.8, 4.2)); ax.plot(t, d, marker="o", color=RED, linewidth=2)
    ax.set_xlim(0, 6.5); ax.set_ylim(0, 20); ax.set_xticks(range(7)); ax.set_yticks(range(0, 21, 2)); ax.grid(alpha=.4)
    ax.set_xlabel("Time after leaving the winter camp (hours)", fontweight="bold"); ax.set_ylabel("Distance (km)", fontweight="bold")
    ax.set_title("A Herder's Walk to the Summer Pasture", fontweight="bold"); save(fig, "b33-trek")


def match():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.4, 5.4); ax.set_ylim(-.6, 1.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2.5, .5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        n = k + 1
        sticks = [((i, 0), (i + 1, 0)) for i in range(n)] + [((i, 1), (i + 1, 1)) for i in range(n)] + [((i, 0), (i, 1)) for i in range(n + 1)]
        for (x0, y0), (x1, y1) in sticks:
            ax.plot([x0 + (.08 if x1 > x0 else 0), x1 - (.08 if x1 > x0 else 0)], [y0 + (.08 if y1 > y0 else 0), y1 - (.08 if y1 > y0 else 0)], color=GOLD, linewidth=4, solid_capstyle="round")
    fig.suptitle("How many matchsticks will Figure 5 need?", fontweight="bold"); save(fig, "b33-match")


def grid():
    rows = [[2, 3, 7], [4, 5, 21], [6, 2, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b33-grid")


for f in (schools, enrol, herd, trek, match, grid):
    f()
