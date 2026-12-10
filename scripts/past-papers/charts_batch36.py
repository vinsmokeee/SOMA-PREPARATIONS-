"""Charts and figure-series pictures for PE batch 36 in the BCSE PE style.
REAL figures (founder, 30 Nov 2026), source printed on each chart:
- b36-livestock: livestock numbers in 2024 (cattle 218,438; goats 55,803; pigs 34,059; yak 29,432; equine 10,499;
  sheep 9,176), Integrated Agriculture and Livestock Census of Bhutan 2025 (NSB), as given in the Ministry of
  Agriculture and Livestock press release on the census.
- b36-cardamom: cardamom production 2,175 t (2020) and 1,122 t (2024); harvested area 5,543 ha and 2,547 ha;
  IALC 2025 (NSB), as reported by Kuensel / FreshPlaza.
(The 2023-2024 livestock table is in the question stems, not a picture.) Everything else is illustrative.
Usage: python3 -I charts_batch36.py <out dir>"""
import sys
import matplotlib
import matplotlib.ticker
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, Polygon

OUT = sys.argv[1]
BLUE, RED, GREEN, GOLD, GREY = "#4f81bd", "#c0504d", "#9bbb59", "#f79646", "#8064a2"


def save(fig, name, source=None):
    if source:
        fig.text(.01, .01, source, fontsize=8, color="#555"); fig.tight_layout(rect=(0, .04, 1, 1))
    else:
        fig.tight_layout()
    fig.savefig(f"{OUT}/{name}.png", dpi=110); plt.close(fig)


def livestock():  # REAL: IALC 2025 (NSB), MoAL press release
    k = ["Cattle", "Goats", "Pigs", "Yak", "Equine", "Sheep"]
    v = [218438, 55803, 34059, 29432, 10499, 9176]
    fig, ax = plt.subplots(figsize=(7.5, 4.4)); r = ax.bar(k, v, color=[BLUE, GREEN, GOLD, GREY, RED, BLUE], width=.6)
    ax.bar_label(r, labels=[f"{x:,}" for x in v], fontsize=9)
    ax.set_ylim(0, 250000); ax.yaxis.set_major_formatter(matplotlib.ticker.StrMethodFormatter("{x:,.0f}"))
    ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Number of animals", fontweight="bold")
    ax.set_title("Livestock in Bhutan, 2024", fontweight="bold")
    save(fig, "b36-livestock", "Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2025 (MoAL press release)")


def cardamom():  # REAL: IALC 2025 (NSB), reported by Kuensel / FreshPlaza
    y = ["2020", "2024"]
    fig, (a1, a2) = plt.subplots(1, 2, figsize=(8, 4.2))
    r = a1.bar(y, [2175, 1122], color=[GOLD, RED], width=.5); a1.bar_label(r, labels=["2,175", "1,122"])
    a1.set_ylim(0, 2600); a1.set_ylabel("Production (tonnes)", fontweight="bold"); a1.set_title("Production", fontweight="bold")
    r = a2.bar(y, [5543, 2547], color=[GREEN, GREY], width=.5); a2.bar_label(r, labels=["5,543", "2,547"])
    a2.set_ylim(0, 6500); a2.set_ylabel("Harvested area (hectares)", fontweight="bold"); a2.set_title("Harvested area", fontweight="bold")
    for a in (a1, a2):
        a.grid(axis="y", alpha=.4); a.set_axisbelow(True); a.yaxis.set_major_formatter(matplotlib.ticker.StrMethodFormatter("{x:,.0f}"))
    fig.suptitle("Cardamom in Bhutan, 2020 and 2024", fontweight="bold")
    save(fig, "b36-cardamom", "Source: National Statistics Bureau, Integrated Agriculture and Livestock Census of Bhutan 2025 (reported by Kuensel)")


def milk():
    m, v = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"], [12, 15, 14, 18, 21, 24]
    fig, ax = plt.subplots(figsize=(6.8, 4.2)); ax.plot(m, v, marker="o", color=BLUE, linewidth=2)
    for x, y in zip(m, v):
        ax.annotate(str(y), (x, y), textcoords="offset points", xytext=(0, 7), ha="center")
    ax.set_ylim(0, 28); ax.grid(alpha=.4); ax.set_ylabel("Milk collected (thousand litres)", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold")
    ax.set_title("Milk Collected by a Dairy Cooperative", fontweight="bold"); save(fig, "b36-milk")


def income():
    lab, v = ["Vegetables 35%", "Dairy 25%", "Orchard 20%", "Weaving 10%", "Other 10%"], [35, 25, 20, 10, 10]
    fig, ax = plt.subplots(figsize=(6.5, 4.4))
    ax.pie(v, labels=lab, colors=[GREEN, BLUE, GOLD, RED, GREY], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("A Farming Household's Income of Nu. 240,000 a Year", fontweight="bold"); save(fig, "b36-income")


def tiller():
    t, d = [0, 1.25, 2, 3], [0, 20, 20, 36]
    fig, ax = plt.subplots(figsize=(6.5, 4.2)); ax.plot(t, d, color=RED, linewidth=2, marker="o")
    ax.set_xlim(0, 3.25); ax.set_ylim(0, 40); ax.set_xticks([k / 4 for k in range(14)])
    ax.set_xticklabels(["0", "", "", "", "1", "", "", "", "2", "", "", "", "3", ""]); ax.grid(alpha=.4)
    ax.set_xlabel("Time (hours; each small step is 15 minutes)", fontweight="bold"); ax.set_ylabel("Distance from home (km)", fontweight="bold")
    ax.set_title("A Power Tiller's Trip to the Market", fontweight="bold"); save(fig, "b36-tiller")


def dots():
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.8))
    for k, ax in enumerate(axs):
        ax.set_xlim(-.8, 5.8); ax.set_ylim(-.8, 5.8); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        if k == 4:
            ax.text(2.5, 1.8, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        n = k + 2  # figure k + 1: outline of a square with k + 2 dots on each side
        for r in range(n):
            for c in range(n):
                if r in (0, n - 1) or c in (0, n - 1):
                    ax.add_patch(Circle((c, r), .32, facecolor=GOLD, edgecolor="black"))
    fig.suptitle("How many dots will Figure 5 have?", fontweight="bold"); save(fig, "b36-dots")


def squares():
    data = [((5, 2, 3, 4), "14"), ((6, 1, 2, 3), "16"), ((7, 3, 2, 4), "?")]  # (top-left, top-right, bottom-left, bottom-right)
    fig, axs = plt.subplots(1, 3, figsize=(9, 3.4))
    for ax, ((tl, tr, bl, br), mid) in zip(axs, data):
        ax.set_xlim(-1.5, 1.5); ax.set_ylim(-1.5, 1.5); ax.set_aspect("equal"); ax.axis("off")
        ax.add_patch(Polygon([(-1, -1), (1, -1), (1, 1), (-1, 1)], closed=True, fill=False, linewidth=2))
        for (x, y), n in zip([(-1.2, 1.2), (1.2, 1.2), (-1.2, -1.2), (1.2, -1.2)], (tl, tr, bl, br)):
            ax.text(x, y, str(n), ha="center", va="center", fontsize=16, fontweight="bold")
        ax.text(0, 0, mid, ha="center", va="center", fontsize=20, fontweight="bold", color=RED if mid == "?" else "black")
    fig.suptitle("Find the missing number.", fontweight="bold"); save(fig, "b36-squares")


for f in (livestock, cardamom, milk, income, tiller, dots, squares):
    f()
