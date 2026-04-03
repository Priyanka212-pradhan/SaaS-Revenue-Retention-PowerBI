-- This creates a 'View' so Power BI can find it easily tomorrow
CREATE VIEW vw_RevenueRisk AS
WITH MonthlySummary AS (
    SELECT 
        a.account_id,
        a.account_name AS CustomerName,
        -- We truncate the date to the first of the month to group revenue by month
        DATEFROMPARTS(YEAR(s.start_date), MONTH(s.start_date), 1) AS RevenueMonth,
        SUM(s.mrr_amount) AS CurrentMonthRev
    FROM accounts a
    JOIN subscriptions s ON a.account_id = s.account_id
    GROUP BY a.account_id, a.account_name, YEAR(s.start_date), MONTH(s.start_date)
),
CalculatedDrops AS (
    SELECT 
        *,
        -- Look at the revenue from the previous month for this specific account
        LAG(CurrentMonthRev) OVER (PARTITION BY account_id ORDER BY RevenueMonth) AS PrevMonthRev
    FROM MonthlySummary
)
SELECT 
    account_id,
    CustomerName,
    RevenueMonth,
    CurrentMonthRev,
    PrevMonthRev,
    (CurrentMonthRev - PrevMonthRev) AS RevenueChange,
    ((CurrentMonthRev - PrevMonthRev) / NULLIF(PrevMonthRev, 0)) * 100 AS PCT_Change
FROM CalculatedDrops
WHERE ((CurrentMonthRev - PrevMonthRev) / NULLIF(PrevMonthRev, 0)) <= -0.20;