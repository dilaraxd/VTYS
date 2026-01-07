USE CDC_Odevi; -- Önemli: Artýk iþlemler bu DB içinde yapýlacak
GO

-- 1. Customers Tablosu [cite: 9]
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name NVARCHAR(100),
    email NVARCHAR(100)
);

-- 2. Orders Tablosu [cite: 10]
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT FOREIGN KEY REFERENCES Customers(customer_id),
    product NVARCHAR(100),
    amount DECIMAL(10,2),
    status NVARCHAR(50)
);

-- 3. Log Tablosu [cite: 29]
CREATE TABLE Orders_log (
    log_id INT IDENTITY(1,1) PRIMARY KEY,
    operation NVARCHAR(10),
    order_id INT,
    customer_id INT,
    product NVARCHAR(100),
    amount DECIMAL(10,2),
    status NVARCHAR(50),
    changed_at DATETIME DEFAULT GETDATE(),
    is_processed BIT DEFAULT 0
);
GO

-- 4. Trigger Oluþturma [cite: 27, 28]
CREATE TRIGGER trg_Orders_CDC
ON Orders
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT * FROM inserted) AND NOT EXISTS (SELECT * FROM deleted)
        INSERT INTO Orders_log (operation, order_id, customer_id, product, amount, status)
        SELECT 'INSERT', order_id, customer_id, product, amount, status FROM inserted;

    IF EXISTS (SELECT * FROM inserted) AND EXISTS (SELECT * FROM deleted)
        INSERT INTO Orders_log (operation, order_id, customer_id, product, amount, status)
        SELECT 'UPDATE', order_id, customer_id, product, amount, status FROM inserted;

    IF EXISTS (SELECT * FROM deleted) AND NOT EXISTS (SELECT * FROM inserted)
        INSERT INTO Orders_log (operation, order_id, customer_id, product, amount, status)
        SELECT 'DELETE', order_id, customer_id, product, amount, status FROM deleted;
END;