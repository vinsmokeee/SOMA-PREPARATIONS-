"""Charts and figure-series pictures for PE batch 17 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b17-turnout uses Election Commission of Bhutan turnout figures, with the source
printed on the chart; the registered-voters table is in the question text. Everything else is illustrative.
Usage: python3 -I charts_batch17.py <out dir>"""
import sys
import matplotlib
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


def turnout():  # REAL: Election Commission of Bhutan; BBS (2013, 2018); Business Bhutan (2024)
    y, v = ["2013", "2018", "2024"], [66.13, 71.46, 65.6]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); ax.plot(y, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}%", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(50, 80); ax.grid(alpha=.4)
    ax.set_title("Voter Turnout in National Assembly General Rounds (%)", fontweight="bold"); ax.set_xlabel("Election year", fontweight="bold")
    save(fig, "b17-turnout", "Source: Election Commission of Bhutan; BBS; Business Bhutan")


def apples():
    f, v = ["Farm A", "Farm B", "Farm C", "Farm D", "Farm E"], [120, 80, 150, 100, 50]
    fig, ax = plt.subplots(figsize=(7.5, 4.2)); r = ax.bar(f, v, color=RED, width=.6); ax.bar_label(r)
    ax.set_ylim(0, 175); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_title("Crates of Apples Harvested by Five Farms", fontweight="bold"); ax.set_xlabel("Farm", fontweight="bold"); save(fig, "b17-apples")


def grant():
    lab, v = ["Roads 35%", "Water supply 25%", "Schools 20%", "Irrigation 15%", "Other 5%"], [35, 25, 20, 15, 5]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[GREY, BLUE, GOLD, GREEN, RED], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How a Gewog Spends a Grant of Nu. 20 Lakh", fontweight="bold"); save(fig, "b17-grant")


def magic():
    rows = [[2, 7, 6], [9, 5, 1], [4, 3, None]]
    fig, ax = plt.subplots(figsize=(4, 3.6)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            ax.add_patch(Rectangle((c, 2 - r), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, 2 - r + .5, "?" if val is None else str(val), ha="center", va="center", fontsize=20, fontweight="bold", color=RED if val is None else "black")
    ax.set_title("Find the missing number.", fontweight="bold"); save(fig, "b17-magic")


def sectors():
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.2, 1.2); ax.set_ylim(-1.2, 1.2); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        ax.add_patch(Wedge((0, 0), 1, 90 - 45 * (k + 1), 90, facecolor="#555555", edgecolor="black"))
        ax.add_patch(Circle((0, 0), 1, fill=False, linewidth=2))
    fig.suptitle("What fraction of the circle will be shaded in Figure 5?", fontweight="bold"); save(fig, "b17-sectors")


for f in (turnout, apples, grant, magic, sectors):
    f()
