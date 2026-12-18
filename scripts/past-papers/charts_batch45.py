"""Charts and figure-series pictures for PE batch 45 in the BCSE PE style (theme: ROADS, VEHICLES AND TRANSPORT).
REAL figures (founder, 30 Nov 2026), source printed on each chart:
  b45-regions  registered vehicles by RSTA regional office as of July 2024: Thimphu 69,947; Phuentsholing 39,551;
               Gelephu 8,927; Samdrupjongkhar 5,782; Mongar 3,109 (RSTA figures reported by Kuensel; Asia News Network,
               "Seven new cars hit Bhutan's roads daily after import ban lift",
               https://asianews.network/seven-new-cars-hit-bhutans-roads-daily-after-import-ban-lift/).
  b45-imports  value of vehicles imported: 2021 Nu 4.72 billion; 2022 Nu 3.2 billion; 2023 Nu 926.09 million (same
               Kuensel report; 2023 figure also in Asia News Network, "Car bookings in Bhutan spike after import ban ends").
Road-accident figures (RBP) are a table inside the question stems, not a picture. Everything else is illustrative.
Usage: python3 -I charts_batch45.py <out dir>"""
import sys
import math
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon, FancyArrow, Circle

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def regions():  # REAL: RSTA, July 2024 (Kuensel via Asia News Network)
    lab = ["Thimphu", "Phuentsholing", "Gelephu", "Samdrup-\njongkhar", "Mongar"]
    v = [69947, 39551, 8927, 5782, 3109]
    fig, ax = plt.subplots(figsize=(7.4, 4.5)); r = ax.bar(lab, v, color=BLUE, width=.55)
    ax.bar_label(r, labels=[f"{x:,}" for x in v]); ax.set_ylim(0, 80000); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_ylabel("Registered vehicles", fontweight="bold"); ax.set_xlabel("RSTA region", fontweight="bold")
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, _: f"{int(x):,}"))
    ax.set_title("Registered Vehicles by Region, July 2024", fontweight="bold")
    save(fig, "b45-regions", "Source: Road Safety and Transport Authority figures, July 2024, reported by Kuensel")


def imports():  # REAL: value of vehicle imports (Kuensel via Asia News Network)
    y, v = ["2021", "2022", "2023"], [4.72, 3.20, 0.93]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(y, v, marker="o", color=RED, linewidth=2)
    for i, (val, t) in enumerate(zip(v, ["4.72", "3.20", "0.93\n(926.09 million)"])):
        ax.annotate(t, (i, val), textcoords="offset points", xytext=(0, 9) if i < 2 else (-50, 14), ha="center")
    ax.set_ylim(0, 5.6); ax.grid(alpha=.4); ax.set_ylabel("Nu. billion", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_title("Value of Vehicles Imported into Bhutan", fontweight="bold")
    save(fig, "b45-imports", "Source: Kuensel report on vehicle imports (December 2024), official import figures")


def licence():
    m = ["January", "February", "March", "April"]; p = [120, 150, 135, 165]; f = [40, 30, 45, 35]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); x = range(len(m)); w = .36
    r1 = ax.bar([i - w / 2 for i in x], p, w, label="Passed", color=GREEN); r2 = ax.bar([i + w / 2 for i in x], f, w, label="Failed", color=RED)
    ax.bar_label(r1); ax.bar_label(r2); ax.set_xticks(list(x)); ax.set_xticklabels(m); ax.set_ylim(0, 200); ax.legend()
    ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Number of candidates", fontweight="bold")
    ax.set_title("Driving Test Results at a Test Centre (illustrative)", fontweight="bold"); save(fig, "b45-licence")


def trip():
    t = [8, 9, 10, 10.5, 12]; d = [0, 45, 80, 80, 150]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(t, d, marker="o", color=BLUE, linewidth=2)
    for a, b in zip(t, d): ax.annotate(f"{b} km", (a, b), textcoords="offset points", xytext=(-14, 8))
    ax.set_xticks([8, 9, 10, 10.5, 11, 12]); ax.set_xticklabels(["8:00", "9:00", "10:00", "10:30", "11:00", "12:00"])
    ax.set_ylim(0, 170); ax.grid(alpha=.4); ax.set_xlabel("Time", fontweight="bold"); ax.set_ylabel("Distance from start (km)", fontweight="bold")
    ax.set_title("A Bus Journey (illustrative)", fontweight="bold"); save(fig, "b45-trip")


def town():
    lab = ["Cars 45%", "Two-wheelers 20%", "Taxis 15%", "Trucks 12%", "Buses 8%"]; v = [45, 20, 15, 12, 8]
    fig, ax = plt.subplots(figsize=(7, 4.6))
    ax.pie(v, labels=lab, colors=[BLUE, GOLD, GREEN, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("4,000 Vehicles Registered in a Town, by Type\n(illustrative)", fontweight="bold"); save(fig, "b45-town")


def compass():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.9))
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1.3, 1.3); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        ax.add_patch(Circle((0, 0), 1.1, fill=False, linewidth=1.5)); ax.text(0, 1.17, "N", ha="center", fontsize=9, fontweight="bold")
        if k == 4:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        a = math.radians(90 - 135 * k)
        ax.add_patch(FancyArrow(0, 0, .8 * math.cos(a), .8 * math.sin(a), width=.08, head_width=.3, head_length=.25, color=RED, length_includes_head=True))
    fig.suptitle("Each arrow is turned clockwise by the same angle. Which direction will it show in Figure 5?", fontweight="bold"); save(fig, "b45-compass")


def triangles():
    data = [(2, 3, 4, "24"), (1, 5, 6, "30"), (3, 2, 7, "?")]
    fig, axs = plt.subplots(1, 3, figsize=(9, 3.4))
    for ax, (a, b, c, mid) in zip(axs, data):
        ax.set_xlim(-.2, 2.2); ax.set_ylim(-.3, 2.1); ax.set_aspect("equal"); ax.axis("off")
        ax.add_patch(Polygon([(0, 0), (2, 0), (1, 1.73)], fill=False, linewidth=2))
        ax.text(1, 1.85, str(a), ha="center", fontsize=16, fontweight="bold"); ax.text(-.12, -.22, str(b), ha="center", fontsize=16, fontweight="bold")
        ax.text(2.12, -.22, str(c), ha="center", fontsize=16, fontweight="bold")
        ax.text(1, .55, mid, ha="center", va="center", fontsize=20, fontweight="bold", color=RED if mid == "?" else "black")
    fig.suptitle("Find the number that replaces the question mark.", fontweight="bold"); save(fig, "b45-triangles")


for f in (regions, imports, licence, trip, town, compass, triangles):
    f()
