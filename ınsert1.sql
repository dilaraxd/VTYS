USE CDC_Odevi;
GO

-- 1. Customers tablosuna veri ekle [cite: 9]
INSERT INTO dbo.Customers (customer_id, name, email) 
VALUES (1, 'Mustafa', 'mustafa@example.com');

-- 2. Orders tablosuna veri ekle (Bu iþlem trigger'ý tetikler) [cite: 10, 29]
INSERT INTO dbo.Orders (order_id, customer_id, product, amount, status) 
VALUES (101, 1, 'Laptop', 1500.00, 'Pending');

-- 3. Log tablosuna veri düþüp düþmediðini kontrol et [cite: 29]
SELECT * FROM dbo.Orders_log;