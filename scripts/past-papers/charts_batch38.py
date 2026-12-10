"""Charts and figure-series pictures for PE batch 38 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b38-vehicles (registered vehicles in Bhutan 2018 96,307; 2019 103,814;
2020 109,663; 2021 114,646; National Statistics Bureau, Bhutan at a Glance 2021 and 2022) and b38-operators (mobile
subscribers on 30 Sep 2022: Bhutan Telecom 468,848, TashiCell 311,991; BICMA figures reported by Business Bhutan),
with the source printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch38.py <out dir>"""
import sys
import matplotlib
import matplotlib.ticker
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle, Polygon

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def vehicles():  # REAL: NSB Bhutan at a Glance 2021 (2018) and 2022 (2019-2021)
    y, v = ["2018", "2019", "2020", "2021"], [96307, 103814, 109663, 114646]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(y, v, marker="o", color=BLUE, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(90000, 120000); ax.grid(alpha=.4); ax.set_xlabel("Year", fontweight="bold"); ax.set_ylabel("Number of vehicles", fontweight="bold")
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_title("Registered Vehicles in Bhutan", fontweight="bold")
    save(fig, "b38-vehicles", "Source: National Statistics Bureau, Bhutan at a Glance 2021 and 2022")


def operators():  # REAL: BICMA figures as of 30 Sep 2022, reported by Business Bhutan
    lab, v = ["Bhutan Telecom (B-Mobile)", "TashiCell"], [468848, 311991]
    fig, ax = plt.subplots(figsize=(6.8, 4.4)); r = ax.bar(lab, v, color=[BLUE, GOLD], width=.5)
    ax.bar_label(r, labels=[f"{x:,}" for x in v]); ax.set_ylim(0, 550000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, p: f"{int(x):,}"))
    ax.set_ylabel("Mobile subscribers", fontweight="bold"); ax.set_title("Mobile Subscribers by Operator, 30 September 2022", fontweight="bold")
    save(fig, "b38-operators", "Source: Bhutan InfoComm and Media Authority (BICMA), reported by Business Bhutan")


def data():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [12, 15, 14, 18, 22, 27]
    fig, ax = plt.subplots(figsize=(7, 4.2)); ax.plot(m, v, marker="s", color=GREEN, linewidth=2)
    for i, val in enumerate(v): ax.annotate(str(val), (i, val), textcoords="offset points", xytext=(0, 8), ha="center")
    ax.set_ylim(0, 32); ax.grid(alpha=.4); ax.set_xlabel("Month", fontweight="bold"); ax.set_ylabel("Data used (GB)", fontweight="bold")
    ax.set_title("Mobile Data Used by Pelden's Family", fontweight="bold"); save(fig, "b38-data")


def checkpoint():
    t = ["Cars", "Taxis", "Trucks", "Buses", "Two-wheelers"]; mon, fri = [240, 90, 60, 20, 50], [300, 120, 45, 25, 70]
    fig, ax = plt.subplots(figsize=(7.6, 4.4)); x = range(len(t)); w = .38
    r1 = ax.bar([i - w / 2 for i in x], mon, w, color=BLUE, label="Monday"); r2 = ax.bar([i + w / 2 for i in x], fri, w, color=RED, label="Friday")
    ax.bar_label(r1, fontsize=8); ax.bar_label(r2, fontsize=8); ax.set_xticks(list(x)); ax.set_xticklabels(t)
    ax.set_ylim(0, 340); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.legend(); ax.set_ylabel("Number of vehicles", fontweight="bold")
    ax.set_title("Vehicles Passing a Road Checkpoint (6 a.m. to 6 p.m.)", fontweight="bold"); save(fig, "b38-checkpoint")


def commute():
    lab, v = ["Walk 35%", "Bus 25%", "Car 20%", "Taxi 15%", "Bicycle 5%"], [35, 25, 20, 15, 5]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[GREEN, BLUE, GOLD, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How 400 Office Workers Travel to Work", fontweight="bold"); save(fig, "b38-commute")


def trip():
    fig, ax = plt.subplots(figsize=(7, 4.2)); ax.plot([0, 1, 1.5, 3], [0, 50, 50, 140], color=RED, linewidth=2, marker="o")
    ax.set_xlim(0, 3.2); ax.set_ylim(0, 160); ax.set_xticks([0, .5, 1, 1.5, 2, 2.5, 3]); ax.grid(alpha=.4)
    ax.set_xlabel("Time (hours)", fontweight="bold"); ax.set_ylabel("Distance from home (km)", fontweight="bold")
    ax.set_title("Thinley's Car Journey", fontweight="bold"); save(fig, "b38-trip")


def frames():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.9))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.3, 7.3); ax.set_ylim(-.3, 7.3); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(3.5, 3.5, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        n = k + 3
        for i in range(n):
            for j in range(n):
                if i in (0, n - 1) or j in (0, n - 1):
                    ax.add_patch(Rectangle((i, j), 1, 1, facecolor=BLUE, edgecolor="black"))
    fig.suptitle("How many small squares will Figure 5 have?", fontweight="bold"); save(fig, "b38-frames")


def triangles():
    tri = [(2, 3, 4, "24"), (1, 5, 3, "15"), (3, 2, 5, "?")]
    fig, axs = plt.subplots(1, 3, figsize=(9, 3.4))
    for ax, (a, b, c, mid) in zip(axs, tri):
        ax.set_xlim(-.2, 4.2); ax.set_ylim(-.6, 4); ax.set_aspect("equal"); ax.axis("off")
        ax.add_patch(Polygon([(0, 0), (4, 0), (2, 3.4)], closed=True, fill=False, linewidth=2))
        ax.text(2, 3.6, str(a), ha="center", fontsize=16, fontweight="bold"); ax.text(-.1, -.5, str(b), ha="center", fontsize=16, fontweight="bold")
        ax.text(4.1, -.5, str(c), ha="center", fontsize=16, fontweight="bold")
        ax.text(2, 1.1, mid, ha="center", va="center", fontsize=20, fontweight="bold", color=RED if mid == "?" else "black")
    fig.suptitle("Find the missing number.", fontweight="bold"); save(fig, "b38-triangles")


for f in (vehicles, operators, data, checkpoint, commute, trip, frames, triangles):
    f()
