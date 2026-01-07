USE CDC_Odevi;
GO

-- Önce sipariþlerin baðlý olduðu müþterilerin var olduðundan emin olalým [cite: 9]
-- Eðer bu müþteriler zaten varsa hata vermemesi için kontrol ekledim
IF NOT EXISTS (SELECT * FROM Customers WHERE customer_id = 2)
    INSERT INTO Customers (customer_id, name, email) VALUES (2, 'Beyzanur Postlu', 'beyzapo@mail.com');
IF NOT EXISTS (SELECT * FROM Customers WHERE customer_id = 3)
    INSERT INTO Customers (customer_id, name, email) VALUES (3, 'Dilara Cömert', 'dilarac@mail.com');
IF NOT EXISTS (SELECT * FROM Customers WHERE customer_id = 4)
    INSERT INTO Customers (customer_id, name, email) VALUES (4, 'Yasin þýk', 'yasosýk@mail.com');

-- 15 Adet Örnek Sipariþ Verisi [cite: 10]
INSERT INTO dbo.Orders (order_id, customer_id, product, amount, status) VALUES 
(103, 1, 'Akýllý Saat', 4500.00, 'Pending'),
(104, 2, 'Kablosuz Kulaklýk', 2500.00, 'Shipped'),
(105, 3, 'Oyuncu Mouse', 1200.50, 'Delivered'),
(106, 1, 'Mekanik Klavye', 3200.00, 'Pending'),
(107, 4, 'Monitör 27 inç', 7500.00, 'Shipped'),
(108, 1, 'USB-C Hub', 850.00, 'Processing'),
(109, 2, 'Harici Hard Disk', 2100.00, 'Pending'),
(110, 3, 'Webcam 1080p', 1800.00, 'Shipped'),
(111, 4, 'Laptop Çantasý', 1100.00, 'Delivered'),
(112, 1, 'Bluetooth Hoparlör', 1950.00, 'Processing'),
(113, 2, 'Tablet Kýlýfý', 450.00, 'Pending'),
(114, 3, 'Powerbank 20k', 1350.00, 'Shipped'),
(115, 4, 'HDMI Kablo 2m', 250.00, 'Delivered'),
(116, 1, 'Mikrofon Standý', 950.00, 'Pending'),
(117, 2, 'Ekran Temizleyici', 150.00, 'Processing');
GO