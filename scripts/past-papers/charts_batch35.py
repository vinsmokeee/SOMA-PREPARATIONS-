"""Charts and figure-series pictures for PE batch 35 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026): b35-capacity (installed capacity of five hydropower projects: Basochhu 64 MW (stage I
24 MW + stage II 40 MW), Nikachhu 118 MW, Kholongchhu 600 MW, Dorjilung 1,125 MW, Punatsangchhu-I 1,200 MW; Druk Green
Power Corporation corporate profiles 2023/2024, Tata Power Dorjilung project page, Wikipedia "Energy in Bhutan") and
b35-access (share of Bhutan's population with access to electricity: 2010 73.3%, 2012 91.5%, 2015 95.4%, 2020 100%;
World Bank, World Development Indicators EG.ELC.ACCS.ZS, as listed by IndexMundi and Macrotrends), with the source
printed on the chart. Everything else is illustrative.
Usage: python3 -I charts_batch35.py <out dir>"""
import sys
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle, RegularPolygon
from matplotlib.lines import Line2D

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .05, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def capacity():  # REAL: DGPC corporate profiles 2023/2024; Tata Power (Dorjilung); Wikipedia "Energy in Bhutan"
    p = ["Basochhu", "Nikachhu", "Kholongchhu", "Dorjilung", "Punatsangchhu-I"]
    v = [64, 118, 600, 1125, 1200]
    col = [GREEN, GREEN, GREY, GREY, GREY]
    fig, ax = plt.subplots(figsize=(7.4, 4.4)); r = ax.bar(p, v, color=col, width=.6); ax.bar_label(r, labels=[f"{x:,}" for x in v])
    ax.set_ylim(0, 1400); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Installed capacity (MW)", fontweight="bold")
    ax.set_xlabel("Hydropower project", fontweight="bold")
    ax.legend(handles=[Rectangle((0, 0), 1, 1, color=GREEN), Rectangle((0, 0), 1, 1, color=GREY)],
              labels=["Already operating", "Under construction or planned"], loc="upper left", frameon=False)
    ax.set_title("Installed Capacity of Five Hydropower Projects (MW)", fontweight="bold")
    save(fig, "b35-capacity", "Sources: Druk Green Power Corporation, Corporate Profiles 2023 and 2024; Tata Power (Dorjilung)")


def access():  # REAL: World Bank WDI EG.ELC.ACCS.ZS (via IndexMundi / Macrotrends)
    y, v = [2010, 2012, 2015, 2020], [73.3, 91.5, 95.4, 100.0]
    fig, ax = plt.subplots(figsize=(7, 4.3)); ax.plot(y, v, marker="o", color=BLUE, linewidth=2.2)
    for a, b in zip(y, v):
        ax.annotate(f"{b}%", (a, b), textcoords="offset points", xytext=(0, 8), ha="center", fontsize=9)
    ax.set_xticks(y); ax.set_ylim(60, 105); ax.grid(alpha=.4); ax.set_axisbelow(True)
    ax.set_xlabel("Year", fontweight="bold"); ax.set_ylabel("% of population", fontweight="bold")
    ax.set_title("Share of Bhutan's Population with Access to Electricity", fontweight="bold")
    save(fig, "b35-access", "Source: World Bank, World Development Indicators (EG.ELC.ACCS.ZS)")


def home():
    lab, v = ["Cooking 35%", "Water heating 25%", "Room heating 20%", "Lighting 15%", "Other 5%"], [35, 25, 20, 15, 5]
    fig, ax = plt.subplots(figsize=(6.8, 4.4))
    ax.pie(v, labels=lab, colors=[GOLD, BLUE, RED, GREEN, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("How a Household Uses 400 Units of Electricity a Month", fontweight="bold"); save(fig, "b35-home")


def walk():
    t, d = [0, 1, 1.5, 2.5], [0, 4, 4, 10]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); ax.plot(t, d, color=RED, linewidth=2.4, marker="o")
    ax.set_xlim(0, 3); ax.set_ylim(0, 12); ax.set_xticks([0, .5, 1, 1.5, 2, 2.5, 3]); ax.set_yticks(range(0, 13, 2)); ax.grid(alpha=.4)
    ax.set_xlabel("Time (hours)", fontweight="bold"); ax.set_ylabel("Distance from home (km)", fontweight="bold")
    ax.set_title("Pema's Walk to the Waterfall", fontweight="bold"); save(fig, "b35-walk")


def ring():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.8))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.3, 6.3); ax.set_ylim(-.3, 6.3); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(3, 3, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        n = k + 3
        for col in range(n):
            for row in range(n):
                edge = col in (0, n - 1) or row in (0, n - 1)
                ax.add_patch(Rectangle((col, row), 1, 1, facecolor=GOLD if edge else "white", edgecolor="black"))
    fig.suptitle("Only the outside ring of each grid is coloured.", fontweight="bold"); save(fig, "b35-ring")


def hexes():
    fig, axs = plt.subplots(1, 5, figsize=(11.5, 2.6))
    for k, ax in enumerate(axs):
        ax.set_xlim(-1.2, 7.2); ax.set_ylim(-1.6, 1.6); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(3, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        for j in range(k + 1):  # hexagons joined side by side, sharing one side
            ax.add_patch(RegularPolygon((j * 1.732, 0), 6, radius=1, orientation=0, fill=False, linewidth=2, edgecolor="black"))
    fig.suptitle("Each figure is a row of hexagons made from straight lines.", fontweight="bold"); save(fig, "b35-hex")


for f in (capacity, access, home, walk, ring, hexes):
    f()
