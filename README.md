# Mutual Fund Investment & Portfolio Analytics

**Tools:** Microsoft Excel, SQL (SQLite), Power BI  
**Dataset:** Fictional / synthetic records created for portfolio demonstration.

## Project objective
Explore investor activity, SIP and lump-sum contributions, redemption patterns, monthly net investment flows and fund-category trends using a small relational dataset.

## Dataset
- `Investors`: 80 fictional investor profiles.
- `Funds`: 12 fictional mutual funds and categories.
- `Transactions`: 700 fictional SIP, lump-sum and redemption records (2025–2026).
- `NAV History`: 288 synthetic monthly NAV observations for 12 funds.

All names, transactions and NAV values are invented. They are not real investor data, actual mutual funds or actual performance figures.

## Files
- `Mutual_Fund_Investment_Portfolio_Analytics.xlsx` — source tables, formula-driven analysis and Excel dashboard.
- `mutual_fund_analysis.sql` — SQLite queries for activity, monthly flows, categories, investors and fund rankings.

## Excel walkthrough
1. Start with **Read Me**.
2. Inspect the four source-data tabs and their Excel tables.
3. Review the **Analysis** sheet for gross investments, redemptions, net flow and monthly/category summaries.
4. Open **Dashboard**. If formulas do not calculate immediately, open the workbook in Microsoft Excel and press `Ctrl + Alt + F9`.

## SQL walkthrough
Import the four data sheets into SQLite (DB Browser for SQLite is a beginner-friendly option). Keep the table names exactly as `Investors`, `Funds`, `Transactions`, and `NAV_History`. Run the queries in `mutual_fund_analysis.sql`.

## Power BI build steps
1. Get Data → Excel workbook → select `Investors`, `Funds`, `Transactions`, and `NAV History`.
2. In Model view, create one-to-many relationships:
   - `Investors[InvestorID]` → `Transactions[InvestorID]`
   - `Funds[FundID]` → `Transactions[FundID]`
   - `Funds[FundID]` → `NAV History[FundID]`
3. Create these measures:

```DAX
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

4. Build visuals:
   - Cards: Gross Investments, Redemptions, Net Investment Flow, Completed Transactions.
   - Line chart: Transaction month vs Gross Investments and Redemptions.
   - Clustered bar chart: Fund Category vs Gross Investments and Redemptions.
   - Donut chart: Transaction Type vs transaction count (filter Status to Completed).
   - Bar chart: Fund Name vs Net Investment Flow.
   - Slicers: Transaction Date, City, Risk Profile, Category.

## Important analytical note
This project analyses transaction cash flows, not portfolio performance. NAV History is included for a future NAV trend / return-analysis extension. Do not describe net investment flow as investor profit or investment return. The synthetic NAV series must not be presented as actual fund NAVs.

## Suggested resume wording
- Built a mutual fund analytics project using fictional investor, fund, transaction and historical NAV datasets.
- Analysed SIP, lump-sum and redemption activity to evaluate investor participation and monthly net investment flows.
- Used Excel tables, formulas and dashboard charts to summarise investment activity and category-wise trends.
- Wrote SQL queries for investor participation, monthly flows and fund-category analysis.
- Prepared a Power BI dashboard blueprint with KPI measures, relationship design and interactive visual recommendations.

## Next improvement
After completing the Power BI report yourself, add screenshots of the Excel dashboard and Power BI report to this repository. Keep the source data clearly labelled as synthetic.
