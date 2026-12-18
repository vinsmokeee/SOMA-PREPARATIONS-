"""Charts and figure-series pictures for PE batch 46 in the BCSE PE style (theme: WASTE AND ENVIRONMENT; market flavour).
REAL figures (founder, 30 Nov 2026), source printed on the chart:
  b46-composition  composition of solid waste in Bhutan, 2019 (% by weight): food waste 45.9; plastics 17.1;
                   paper and cardboard 15.8; all other types 21.2 (= 100 - 78.8). National Waste Inventory Survey 2019,
                   National Statistics Bureau with the National Environment Commission (172.16 tonnes a day in all).
                   Figures from web-search extracts of: CTC-N document on Bhutan's waste (https://www.ctc-n.org/file-download/download/public/30085);
                   NSB, "National Waste Inventory Survey 2019" (https://nsb.gov.bt/download/5089); UNESCAP-hosted report
                   "Waste Inventory Report - baseline data for SDGs and NKRAs, Bhutan"
                   (https://unescap.org/sites/default/files/APS2020/59_Waste_Inventory_Report-baseline_data_for_SDGs_and_NKRAs_Bhutan.pdf).
The 2019 / 2025 totals are a table inside the question stems, not a picture. Everything else is illustrative.
Usage: python3 -I charts_batch46.py <out dir>"""
import sys
import math
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def composition():  # REAL: National Waste Inventory Survey 2019 (NSB and NEC)
    lab = ["Food waste", "Plastics", "Paper and\ncardboard", "All other\ntypes"]
    v = [45.9, 17.1, 15.8, 21.2]
    fig, ax = plt.subplots(figsize=(7.4, 4.5)); r = ax.bar(lab, v, color=[GREEN, RED, GOLD, GREY], width=.55)
    ax.bar_label(r, labels=[f"{x}%" for x in v]); ax.set_ylim(0, 55); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_ylabel("Share of total waste (%)", fontweight="bold"); ax.set_xlabel("Type of waste", fontweight="bold")
    ax.set_title("Composition of Solid Waste in Bhutan, 2019 (by weight)", fontweight="bold")
    save(fig, "b46-composition", "Source: National Waste Inventory Survey 2019, National Statistics Bureau and National Environment Commission")


def schools():
    s = ["School A", "School B", "School C", "School D"]; paper = [120, 95, 140, 80]; plastic = [60, 85, 45, 70]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); x = range(len(s)); w = .36
    r1 = ax.bar([i - w / 2 for i in x], paper, w, label="Paper", color=GOLD); r2 = ax.bar([i + w / 2 for i in x], plastic, w, label="Plastic", color=BLUE)
    ax.bar_label(r1); ax.bar_label(r2); ax.set_xticks(list(x)); ax.set_xticklabels(s); ax.set_ylim(0, 165); ax.legend()
    ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Waste collected (kg)", fontweight="bold")
    ax.set_title("Waste Collected in a Clean-up Drive by Four Schools (illustrative)", fontweight="bold"); save(fig, "b46-schools")


def compost():
    m = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"]; made = [40, 44, 50, 46, 55, 60]; sold = [32, 40, 41, 45, 48, 57]
    fig, ax = plt.subplots(figsize=(7.2, 4.4))
    ax.plot(m, made, marker="o", color=GREEN, linewidth=2, label="Compost produced")
    ax.plot(m, sold, marker="s", color=RED, linewidth=2, label="Compost sold")
    for i, (a, b) in enumerate(zip(made, sold)):
        ax.annotate(str(a), (i, a), textcoords="offset points", xytext=(0, 8), ha="center")
        ax.annotate(str(b), (i, b), textcoords="offset points", xytext=(0, -15), ha="center")
    ax.set_ylim(20, 70); ax.grid(alpha=.4); ax.legend(loc="upper left")
    ax.set_xlabel("Month", fontweight="bold"); ax.set_ylabel("Tonnes", fontweight="bold")
    ax.set_title("Compost Produced and Sold by a Town Composting Plant (illustrative)", fontweight="bold"); save(fig, "b46-compost")


def stall():
    h = ["7-8", "8-9", "9-10", "10-11", "11-12", "12-1"]; c = [12, 30, 45, 38, 25, 18]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(h, c, marker="o", color=BLUE, linewidth=2)
    for i, v in enumerate(c): ax.annotate(str(v), (i, v), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 55); ax.grid(alpha=.4); ax.set_xlabel("Hour of the morning (a.m. to 1 p.m.)", fontweight="bold")
    ax.set_ylabel("Customers served", fontweight="bold")
    ax.set_title("Customers Served at a Vegetable Stall on a Saturday (illustrative)", fontweight="bold"); save(fig, "b46-stall")


def stalls():
    lab = ["Vegetables 45%", "Chillies 20%", "Fruit 15%", "Dairy 8%", "Other 12%"]; v = [45, 20, 15, 8, 12]
    fig, ax = plt.subplots(figsize=(7, 4.6))
    ax.pie(v, labels=lab, colors=[GREEN, RED, GOLD, BLUE, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("400 Stalls at a Weekend Market, by Main Produce Sold\n(illustrative)", fontweight="bold"); save(fig, "b46-stalls")


def clocks():
    times = [(1, 0), (2, 30), (4, 0), (5, 30), None]
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.9))
    for k, (ax, t) in enumerate(zip(axs, times)):
        ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1.3, 1.3); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        ax.add_patch(Circle((0, 0), 1.1, fill=False, linewidth=1.5))
        for n in range(1, 13):
            a = math.radians(90 - 30 * n); ax.text(.88 * math.cos(a), .88 * math.sin(a), str(n), ha="center", va="center", fontsize=7)
        if t is None:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        hh, mm = t
        ah = math.radians(90 - (30 * hh + mm / 2)); am = math.radians(90 - 6 * mm)
        ax.plot([0, .45 * math.cos(ah)], [0, .45 * math.sin(ah)], color="black", linewidth=3.5)
        ax.plot([0, .72 * math.cos(am)], [0, .72 * math.sin(am)], color=RED, linewidth=2)
        ax.add_patch(Circle((0, 0), .05, color="black"))
    fig.suptitle("The clocks follow a pattern. What time will the clock in Figure 5 show?", fontweight="bold"); save(fig, "b46-clocks")


def grid():
    rows = [(3, 5, "16"), (4, 6, "20"), (7, 2, "?")]
    fig, ax = plt.subplots(figsize=(5, 4)); ax.set_xlim(0, 3); ax.set_ylim(0, 3); ax.set_aspect("equal"); ax.axis("off")
    for r, row in enumerate(rows):
        for c, val in enumerate(row):
            y = 2 - r
            ax.add_patch(plt.Rectangle((c, y), 1, 1, fill=False, linewidth=2))
            ax.text(c + .5, y + .5, str(val), ha="center", va="center", fontsize=22, fontweight="bold", color=RED if val == "?" else "black")
    fig.suptitle("Each row follows the same rule.\nFind the number that replaces the question mark.", fontweight="bold"); save(fig, "b46-grid")


for f in (composition, schools, compost, stall, stalls, clocks, grid):
    f()
