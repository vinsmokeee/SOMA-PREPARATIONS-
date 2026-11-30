"""Charts and figure-series pictures for PE batch 30 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b30-primary (votes by party, National Assembly primary round 2023) and b30-shares
(the same round's vote shares as published), Election Commission of Bhutan declaration of 1 Dec 2023, with the source
printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch30.py <out dir>"""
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


PARTIES = ["PDP", "BTP", "DPT", "DNT", "DTT"]


def primary():  # REAL: ECB declaration, NA primary round 2023
    v = [133217, 61331, 46694, 41106, 30814]
    fig, ax = plt.subplots(figsize=(7.8, 4.4)); r = ax.bar(PARTIES, v, color=[GREEN, GOLD, BLUE, RED, GREY], width=.6); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 150000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Votes", fontweight="bold")
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Votes Won by Each Party, National Assembly Primary Round 2023", fontweight="bold", fontsize=10)
    fig.text(.5, .085, "PDP People's Democratic Party | BTP Bhutan Tendrel Party | DPT Druk Phuensum Tshogpa | DNT Druk Nyamrup Tshogpa | DTT Druk Thuendrel Tshogpa", ha="center", fontsize=6.5)
    fig.text(.01, .01, "Source: Election Commission of Bhutan, declaration of results (primary round), 1 December 2023", fontsize=8, color="#555")
    fig.tight_layout(rect=(0, .12, 1, 1)); fig.savefig(f"{OUT}/b30-primary.png", dpi=110); plt.close(fig)


def shares():  # REAL: ECB published percentages
    v = [42.53, 19.58, 14.91, 13.12, 9.83]
    lab = [f"{p} {x}%" for p, x in zip(PARTIES, v)]
    fig, ax = plt.subplots(figsize=(6.8, 4.5))
    ax.pie(v, labels=lab, colors=[GREEN, GOLD, BLUE, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Share of Votes, National Assembly Primary Round 2023", fontweight="bold", fontsize=10)
    save(fig, "b30-shares", "Source: Election Commission of Bhutan, declaration of results (primary round), 1 December 2023")


def temps():
    h, v = ["6 a.m.", "9 a.m.", "12 noon", "3 p.m.", "6 p.m.", "9 p.m."], [3, 8, 15, 17, 11, 6]
    fig, ax = plt.subplots(figsize=(7.5, 4.3)); ax.plot(h, v, marker="o", color=RED, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val}", (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 20); ax.grid(alpha=.4); ax.set_ylabel("°C", fontweight="bold")
    ax.set_title("Temperature in a Valley During One Day", fontweight="bold"); save(fig, "b30-temps")


def fracs():
    data = ["1/2", "2/3", "3/4", "?"]
    fig, ax = plt.subplots(figsize=(7, 2)); ax.set_xlim(0, 4.6); ax.set_ylim(0, 1.2); ax.axis("off")
    for i, d in enumerate(data):
        ax.add_patch(Rectangle((i * 1.15, .1), 1, 1, fill=False, linewidth=2))
        ax.text(i * 1.15 + .5, .6, d, ha="center", va="center", fontsize=20, fontweight="bold", color=RED if d == "?" else "black")
    ax.set_title("Which fraction comes next?", fontweight="bold"); save(fig, "b30-fracs")


def lshape():
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.8))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.6, 4.6); ax.set_ylim(-.6, 4.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2, 2, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        n = k + 1
        pts = {(0, j) for j in range(n)} | {(i, 0) for i in range(n)}
        for (i, j) in pts:
            ax.add_patch(Circle((i, j), .3, color=GREEN))
    fig.suptitle("How many dots will Figure 5 have?", fontweight="bold"); save(fig, "b30-lshape")


for f in (primary, shares, temps, fracs, lshape):
    f()
