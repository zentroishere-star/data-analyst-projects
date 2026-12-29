USE SalesProfit_Dashboard; GO
-- KPI cards
SELECT SUM(revenue) total_revenue, SUM(profit) total_profit,
 CAST(100.0*SUM(profit)/SUM(revenue) AS DECIMAL(5,1)) profit_margin_pct,
 COUNT(*) orders, AVG(revenue) avg_order_value FROM dbo.Sales;
-- Product performance
SELECT product, COUNT(*) orders, SUM(revenue) revenue, SUM(profit) profit,
 CAST(100.0*SUM(profit)/SUM(revenue) AS DECIMAL(5,1)) margin_pct
FROM dbo.Sales GROUP BY product ORDER BY profit DESC;
-- Region performance (find low-margin areas)
SELECT region, SUM(revenue) revenue, SUM(profit) profit,
 CAST(100.0*SUM(profit)/SUM(revenue) AS DECIMAL(5,1)) margin_pct
FROM dbo.Sales GROUP BY region ORDER BY margin_pct;
-- Monthly trend
SELECT FORMAT(sale_date,'yyyy-MM') month, SUM(revenue) revenue, SUM(profit) profit
FROM dbo.Sales GROUP BY FORMAT(sale_date,'yyyy-MM') ORDER BY month;
