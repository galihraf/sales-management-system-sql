CREATE PROCEDURE sp_GetShippingDetailsByDate
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SELECT 
        S.ShipmentID, 
        S.ShipmentAddress, 
        S.ShipmentDate, 
        W.WarehouseLocation
    FROM Shipping S
    JOIN Warehouse W ON S.WarehouseID = W.WarehouseID
    WHERE S.ShipmentDate BETWEEN @StartDate AND @EndDate;
END;

EXEC sp_GetShippingDetailsByDate @StartDate = '2023-01-01', @EndDate = '2023-09-30';