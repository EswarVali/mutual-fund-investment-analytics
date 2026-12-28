# Mutual Fund Investment & Portfolio Analytics

[![Live Dashboard](https://img.shields.io/badge/Live%20Dashboard-GitHub%20Pages-01B8AA?style=for-the-badge&logo=githubpages&logoColor=white)](https://eswarvali.github.io/mutual-fund-investment-analytics/)
[![Tools](https://img.shields.io/badge/Tools-Excel%20%7C%20SQLite%20%7C%20Power%20BI%20%7C%20HTML%2FJS-F2C80F?style=for-the-badge)](https://eswarvali.github.io/mutual-fund-investment-analytics/)

> **🚀 Live Interactive Dashboard:** **[https://eswarvali.github.io/mutual-fund-investment-analytics/](https://eswarvali.github.io/mutual-fund-investment-analytics/)**

An end-to-end portfolio analytics project exploring investor activity, SIP and lump-sum contributions, redemption patterns, monthly net investment flows, and fund-category trends using a relational dataset across **Microsoft Excel**, **SQL (SQLite)**, **Power BI**, and an interactive **web dashboard**.

---

## 📌 Project Objective
Analyze mutual fund investment behavior over a two-year period (2025–2026) to uncover:
- Monthly gross inflows, redemptions, and net investment flow trends.
- Contribution mix across **SIP**, **Lump Sum**, and **Redemption** transactions.
- Fund-level and category-level performance alongside 24-month **NAV** trajectories.
- Investor segmentation across **8 Indian cities** and **3 risk profiles** (*Aggressive*, *Moderate*, *Conservative*).

---

## 📊 Key Highlights (Completed Transactions)
| Metric | Value |
| :--- | ---: |
| **Gross Investments** | ₹8,377,898.32 |
| **Total Redemptions** | ₹2,292,984.04 |
| **Net Investment Flow** | ₹6,084,914.28 |
| **Completed Transactions** | 514 |
| **Unique Investors** | 80 |
| **Mutual Funds Tracked** | 12 |

---

## 🗂️ Dataset Overview
The dataset consists of fictional / synthetic records created purely for portfolio demonstration:

| Table Name | Records | Description |
| :--- | :---: | :--- |
| `Investors` | 80 | Fictional investor profiles (ID, City, Join Date, Risk Profile) |
| `Funds` | 12 | Fictional mutual funds across Equity, Debt, Hybrid, and Index categories |
| `Transactions` | 700 | SIP, Lump Sum, and Redemption records (2025–2026) with status |
| `NAV History` | 288 | Synthetic monthly NAV observations (24 months × 12 funds) |

> *Disclaimer: All names, transactions, and NAV values are invented. They do not represent real investor data, actual mutual funds, or real-world performance figures.*

---

## 📁 Repository Files
- **`index.html`** — Standalone, interactive Power BI–style web dashboard hosted via GitHub Pages.
- **`Mutual_Fund_Investment_Portfolio_Analytics.xlsx`** — Source tables, formula-driven analysis, and Excel dashboard.
- **`mutual_fund_analysis.sql`** — SQLite queries for activity, monthly flows, categories, investors, and fund rankings.
- **`README.md`** — Project documentation and build instructions.

---

## 🛠️ Walkthroughs

### 1. Microsoft Excel
1. Start with the **Read Me** tab for workbook navigation.
2. Inspect the four source-data tabs and their structured Excel tables.
3. Review the **Analysis** sheet for gross investments, redemptions, net flow, and monthly/category summaries.
4. Open the **Dashboard** sheet. *(If formulas do not recalculate automatically, open the workbook in Microsoft Excel and press `Ctrl + Alt + F9`.)*

### 2. SQL (SQLite)
1. Import the four data sheets into SQLite (DB Browser for SQLite is a great beginner-friendly option).
2. Keep the table names exactly as:
   - `Investors`
   - `Funds`
   - `Transactions`
   - `NAV_History`
3. Execute the analytical queries in **`mutual_fund_analysis.sql`**.

### 3. Power BI Desktop Build Steps
1. **Get Data** → Excel workbook → select `Investors`, `Funds`, `Transactions`, and `NAV History`.
2. In **Model View**, establish one-to-many relationships:
   - `Investors[InvestorID]` → `Transactions[InvestorID]`
   - `Funds[FundID]` → `Transactions[FundID]`
   - `Funds[FundID]` → `NAV History[FundID]`
3. Create the core **DAX Measures**:

```dax
Gross Investments =
CALCULATE(
    SUM(Transactions[AmountINR]),
    Transactions[Status] = "Completed",
    Transactions[TransactionType] <> "Redemption"
)

Redemptions =
CALCULATE(
    SUM(Transactions[AmountINR]),
    Transactions[Status] = "Completed",
    Transactions[TransactionType] = "Redemption"
)

Net Investment Flow = [Gross Investments] - [Redemptions]

Completed Transactions =
CALCULATE(
    COUNTROWS(Transactions),
    Transactions[Status] = "Completed"
)
```

4. **Build Visuals**:
   - **KPI Cards:** Gross Investments, Redemptions, Net Investment Flow, Completed Transactions.
   - **Line Chart:** Transaction month vs. Gross Investments and Redemptions.
   - **Clustered Bar Chart:** Fund Category vs. Gross Investments and Redemptions.
   - **Donut Chart:** Transaction Type vs. transaction count (filtered to `Status = "Completed"`).
   - **Bar Chart:** Fund Name vs. Net Investment Flow.
   - **Slicers:** Transaction Date, City, Risk Profile, Category.

---

## 🌐 Live Web Dashboard Features
Explore the live version at **[https://eswarvali.github.io/mutual-fund-investment-analytics/](https://eswarvali.github.io/mutual-fund-investment-analytics/)**:
- **Four Report Pages:** *Executive Overview*, *Fund & NAV Analysis*, *Investor Insights*, and *Transactions Matrix*.
- **Dynamic Cross-Filtering:** Filter all visuals simultaneously by Year, Status, Risk Profile, City, and Category.
- **Interactive NAV Comparison:** Compare 24-month NAV trajectories across funds.
- **Searchable Transactions Matrix:** Filter and inspect transaction records with conditional data bars.
