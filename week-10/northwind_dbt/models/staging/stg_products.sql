SELECT TRIM(productid)::INT AS ProductID,	
           TRIM(productname)::VARCHAR(50) AS ProductName,	
           TRIM(supplierid)::INT AS SupplierID,
           TRIM(categoryid)::INT AS CategoryID,
           TRIM(unit)::VARCHAR(25) AS Unit,
           TRIM(price)::DECIMAL(10, 0) AS Price
FROM {{source('bronze', 'products')}}