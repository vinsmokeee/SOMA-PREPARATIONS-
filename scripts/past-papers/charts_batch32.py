"""Charts and figure-series pictures for PE batch 32 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b32-life (life expectancy at birth, 2005 and 2017 censuses: total 66.3 / 70.2,
male 65.7 / 68.8, female 66.9 / 71.7; NSB Population and Housing Census of Bhutan 2005 and 2017, reported by Kuensel
"Bhutan's population is 735,553") and b32-facilities (health facilities in 2024: 55 hospitals, 187 primary health
centres, 557 outreach clinics; Ministry of Health Annual Health Bulletin 2024, as cited in The Druk Journal and The
Lancet Regional Health - Southeast Asia) with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch32.py <out dir>"""
import sys
import matplotlib
import matplotlib.ticker
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, Circle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def life():  # REAL: NSB PHCB 2005 and PHCB 2017 (Kuensel, "Bhutan's population is 735,553")
    groups, y05, y17 = ["Male", "Female", "Total"], [65.7, 66.9, 66.3], [68.8, 71.7, 70.2]
    fig, ax = plt.subplots(figsize=(6.8, 4.3)); x = range(3); w = .36
    r1 = ax.bar([i - w / 2 for i in x], y05, w, color=GREY, label="2005 census")
    r2 = ax.bar([i + w / 2 for i in x], y17, w, color=GREEN, label="2017 census")
    ax.bar_label(r1, fontsize=9); ax.bar_label(r2, fontsize=9)
    ax.set_xticks(list(x)); ax.set_xticklabels(groups); ax.set_ylim(60, 75); ax.legend(loc="upper left")
    ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Years", fontweight="bold")
    ax.set_title("Life Expectancy at Birth in Bhutan", fontweight="bold")
    save(fig, "b32-life", "Source: National Statistics Bureau, Population and Housing Census of Bhutan 2005 and 2017")


def facilities():  # REAL: MoH Annual Health Bulletin 2024 (The Druk Journal; Lancet Regional Health - SE Asia)
    k, v = ["Hospitals", "Primary health\ncentres", "Outreach\nclinics"], [55, 187, 557]
    fig, ax = plt.subplots(figsize=(6.5, 4.3)); r = ax.bar(k, v, color=[RED, BLUE, GOLD], width=.55); ax.bar_label(r)
    ax.set_ylim(0, 650); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Number", fontweight="bold")
    ax.set_title("Health Facilities in Bhutan, 2024", fontweight="bold")
    save(fig, "b32-facilities", "Source: Ministry of Health, Annual Health Bulletin 2024 (cited in The Druk Journal)")


def clinic():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [120, 150, 135, 180, 210, 165]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); ax.plot(m, v, marker="o", color=BLUE, linewidth=2)
    for a, b in zip(m, v):
        ax.annotate(str(b), (a, b), textcoords="offset points", xytext=(0, 8), ha="center", fontsize=9)
    ax.set_ylim(0, 250); ax.grid(alpha=.4); ax.set_ylabel("Number of patients", fontweight="bold")
    ax.set_title("Patients Seen at a Primary Health Centre", fontweight="bold"); save(fig, "b32-clinic")


def walk():
    t, d = [0, 1, 2, 3, 4], [0, 4, 8, 8, 12]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); ax.plot(t, d, marker="o", color=RED, linewidth=2)
    ax.set_xlim(0, 4.5); ax.set_ylim(0, 14); ax.grid(alpha=.4)
    ax.xaxis.set_major_locator(matplotlib.ticker.MultipleLocator(1)); ax.yaxis.set_major_locator(matplotlib.ticker.MultipleLocator(2))
    ax.set_xlabel("Time (hours)", fontweight="bold"); ax.set_ylabel("Distance from home (km)", fontweight="bold")
    ax.set_title("A Health Worker's Walk to an Outreach Clinic", fontweight="bold"); save(fig, "b32-walk")


def dots():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.8))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.8, 4.8); ax.set_ylim(-.8, 4.8); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2, 2, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        for row in range(k + 1):
            for c in range(row + 1):
                ax.add_patch(Circle((c - row / 2 + 2, 4 - row), .35, facecolor=GOLD, edgecolor="black"))
    fig.suptitle("How many dots will Figure 5 have?", fontweight="bold"); save(fig, "b32-dots")


def triangles():
    data = [(2, 3, 4, "24"), (1, 5, 6, "30"), (3, 3, 5, "?")]
    fig, axs = plt.subplots(1, 3, figsize=(9, 3.4))
    for ax, (a, b, c, mid) in zip(axs, data):
        ax.set_xlim(-.5, 2.5); ax.set_ylim(-.3, 2.1); ax.set_aspect("equal"); ax.axis("off")
        ax.add_patch(Polygon([(0, 0), (2, 0), (1, 1.75)], fill=False, linewidth=2))
        ax.text(1, 1.9, str(a), ha="center", fontsize=16, fontweight="bold")
        ax.text(-.12, -.2, str(b), ha="center", fontsize=16, fontweight="bold")
        ax.text(2.12, -.2, str(c), ha="center", fontsize=16, fontweight="bold")
        ax.text(1, .55, mid, ha="center", va="center", fontsize=18, fontweight="bold", color=RED if mid == "?" else "black")
    fig.suptitle("Find the missing number.", fontweight="bold"); save(fig, "b32-triangles")


for f in (life, facilities, clinic, walk, dots, triangles):
    f()
