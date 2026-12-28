
# Mutual Fund Investment & Portfolio Analytics

[![Live Dashboard](https://img.shields.io/badge/Live%20Dashboard-GitHub%20Pages-01B8AA?style=for-the-badge&logo=githubpages&logoColor=white)](https://eswarvali.github.io/mutual-fund-investment-analytics/)

[![Tools](https://img.shields.io/badge/Tools-Excel%20%7C%20SQLite%20%7C%20Power%20BI%20%7C%20HTML%2FJS-F2C80F?style=for-the-badge)](https://github.com/EswarVali/mutual-fund-investment-analytics)

**An end-to-end mutual fund analytics project** exploring investor activity, SIP and lump-sum contributions, redemption patterns, monthly net investment flows, fund-category trends and historical NAV movements using Microsoft Excel, SQL (SQLite), Power BI and an interactive web dashboard.

🚀 **Live Interactive Dashboard:** [Explore the Dashboard](https://eswarvali.github.io/mutual-fund-investment-analytics/)

---

## 📌 Project Objective

Analyse mutual fund investment activity over a two-year period (2025–2026) to understand:

- Monthly gross investments, redemptions and net investment flows.
- Contribution patterns across SIP, Lump Sum and Redemption transactions.
- Fund-level and category-level investment trends.
- Historical NAV movements across 12 fictional mutual funds.
- Investor segmentation across 8 Indian cities and 3 risk profiles: Aggressive, Moderate and Conservative.
- Transaction activity and investor participation patterns.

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

All investment and redemption metrics are calculated using completed transactions only. The transaction dataset contains 700 records, including completed and non-completed transactions.

## 🗂️ Dataset Overview

The project uses fictional/synthetic records created for analytical demonstration.

| Table | Records | Description |
|---|---:|---|
| Investors | 80 | Fictional investor profiles, cities, join dates and risk profiles |
| Funds | 12 | Fictional mutual funds across Equity, Debt, Hybrid and Index categories |
| Transactions | 700 | SIP, Lump Sum and Redemption records across 2025–2026 |
| NAV History | 288 | Synthetic monthly NAV observations (24 months × 12 funds) |

**Disclaimer:** All investor names, fund names, transactions and NAV values are fictional. They do not represent actual investors, real mutual funds or actual market performance.

## 📁 Repository Structure

```text
mutual-fund-investment-analytics/
│
├── Mutual_Fund_Investment_Portfolio_Analytics.xlsx
├── README.md
├── index.html
└── mutual_fund_analysis.sql
```

## 🛠️ Tools & Technologies

| Tool | Application |
|---|---|
| Microsoft Excel | Data cleaning, formulas, PivotTables and dashboard reporting |
| SQL (SQLite) | Data aggregation, joins and financial analysis |
| Microsoft Power BI | Data modelling, DAX measures and interactive reporting |
| HTML | Dashboard structure |
| CSS | Dashboard styling and responsive layout |
| JavaScript | Dynamic filtering, KPI calculations and interactive charts |
| GitHub Pages | Web dashboard hosting and deployment |

---

## 📈 Project Walkthrough

### 1. Microsoft Excel

Used Excel to organise, clean and analyse the financial datasets.

**Key Activities:**

- Organised investor, fund, transaction and NAV datasets into structured tables.
- Applied data cleaning and lookup techniques to prepare financial datasets.
- Used PivotTables and formulas for investment and redemption analysis.
- Analysed transaction activity and monthly investment trends.
- Developed an Excel dashboard to present key financial metrics and monthly trends.

### 2. SQL (SQLite)

Developed analytical SQL queries to investigate investment activity and financial performance.

**Key Analysis:**

- Transaction activity by type and status.
- Monthly gross investments, redemptions and net investment flows.
- Fund-category-wise investment flows.
- Investor participation and transaction totals.
- Top mutual funds by net investment flow.
- SIP versus lump-sum contribution patterns.

**SQL Concepts Used:**

`SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `CASE WHEN`, `SUM`, `COUNT`, `AVG`, `LEFT JOIN` and `INNER JOIN`.

### 3. Power BI Desktop Dashboard

Developed an interactive Power BI reporting solution using a relational data model connecting four datasets.

**Data Model Relationships:**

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

**Dashboard Visualisations:**

- KPI Cards: Gross Investments, Redemptions, Net Investment Flow and Completed Transactions.
- Monthly Trend: Gross Investments versus Redemptions.
- Category Analysis: Investment flows by fund category.
- Transaction Mix: SIP, Lump Sum and Redemption distribution.
- Fund Analysis: Fund-level investment performance.
- Investor Analysis: Investor participation and risk-profile segmentation.
- Slicers: Transaction Date, City, Risk Profile and Fund Category.

### 4. Interactive Web Dashboard

Developed a separate interactive financial analytics dashboard using HTML, CSS and JavaScript and deployed it through GitHub Pages.

**Live Dashboard:** [Explore the Interactive Dashboard](https://eswarvali.github.io/mutual-fund-investment-analytics/)

#### Dashboard Pages & Features

**Executive Overview**

- KPI cards displaying Gross Investments, Redemptions, Net Investment Flow, Transactions, Active Investors and Active Funds.
- Monthly cash flow trend comparing investments and redemptions.
- Investment mix by transaction type.
- Net investment flow by fund category.
- Gross investment distribution by investor risk profile.

**Fund & NAV Analysis**

- Interactive 24-month historical NAV comparison.
- Dynamic fund selection and Top 3 fund comparison.
- Fund-level performance summary and category-wise information.

**Investor Insights**

- Investor segmentation across geographical locations.
- Risk-profile-based investor analysis.
- Investment activity and participation trends.

**Transactions Matrix**

- Searchable transaction records.
- Transaction-level financial information.
- Dynamic filtering and conditional data visualisation.

**Interactive Features**

- Dynamic filtering by Year, Status, Risk Profile, City and Category.
- Interactive charts and financial KPI calculations.
- NAV comparisons across 24 monthly observations.
- Searchable transaction records.

*Note: The web dashboard is a standalone implementation inspired by business intelligence reporting. It is separate from Microsoft Power BI Desktop and Power BI Service.*

---

## 💡 Key Analytical Questions

The project explores the following business and investment-related questions:

1. **Investment Trends:** How do monthly investment inflows and redemption activities change over time?
2. **Net Investment Flows:** What is the difference between completed investments and redemptions?
3. **Investment Preferences:** How do SIP and lump-sum contributions compare?
4. **Fund-Category Trends:** Which fund categories attract higher net investment flows in the synthetic dataset?
5. **Investor Segmentation:** How is investor participation distributed across geographical locations and risk profiles?
6. **NAV Analysis:** How do historical NAV values vary across the selected mutual fund schemes?

These analyses demonstrate financial data interpretation, investment activity monitoring and business intelligence reporting.

## 📚 Key Learnings

- Financial dataset organisation and data cleaning.
- SQL-based financial data analysis.
- Excel-based investment analysis and reporting.
- Power BI data modelling and DAX calculations.
- Interactive dashboard development using HTML, CSS and JavaScript.
- Investment inflow, redemption and net flow analysis.
- Investor segmentation and fund-category analysis.
- Business intelligence and data visualisation.

## ⚠️ Disclaimer

This project is developed strictly for educational and portfolio demonstration purposes.

All investor profiles, mutual fund schemes, transactions and NAV values are fictional and synthetically generated.

The analysis does not represent actual investment products, real investor behaviour or financial market performance. It should not be considered investment advice.

## 👨‍💻 Author

**Eswar Vali**

B.Tech – Information Technology

[GitHub Profile](https://github.com/EswarVali)

[Live Project Dashboard](https://eswarvali.github.io/mutual-fund-investment-analytics/)
