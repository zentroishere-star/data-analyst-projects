USE OrderSLA_Dashboard; GO
-- KPI cards
SELECT COUNT(*) AS total_orders,
 SUM(CASE WHEN status='Delayed' THEN 1 ELSE 0 END) AS delayed_orders,
 CAST(100.0*SUM(CASE WHEN on_time='Yes' THEN 1 ELSE 0 END)/COUNT(*) AS DECIMAL(5,1)) AS sla_pct,
 SUM(order_value) AS total_order_value, AVG(CAST(delay_days AS FLOAT)) AS avg_delay_days
FROM dbo.Orders;
-- SLA by region
SELECT region, COUNT(*) orders, SUM(CASE WHEN status='Delayed' THEN 1 ELSE 0 END) delayed,
 CAST(100.0*SUM(CASE WHEN on_time='Yes' THEN 1 ELSE 0 END)/COUNT(*) AS DECIMAL(5,1)) sla_pct,
 SUM(order_value) order_value FROM dbo.Orders GROUP BY region ORDER BY sla_pct;
-- Monthly trend
SELECT FORMAT(order_date,'yyyy-MM') month, COUNT(*) orders,
 CAST(100.0*SUM(CASE WHEN on_time='Yes' THEN 1 ELSE 0 END)/COUNT(*) AS DECIMAL(5,1)) sla_pct
FROM dbo.Orders GROUP BY FORMAT(order_date,'yyyy-MM') ORDER BY month;
-- Action list: delayed orders needing attention first
SELECT order_id, region, product, order_value, promised_date, ship_date, delay_days
FROM dbo.Orders WHERE status='Delayed' ORDER BY delay_days DESC, order_value DESC;
