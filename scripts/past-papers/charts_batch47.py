"""Charts and figure-series pictures for PE batch 47 in the BCSE PE style (theme: INDUSTRY AND BUSINESS).
REAL figures (founder, 30 Nov 2026), source printed on each chart:
  b47-sectors   shares of GDP by sector, 2024: services 54.18%, secondary 31.67%, primary 14.15% (National Statistics
                Bureau, National Accounts Statistics 2025, https://www.nsb.gov.bt/wp-content/uploads/dlm_uploads/2025/08/NAS-2025-Latest-WEB.pdf,
                as reported by Bhutan Today and BBS).
  b47-licences  active cottage and medium industry licences 2023-2025: cottage 9,738 / 10,478 / 11,154; medium 911 / 777 / 821
                (Department of Industry, MoICE, Annual Industry Report 2024-2025, as reported by BBS, https://www.bbs.bt/238963/).
The all-licences / services-licences figures are a table inside the question stems, not a picture. Everything else is illustrative.
Usage: python3 -I charts_batch47.py <out dir>"""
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


def sectors():  # REAL: NSB National Accounts Statistics 2025
    lab = ["Services sector\n54.18%", "Secondary sector\n31.67%", "Primary sector\n14.15%"]; v = [54.18, 31.67, 14.15]
    fig, ax = plt.subplots(figsize=(7, 4.8))
    ax.pie(v, labels=lab, colors=[BLUE, GOLD, GREEN], startangle=90, counterclock=False, wedgeprops={"edgecolor": "white"})
    ax.set_title("Share of Bhutan's GDP by Sector, 2024", fontweight="bold")
    save(fig, "b47-sectors", "Source: National Statistics Bureau, National Accounts Statistics 2025")


def licences():  # REAL: Department of Industry, Annual Industry Report 2024-2025 (BBS)
    y = ["2023", "2024", "2025"]; c = [9738, 10478, 11154]; m = [911, 777, 821]
    fig, ax = plt.subplots(figsize=(7.4, 4.6)); x = range(3); w = .36
    r1 = ax.bar([i - w / 2 for i in x], c, w, label="Cottage", color=BLUE); r2 = ax.bar([i + w / 2 for i in x], m, w, label="Medium", color=RED)
    ax.bar_label(r1, labels=[f"{v:,}" for v in c]); ax.bar_label(r2, labels=[f"{v:,}" for v in m])
    ax.set_xticks(list(x)); ax.set_xticklabels(y); ax.set_ylim(0, 13000); ax.legend(loc="upper left")
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda v, _: f"{int(v):,}"))
    ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True); ax.set_ylabel("Active licences", fontweight="bold"); ax.set_xlabel("Year", fontweight="bold")
    ax.set_title("Active Cottage and Medium Industry Licences in Bhutan", fontweight="bold")
    save(fig, "b47-licences", "Source: Department of Industry (MoICE), Annual Industry Report 2024-2025, reported by BBS")


def output():
    n = ["Dorji", "Pema", "Sonam", "Yeshi", "Kinga"]; v = [42, 36, 48, 30, 39]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); r = ax.bar(n, v, color=GREEN, width=.55)
    ax.bar_label(r); ax.set_ylim(0, 60); ax.grid(axis="y", alpha=.4); ax.set_axisbelow(True)
    ax.set_ylabel("Mats woven", fontweight="bold"); ax.set_xlabel("Worker", fontweight="bold")
    ax.set_title("Mats Woven in One Week at a Cottage Industry (illustrative)", fontweight="bold"); save(fig, "b47-output")


