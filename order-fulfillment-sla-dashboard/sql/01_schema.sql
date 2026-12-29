-- Order Fulfillment & SLA Dashboard | SQL Server | Personal project, sample data only
CREATE DATABASE OrderSLA_Dashboard; GO
USE OrderSLA_Dashboard; GO
CREATE TABLE dbo.Orders (
 order_id VARCHAR(20) PRIMARY KEY, order_date DATE NOT NULL, region VARCHAR(20) NOT NULL,
 product VARCHAR(50) NOT NULL, quantity INT NOT NULL CHECK (quantity>0),
 unit_price DECIMAL(12,2) NOT NULL, order_value DECIMAL(14,2) NOT NULL,
 promised_date DATE NOT NULL, ship_date DATE NULL, status VARCHAR(20) NOT NULL,
 on_time VARCHAR(3) NOT NULL, delay_days INT NOT NULL DEFAULT 0);
GO
-- Import: SSMS > Tasks > Import Flat File > data/orders_sample.csv into dbo.Orders
