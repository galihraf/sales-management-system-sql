CREATE PROCEDURE sp_GetTransactionsByDateRange
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SELECT
	  c.CustomerID,
        t.TransactionID,
        t.OrderID,
	  c.CustomerFirstName,
        t.PaymentMethod,
        t.PaymentStatus,
        t.Discount,
        o.OrderDate,
        SUM(o.Quantity * p.PricePerUnit) AS TotalPrice
    FROM
        T_Transaction t
    JOIN T_Order o ON t.OrderID = o.OrderID
    JOIN Product p ON o.ProductID = p.ProductID
    JOIN Customer c ON c.CustomerID = o.CustomerID
    WHERE
        o.OrderDate BETWEEN @StartDate AND @EndDate
    GROUP BY
        c.CustomerID, t.TransactionID, t.OrderID, c.CustomerFirstName, t.PaymentMethod, t.PaymentStatus, t.Discount, o.OrderDate
	ORDER BY o.OrderDate;
END;


EXEC sp_GetTransactionsByDateRange @StartDate = '2023-01-01', @EndDate = '2023-09-30';
