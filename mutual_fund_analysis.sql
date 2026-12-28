-- Mutual Fund Investment & Portfolio Analytics
-- SQLite-compatible queries. Import workbook sheets as tables:
-- Investors, Funds, Transactions, NAV_History.
-- All source records are synthetic demonstration data.

-- 1. Transaction activity by type and status
SELECT TransactionType, Status, COUNT(*) AS transaction_count,
       ROUND(SUM(AmountINR), 2) AS total_amount
FROM Transactions
GROUP BY TransactionType, Status
ORDER BY total_amount DESC;

-- 2. Monthly gross investments, redemptions and net flows
SELECT strftime('%Y-%m', TransactionDate) AS month,
       ROUND(SUM(CASE WHEN TransactionType <> 'Redemption' AND Status='Completed' THEN AmountINR ELSE 0 END),2) AS gross_investments,
       ROUND(SUM(CASE WHEN TransactionType = 'Redemption' AND Status='Completed' THEN AmountINR ELSE 0 END),2) AS redemptions,
       ROUND(SUM(CASE WHEN Status='Completed' AND TransactionType <> 'Redemption' THEN AmountINR
                      WHEN Status='Completed' AND TransactionType = 'Redemption' THEN -AmountINR ELSE 0 END),2) AS net_flow
FROM Transactions
GROUP BY strftime('%Y-%m', TransactionDate)
ORDER BY month;

-- 3. Fund category-wise investment flows
SELECT f.Category,
       ROUND(SUM(CASE WHEN t.Status='Completed' AND t.TransactionType <> 'Redemption' THEN t.AmountINR ELSE 0 END),2) AS gross_investments,
       ROUND(SUM(CASE WHEN t.Status='Completed' AND t.TransactionType = 'Redemption' THEN t.AmountINR ELSE 0 END),2) AS redemptions,
       ROUND(SUM(CASE WHEN t.Status='Completed' AND t.TransactionType <> 'Redemption' THEN t.AmountINR
                      WHEN t.Status='Completed' AND t.TransactionType = 'Redemption' THEN -t.AmountINR ELSE 0 END),2) AS net_flow
FROM Transactions t
JOIN Funds f ON f.FundID=t.FundID
GROUP BY f.Category
ORDER BY net_flow DESC;

-- 4. Investor participation and transaction totals
SELECT i.InvestorID, i.InvestorName, i.City,
       COUNT(t.TransactionID) AS transaction_count,
       ROUND(SUM(CASE WHEN t.Status='Completed' AND t.TransactionType <> 'Redemption' THEN t.AmountINR ELSE 0 END),2) AS invested,
       ROUND(SUM(CASE WHEN t.Status='Completed' AND t.TransactionType = 'Redemption' THEN t.AmountINR ELSE 0 END),2) AS redeemed
FROM Investors i
LEFT JOIN Transactions t ON t.InvestorID=i.InvestorID
GROUP BY i.InvestorID, i.InvestorName, i.City
ORDER BY invested DESC;

-- 5. Top 10 funds by net completed investment flow
SELECT f.FundName, f.Category,
       ROUND(SUM(CASE WHEN t.Status='Completed' AND t.TransactionType <> 'Redemption' THEN t.AmountINR
                      WHEN t.Status='Completed' AND t.TransactionType = 'Redemption' THEN -t.AmountINR ELSE 0 END),2) AS net_flow
FROM Funds f
LEFT JOIN Transactions t ON t.FundID=f.FundID
GROUP BY f.FundID, f.FundName, f.Category
ORDER BY net_flow DESC
LIMIT 10;

-- 6. SIP vs lump-sum contribution
SELECT TransactionType, COUNT(*) AS transaction_count,
       ROUND(SUM(AmountINR),2) AS completed_amount,
       ROUND(AVG(AmountINR),2) AS average_ticket_size
FROM Transactions
WHERE Status='Completed' AND TransactionType IN ('SIP','Lump Sum')
GROUP BY TransactionType;
