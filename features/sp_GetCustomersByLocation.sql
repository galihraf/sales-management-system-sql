CREATE PROCEDURE sp_GetCustomersByLocation
    @Location VARCHAR(100)  -- Parameter untuk lokasi (misalnya kota atau provinsi)
AS
BEGIN
    SELECT
        c.CustomerID,
        c.CustomerFirstName,
        c.CustomerLastName,
        c.PhoneNumber,
        c.Email,
        c.Address,
        l.City,
        l.State
    FROM
        Customer c
    JOIN Location l ON c.ZipCode = l.ZipCode
    WHERE
        l.City LIKE '%' + @Location + '%'  -- Pencarian berdasarkan kota yang diberikan
        OR l.State LIKE '%' + @Location + '%';  -- Pencarian berdasarkan provinsi yang diberikan
END;


EXEC sp_GetCustomersByLocation @Location = 'Jakarta';
