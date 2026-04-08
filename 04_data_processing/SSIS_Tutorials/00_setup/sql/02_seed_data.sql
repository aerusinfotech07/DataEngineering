USE DE_SsisLab;
GO

TRUNCATE TABLE dbo.Sales_Source;
TRUNCATE TABLE dbo.Sales_Source_TextQualifier;

INSERT INTO dbo.Sales_Source (SaleID, SaleDate, CustomerName, ProductName, Quantity, UnitPrice, Region, Notes) VALUES
(1001,'2025-01-05','Alpha Retail','Widget-A',4,19.99,'North','On-time'),
(1002,'2025-01-06','Beta Foods','Widget-B',2,9.50,'South','Backorder'),
(1003,'2025-01-07','Cedar Market','Gadget',5,15.75,'East','Priority'),
(1004,'2025-01-08','Delta Services','Service Plan',1,199.00,'West','New customer'),
(1005,'2025-01-09','Everest Outfitters','Camping Stove',3,89.95,'North','Seasonal'),
(1006,'2025-01-10','Futura Systems','Router Pro',6,129.00,'Central','Promo'),
(1007,'2025-01-11','Green Leaf','Organic Tea',12,6.25,'East','Standard'),
(1008,'2025-01-12','Harbor Supplies','Packing Tape',20,2.50,'West','Fragile');

INSERT INTO dbo.Sales_Source_TextQualifier (SaleID, SaleDate, CustomerName, ProductName, Quantity, UnitPrice, Region, Notes) VALUES
(1101,'2025-01-15','Acme, Inc.','Widget "Pro"',1,299.00,'North','Handle with care, fragile'),
(1102,'2025-01-16','Bright & Co.','Cable, 5m',10,4.99,'South','Promo, limited'),
(1103,'2025-01-17','Northwind "Partners"','Service Plan',2,149.00,'West','Quote "needed"');
GO