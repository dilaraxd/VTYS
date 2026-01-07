CREATE TRIGGER trg_Orders_CDC
ON Orders
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- INSERT Ýþlemi
    IF EXISTS (SELECT * FROM inserted) AND NOT EXISTS (SELECT * FROM deleted)
    BEGIN
        INSERT INTO Orders_log (operation, order_id, customer_id, product, amount, status)
        SELECT 'INSERT', order_id, customer_id, product, amount, status FROM inserted;
    END

    -- UPDATE Ýþlemi
    IF EXISTS (SELECT * FROM inserted) AND EXISTS (SELECT * FROM deleted)
    BEGIN
        INSERT INTO Orders_log (operation, order_id, customer_id, product, amount, status)
        SELECT 'UPDATE', order_id, customer_id, product, amount, status FROM inserted;
    END

    -- DELETE Ýþlemi
    IF EXISTS (SELECT * FROM deleted) AND NOT EXISTS (SELECT * FROM inserted)
    BEGIN
        INSERT INTO Orders_log (operation, order_id, customer_id, product, amount, status)
        SELECT 'DELETE', order_id, customer_id, product, amount, status FROM deleted;
    END
END;