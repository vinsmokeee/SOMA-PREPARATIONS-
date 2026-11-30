"""Charts and figure-series pictures for PE batch 23 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b23-doctors (physicians 2020 vs 2024) and b23-per10k (physicians and nurses per
10,000 people, 2024), Ministry of Health Annual Health Bulletin 2025 as reported by Bhutan Today, with the source
printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch23.py <out dir>"""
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


def doctors():  # REAL: MoH Annual Health Bulletin 2025 (Bhutan Today)
    y, v = ["2020", "2024"], [336, 411]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(y, v, color=[GREY, BLUE], width=.5); ax.bar_label(r)
    ax.set_ylim(0, 480); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Number of doctors", fontweight="bold")
    ax.set_title("Doctors (Physicians) Working in Bhutan", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    save(fig, "b23-doctors", "Source: Ministry of Health, Annual Health Bulletin 2025 (reported by Bhutan Today)")


def per10k():  # REAL: same source
    k, v = ["Doctors", "Nurses"], [5.3, 20]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); r = ax.bar(k, v, color=[BLUE, GREEN], width=.5); ax.bar_label(r)
    ax.set_ylim(0, 24); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Per 10,000 people", fontweight="bold")
    ax.set_title("Health Workers per 10,000 People in Bhutan, 2024", fontweight="bold")
    save(fig, "b23-per10k", "Source: Ministry of Health, Annual Health Bulletin 2025 (reported by Bhutan Today)")


def bill():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May"], [1000, 1200, 900, 800, 600]
    fig, ax = plt.subplots(figsize=(7.5, 4.3)); ax.plot(m, v, marker="o", color=GOLD, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 1400); ax.grid(alpha=.4); ax.set_ylabel("Nu.", fontweight="bold")
    ax.set_title("A Family's Monthly Electricity Bill", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold"); save(fig, "b23-bill")


def grid():
    rows = [[5, 7, 8], [9, None, 4], [6, 6, 8]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Every row adds up to the same total.", fontweight="bold", fontsize=10); save(fig, "b23-grid")


def sticks():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.4))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.3, 5.3); ax.set_ylim(-.6, 1.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2.5, .5, "?", ha="center", va="center", fontsize=26, fontweight="bold"); continue
        n = k + 1
        for i in range(n + 1):
            ax.plot([i, i], [0, 1], color="#8B4513", linewidth=3)
        for i in range(n):
            ax.plot([i, i + 1], [0, 0], color="#8B4513", linewidth=3); ax.plot([i, i + 1], [1, 1], color="#8B4513", linewidth=3)
    fig.suptitle("Squares are made from sticks. How many sticks will Figure 5 need?", fontweight="bold"); save(fig, "b23-sticks")


for f in (doctors, per10k, bill, grid, sticks):
    f()
