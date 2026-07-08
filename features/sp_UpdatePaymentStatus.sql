CREATE PROCEDURE sp_UpdatePaymentStatus
    @TransactionID INT,
    @PaymentStatus VARCHAR(10)
AS
BEGIN
    UPDATE T_Transaction
    SET PaymentStatus = @PaymentStatus
    WHERE TransactionID = @TransactionID;
END;

EXEC sp_UpdatePaymentStatus @TransactionID = 13, @PaymentStatus = 'Paid';p

SELECT TransactionID, PaymentStatus 
FROM T_Transaction
WHERE TransactionID = 13;