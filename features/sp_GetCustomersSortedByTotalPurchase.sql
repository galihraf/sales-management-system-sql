CREATE PROCEDURE sp_GetCustomersSortedByTotalPurchase
AS
BEGIN
    SELECT
        c.CustomerID,
        c.CustomerFirstName,
        c.CustomerLastName,
        SUM(o.TotalPrice) AS TotalPurchase
    FROM
        Customer c
    JOIN T_Order o ON c.CustomerID = o.CustomerID
    JOIN T_Transaction t ON o.OrderID = t.OrderID
    WHERE t.PaymentStatus = 'Paid'  -- Hanya yang statusnya sudah dibayar
    GROUP BY
        c.CustomerID, c.CustomerFirstName, c.CustomerLastName
    ORDER BY
        TotalPurchase DESC;
END;

EXEC sp_GetCustomersSortedByTotalPurchase
