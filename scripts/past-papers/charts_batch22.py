"""Charts and figure-series pictures for PE batch 22 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b22-lfs (unemployment, overall and youth: Q4 2024 and Q3 2025, NSB Labour Force
Survey; The Bhutanese) and b22-phpa (Punatsangchhu-II capacity online by month, 6 units x 170 MW; Embassy of India
Thimphu; BBS) with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch22.py <out dir>"""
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


def lfs():  # REAL: NSB Quarterly Labour Force Survey (Q4 2024; Q3 2025)
    import numpy as np
    g = ["Q4 2024", "Q3 2025"]; ov, yo = [3.12, 3.2], [17.7, 17.8]
    x = np.arange(2); fig, ax = plt.subplots(figsize=(7, 4.3))
    r1 = ax.bar(x - .18, ov, .36, color=BLUE, label="All workers (15+)"); r2 = ax.bar(x + .18, yo, .36, color=RED, label="Youth (15-24)")
    ax.bar_label(r1, labels=[f"{v}%" for v in ov]); ax.bar_label(r2, labels=[f"{v}%" for v in yo])
    ax.set_xticks(x, g); ax.set_ylim(0, 22); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.legend(loc="upper left")
    ax.set_ylabel("Unemployment rate (%)", fontweight="bold"); ax.set_title("Unemployment Rate in Bhutan", fontweight="bold")
    save(fig, "b22-lfs", "Source: National Statistics Bureau, Quarterly Labour Force Survey (Q4 2024, Q3 2025)")


def phpa():  # REAL: Embassy of India Thimphu; BBS (units of 170 MW each)
    m, v = ["Dec 2024", "Mar 2025", "May 2025", "Jul 2025", "Aug 2025"], [340, 510, 680, 850, 1020]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); ax.plot(m, v, marker="o", color=GREEN, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(0, 1200); ax.grid(alpha=.4); ax.set_ylabel("Megawatts (MW) online", fontweight="bold")
    ax.set_title("Punatsangchhu-II: Capacity in Operation (six units of 170 MW)", fontweight="bold")
    save(fig, "b22-phpa", "Sources: Embassy of India, Thimphu; BBS")


def day():
    lab, v = ["Sleep 8 h", "School 7 h", "Study 3 h", "Play 2 h", "Other 4 h"], [8, 7, 3, 2, 4]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[GREY, BLUE, GOLD, GREEN, RED], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How Tshering Spends a School Day (24 hours)", fontweight="bold"); save(fig, "b22-day")


def venn():
    fig, ax = plt.subplots(figsize=(6, 4)); ax.set_xlim(-2.4, 2.4); ax.set_ylim(-1.7, 1.7); ax.set_aspect("equal"); ax.axis("off")
    ax.add_patch(Rectangle((-2.3, -1.6), 4.6, 3.2, fill=False, linewidth=2))
    ax.add_patch(Circle((-.6, 0), 1.2, fill=False, linewidth=2, edgecolor=BLUE)); ax.add_patch(Circle((.6, 0), 1.2, fill=False, linewidth=2, edgecolor=RED))
    ax.text(-1.2, 0, "15", ha="center", va="center", fontsize=16, fontweight="bold"); ax.text(0, 0, "10", ha="center", va="center", fontsize=16, fontweight="bold")
    ax.text(1.2, 0, "10", ha="center", va="center", fontsize=16, fontweight="bold")
    ax.text(-1.1, 1.3, "Like tea", color=BLUE, fontweight="bold", ha="center"); ax.text(1.1, 1.3, "Like coffee", color=RED, fontweight="bold", ha="center")
    ax.text(-2.15, -1.45, "40 students in all", fontsize=10, fontweight="bold")
    ax.set_title("Drinks Liked by 40 Students", fontweight="bold"); save(fig, "b22-venn")


def trigrid():
    from matplotlib.patches import Polygon
    fig, axs = plt.subplots(1, 4, figsize=(9, 2.8))
    for k, ax in enumerate(axs):
        n = k + 1
        ax.set_xlim(-.2, 4.2); ax.set_ylim(-.2, 3.8); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {n}", fontsize=10)
        if k == 3:
            ax.text(2, 1.7, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        s = 4 / n; h = s * 0.866
        for row in range(n):
            for i in range(n - row):
                x0 = row * s / 2 + i * s; y0 = row * h
                ax.add_patch(Polygon([(x0, y0), (x0 + s, y0), (x0 + s / 2, y0 + h)], closed=True, facecolor=GOLD, edgecolor="black"))
                if i < n - row - 1:
                    ax.add_patch(Polygon([(x0 + s / 2, y0 + h), (x0 + s, y0), (x0 + 1.5 * s, y0 + h)], closed=True, facecolor="white", edgecolor="black"))
    fig.suptitle("How many small triangles will Figure 4 have?", fontweight="bold"); save(fig, "b22-trigrid")


for f in (lfs, phpa, day, venn, trigrid):
    f()
