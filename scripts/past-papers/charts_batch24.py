"""Charts and figure-series pictures for PE batch 24 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b24-reserves (external reserves, USD million: Jan 2024, Jan 2025, Dec 2025;
RMA via Business Bhutan and Trading Economics) and b24-power (2023 electricity sales: exports vs domestic; Druk Green
Power / Kuensel) with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch24.py <out dir>"""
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


def reserves():  # REAL: RMA (Business Bhutan: Jan 2024, Jan 2025; Trading Economics citing RMA: Dec 2025)
    m, v = ["Jan 2024", "Jan 2025", "Dec 2025"], [603, 854, 1116]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); ax.plot(m, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(0, 1300); ax.grid(alpha=.4); ax.set_ylabel("USD million", fontweight="bold")
    ax.set_title("Bhutan's External (Foreign Currency) Reserves", fontweight="bold")
    save(fig, "b24-reserves", "Source: Royal Monetary Authority (reported by Business Bhutan; Trading Economics)")


def power():  # REAL: Druk Green Power Corporation / Kuensel (2023)
    lab, v = ["Exports to India\nNu. 16.9 bn", "Domestic sales\nNu. 8.27 bn"], [16.9, 8.27]
    fig, ax = plt.subplots(figsize=(6.8, 4.5))
    ax.pie(v, labels=lab, colors=[GOLD, GREEN], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Bhutan's Electricity Sales in 2023: Nu. 25.17 Billion", fontweight="bold")
    save(fig, "b24-power", "Source: Druk Green Power Corporation (reported by Kuensel)")


def classes():
    import numpy as np
    c = ["VI", "VII", "VIII", "IX", "X"]; b, g = [30, 28, 35, 32, 25], [25, 32, 30, 28, 35]
    x = np.arange(5); fig, ax = plt.subplots(figsize=(7.5, 4.3))
    r1 = ax.bar(x - .18, b, .36, color=BLUE, label="Boys"); r2 = ax.bar(x + .18, g, .36, color=RED, label="Girls")
    ax.bar_label(r1); ax.bar_label(r2); ax.set_xticks(x, [f"Class {k}" for k in c]); ax.set_ylim(0, 42)
    ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.legend(loc="upper left", ncol=2)
    ax.set_title("Boys and Girls in Five Classes of a School", fontweight="bold"); save(fig, "b24-classes")


def crosses():
    data = [(3, 5, 2, 4, "14"), (6, 1, 3, 2, "12"), (4, 4, 5, "?", "18")]
    fig, axs = plt.subplots(1, 3, figsize=(9, 3.3))
    for ax, (t, l, r, bt, c) in zip(axs, data):
        ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
        for (x, y, val) in [(1, 2, t), (0, 1, l), (2, 1, r), (1, 0, bt), (1, 1, c)]:
            ax.add_patch(Rectangle((x, y), 1, 1, fill=False, linewidth=2))
            ax.text(x + .5, y + .5, str(val), ha="center", va="center", fontsize=17, fontweight="bold", color=RED if val == "?" else "black")
    fig.suptitle("The centre number is found from the four outer numbers in the same way.", fontweight="bold", fontsize=10); save(fig, "b24-crosses")


def walk():
    order = [(0, 2), (1, 2), (2, 2), (2, 1)]
    fig, axs = plt.subplots(1, 5, figsize=(10, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.1, 3.1); ax.set_ylim(-.1, 3.1); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(1.5, 1.5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        for i in range(3):
            for j in range(3):
                ax.add_patch(Rectangle((i, j), 1, 1, facecolor="#333333" if (i, j) == order[k] else "white", edgecolor="black", linewidth=1.5))
    fig.suptitle("Where will the shaded square be in Figure 5?", fontweight="bold"); save(fig, "b24-walk")


for f in (reserves, power, classes, crosses, walk):
    f()
