-- Sample rows (full 240-row sample is in data/orders_sample.csv)
USE OrderSLA_Dashboard; GO
INSERT INTO dbo.Orders VALUES
('ORD-1001','2026-01-05','South','Router',5,4999,24995,'2026-01-10','2026-01-09','Delivered','Yes',0),
('ORD-1002','2026-01-06','North','Laptop',2,9999,19998,'2026-01-11','2026-01-15','Delayed','No',4),
('ORD-1003','2026-01-07','West','Monitor',3,2499,7497,'2026-01-12','2026-01-12','Shipped','Yes',0);
GO
