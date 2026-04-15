-- Personal Finance Tracker: SQL Queries

-- 1. Income vs Expenses summary
SELECT Type, SUM(Amount) AS Total
FROM transactions
GROUP BY Type;

-- 2. Spending by category (expenses only)
SELECT Category, -SUM(Amount) AS Total_Spent
FROM transactions
WHERE Type = 'Expense'
GROUP BY Category
ORDER BY Total_Spent DESC;

-- 3. Monthly income, expenses and net savings
SELECT
    strftime('%Y-%m', Date) AS Month,
    SUM(CASE WHEN Type = 'Income' THEN Amount ELSE 0 END) AS Income,
    -SUM(CASE WHEN Type = 'Expense' THEN Amount ELSE 0 END) AS Expenses,
    SUM(Amount) AS Net_Savings
FROM transactions
GROUP BY Month
ORDER BY Month;

-- 4. High spend anomaly review (above R1000)
SELECT Date, Description, Amount, Category
FROM transactions
WHERE Type = 'Expense' AND ABS(Amount) > 1000
ORDER BY ABS(Amount) DESC;

-- 5. Full transaction log
SELECT Date, Description, Amount, Category, Type
FROM transactions
ORDER BY Date ASC;
