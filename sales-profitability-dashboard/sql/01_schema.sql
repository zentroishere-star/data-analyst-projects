-- Sales & Profitability Dashboard | SQL Server | Personal project, sample data only
CREATE DATABASE SalesProfit_Dashboard; GO
USE SalesProfit_Dashboard; GO
CREATE TABLE dbo.Sales (
 sale_id VARCHAR(20) PRIMARY KEY, sale_date DATE NOT NULL, region VARCHAR(20) NOT NULL,
 product VARCHAR(50) NOT NULL, channel VARCHAR(20) NOT NULL, quantity INT NOT NULL,
 unit_price DECIMAL(12,2) NOT NULL, discount_pct DECIMAL(5,2) NOT NULL DEFAULT 0,
 revenue DECIMAL(14,2) NOT NULL, cost DECIMAL(14,2) NOT NULL,
 profit DECIMAL(14,2) NOT NULL, profit_margin DECIMAL(6,4) NOT NULL);
GO
-- Import: SSMS > Tasks > Import Flat File > data/sales_sample.csv into dbo.Sales
