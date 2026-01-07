USE CDC_Odevi;
GO

-- Önce müþteriyi ekle [cite: 9]
INSERT INTO dbo.Customers (customer_id, name, email) 
VALUES (1, 'Mustafa', 'mustafa@example.com');

-- Sonra sipariþi ekle (Bu iþlem trigger'ý çalýþtýrýr) [cite: 10, 13]
INSERT INTO dbo.Orders (order_id, customer_id, product, amount, status) 
VALUES (101, 1, 'Laptop', 1500.00, 'Pending');

-- Log tablosunu kontrol et [cite: 29]
SELECT * FROM dbo.Orders_log;