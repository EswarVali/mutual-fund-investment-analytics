# Mutual Fund Investment & Portfolio Analytics

[![Live Dashboard](https://img.shields.io/badge/Live%20Dashboard-GitHub%20Pages-01B8AA?style=for-the-badge&logo=githubpages&logoColor=white)](https://eswarvali.github.io/mutual-fund-investment-analytics/)

[![Tools](https://img.shields.io/badge/Tools-Excel%20%7C%20SQLite%20%7C%20Power%20BI%20%7C%20HTML%2FJS-F2C80F?style=for-the-badge)](https://github.com/EswarVali/mutual-fund-investment-analytics)

> **🚀 Live Interactive Dashboard:** [Explore the Dashboard](https://eswarvali.github.io/mutual-fund-investment-analytics/)

An end-to-end mutual fund analytics project exploring investor activity, SIP and lump-sum contributions, redemption patterns, monthly net investment flows, and fund-category trends using Microsoft Excel, SQL (SQLite), Power BI, and an interactive web dashboard.

---

## 📌 Project Objective

Analyze mutual fund investment activity over a two-year period (2025–2026) to understand:

- Monthly gross investments, redemptions, and net investment flows.
- Contribution patterns across SIP, Lump Sum, and Redemption transactions.
- Fund-level and category-level investment trends.
- Historical NAV movements across 12 fictional mutual funds.
- Investor segmentation across 8 Indian cities and 3 risk profiles: Aggressive, Moderate, and Conservative.

## 📊 Key Highlights

Based on completed transactions in the synthetic dataset:

| Metric | Value |
|---|---:|
| Gross Investments | ₹83,77,898.32 |
| Total Redemptions | ₹22,92,984.04 |
| Net Investment Flow | ₹60,84,914.28 |
| Completed Transactions | 514 |
| Investor Profiles | 80 |
| Mutual Funds Tracked | 12 |

**Net Investment Flow = Gross Investments − Redemptions**

## 🗂️ Dataset Overview

The project uses fictional/synthetic records created for analytical demonstration.

| Table | Records | Description |
|---|---:|---|
| Investors | 80 | Fictional investor profiles, cities, join dates and risk profiles |
| Funds | 12 | Fictional mutual funds across Equity, Debt, Hybrid and Index categories |
| Transactions | 700 | SIP, Lump Sum and Redemption records across 2025–2026 |
| NAV History | 288 | Synthetic monthly NAV observations (24 months × 12 funds) |

**Disclaimer:** All investor names, fund names, transactions and NAV values are fictional. They do not represent actual investors, real mutual funds, or actual market performance.

## 📁 Repository Structure

```text
mutual-fund-investment-analytics/
│
├── index.html
│
├── Mutual_Fund_Investment_Portfolio_Analytics.xlsx
│
├── mutual_fund_analysis.sql
│
├── README.md
│
└── screenshots/
    ├── excel_dashboard.png
    └── powerbi_dashboard.png
```

## 🛠️ Tools & Technologies

| Tool | Application |
|---|---|
| Microsoft Excel | Data cleaning, PivotTables, formulas and dashboard reporting |
| SQL (SQLite) | Data aggregation, joins and financial analysis |
| Microsoft Power BI | Data modelling, DAX measures and interactive reporting |
| HTML, CSS, JavaScript | Interactive web dashboard |
| GitHub Pages | Dashboard hosting and project deployment |

## 📈 Project Walkthrough

### 1. Microsoft Excel

- Organised investor, fund, transaction and NAV datasets into structured Excel tables.
- Used data cleaning and lookup techniques to prepare financial datasets.
- Applied PivotTables and formulas for investment and redemption analysis.
- Developed a dashboard to present key financial metrics and monthly trends.

### 2. SQL (SQLite)

Developed analytical queries to investigate:

- Transaction activity by type and status.
- Monthly gross investments, redemptions and net flows.
- Fund-category-wise investment flows.
- Investor participation and transaction totals.
- Top mutual funds by net investment flow.
- SIP versus lump-sum contribution patterns.

**SQL concepts:** SELECT, WHERE, GROUP BY, ORDER BY, CASE WHEN, SUM, COUNT, AVG, LEFT JOIN and INNER JOIN.

### 3. Power BI Desktop

The Power BI reporting design uses a relational data model connecting four datasets.

**Data relationships:**

- Investors[InvestorID] → Transactions[InvestorID]
- Funds[FundID] → Transactions[FundID]
- Funds[FundID] → NAV History[FundID]

**Core DAX Measures:**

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

Net Investment Flow =
[Gross Investments] - [Redemptions]

Completed Transactions =
CALCULATE(
    COUNTROWS(Transactions),
    Transactions[Status] = "Completed"
)
```

**Recommended visualisations:**

- KPI Cards: Gross Investments, Redemptions, Net Investment Flow and Completed Transactions.
- Monthly Trend: Gross Investments versus Redemptions.
- Category Analysis: Investment flows by fund category.
- Transaction Mix: SIP, Lump Sum and Redemption distribution.
- Fund Analysis: Fund-level investment flows.
- Slicers: Transaction Date, City, Risk Profile and Fund Category.

### 4. Interactive Web Dashboard

The project also includes a standalone interactive dashboard built using HTML, CSS and JavaScript and deployed through GitHub Pages.

**Live Dashboard:** [https://eswarvali.github.io/mutual-fund-investment-analytics/](https://eswarvali.github.io/mutual-fund-investment-analytics/)

**Dashboard Features:**

- Four report pages: Executive Overview, Fund & NAV Analysis, Investor Insights and Transactions Matrix.
- Dynamic filtering by Year, Status, Risk Profile, City and Category.
- Interactive NAV comparison across 24 monthly observations.
- Searchable transaction records with conditional data bars.
- Interactive charts and financial KPI summaries.

*Note: The GitHub Pages dashboard is a standalone web implementation inspired by Power BI reporting. It is separate from Power BI Desktop and Power BI Service.*

## 💡 Key Business Insights

The analysis focuses on identifying:

1. **Investment trends:** Understanding monthly investment inflows and redemption activity.
2. **Net investment flows:** Evaluating the difference between completed investments and redemptions.
3. **Investment preferences:** Comparing SIP and lump-sum transaction activity.
4. **Fund-category trends:** Identifying categories attracting higher net investment flows.
5. **Investor segmentation:** Exploring investor participation across geographical locations and risk profiles.

These insights are derived from the fictional demonstration dataset and should not be interpreted as actual market research.

## 👨‍💻 Author

**Eswar Vali**

B.Tech – Information Technology

[GitHub Profile](https://github.com/EswarVali)

[Live Project Dashboard](https://eswarvali.github.io/mutual-fund-investment-analytics/)