def power():
    m = ["Jan", "Feb", "Mar", "Apr", "May", "Jun"]; v = [1200, 1350, 1100, 1500, 1650, 1400]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(m, v, marker="o", color=RED, linewidth=2)
    for i, val in enumerate(v): ax.annotate(f"{val:,}", (i, val), textcoords="offset points", xytext=(0, 9), ha="center")
    ax.set_ylim(800, 1900); ax.grid(alpha=.4); ax.set_ylabel("Electricity used (units)", fontweight="bold"); ax.set_xlabel("Month", fontweight="bold")
    ax.yaxis.set_major_formatter(matplotlib.ticker.FuncFormatter(lambda x, _: f"{int(x):,}"))
    ax.set_title("Monthly Electricity Use of a Small Factory (illustrative)", fontweight="bold"); save(fig, "b47-power")


def truck():
    t = [7, 8.5, 9.25, 10.75]; d = [0, 60, 60, 150]
    fig, ax = plt.subplots(figsize=(7.2, 4.4)); ax.plot(t, d, marker="o", color=BLUE, linewidth=2)
    for a, b in zip(t, d): ax.annotate(f"{b} km", (a, b), textcoords="offset points", xytext=(4 if b == 0 else -16, 8))
    ax.set_xticks([7, 7.5, 8, 8.5, 9, 9.25, 9.5, 10, 10.5, 10.75, 11])
    ax.set_xticklabels(["7:00", "", "8:00", "8:30", "", "9:15", "", "10:00", "", "10:45", "11:00"])
    ax.set_xlim(6.9, 11.1); ax.set_ylim(0, 170); ax.grid(alpha=.4)
    ax.set_xlabel("Time", fontweight="bold"); ax.set_ylabel("Distance from the factory (km)", fontweight="bold")
    ax.set_title("A Delivery Truck's Journey (illustrative)", fontweight="bold"); save(fig, "b47-truck")


def clocks():
    hrs = [12, 2, 5, 9, None]
    fig, axs = plt.subplots(1, 5, figsize=(11, 2.9))
    for k, (ax, h) in enumerate(zip(axs, hrs)):
        ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1.3, 1.3); ax.set_aspect("equal"); ax.axis("off"); ax.set_title(f"Figure {k + 1}", fontsize=10)
        ax.add_patch(Circle((0, 0), 1.1, fill=False, linewidth=1.5))
        for n in range(1, 13):
            a = math.radians(90 - 30 * n); ax.text(.88 * math.cos(a), .88 * math.sin(a), str(n), ha="center", va="center", fontsize=7)
        if h is None:
            ax.text(0, 0, "?", ha="center", va="center", fontsize=30, fontweight="bold"); continue
        a = math.radians(90 - 30 * h)
        ax.annotate("", xy=(.68 * math.cos(a), .68 * math.sin(a)), xytext=(0, 0), arrowprops=dict(arrowstyle="-|>", color=RED, lw=2.5))
        ax.add_patch(Circle((0, 0), .05, color="black"))
    fig.suptitle("The hand moves on by a rule. To which number will it point in Figure 5?", fontweight="bold"); save(fig, "b47-clocks")


def circles():
    data = [(4, 6, "14"), (5, 7, "23"), (8, 3, "?")]
    fig, axs = plt.subplots(1, 3, figsize=(9, 3.4))
    for ax, (a, b, low) in zip(axs, data):
        ax.set_xlim(-1.3, 1.3); ax.set_ylim(-1.3, 1.3); ax.set_aspect("equal"); ax.axis("off")
        ax.add_patch(Circle((0, 0), 1.1, fill=False, linewidth=2)); ax.plot([-1.1, 1.1], [0, 0], color="black", linewidth=2); ax.plot([0, 0], [0, 1.1], color="black", linewidth=2)
        ax.text(-.5, .45, str(a), ha="center", va="center", fontsize=18, fontweight="bold"); ax.text(.5, .45, str(b), ha="center", va="center", fontsize=18, fontweight="bold")
        ax.text(0, -.5, low, ha="center", va="center", fontsize=20, fontweight="bold", color=RED if low == "?" else "black")
    fig.suptitle("Find the number that replaces the question mark.", fontweight="bold"); save(fig, "b47-circles")


for f in (sectors, licences, output, power, truck, clocks, circles):
    f()
