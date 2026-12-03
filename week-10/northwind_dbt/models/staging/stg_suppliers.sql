SELECT TRIM(supplierid)::INT AS SupplierID,	
           TRIM(suppliername)::VARCHAR(50) AS SupplierName,	
           TRIM(contactname)::VARCHAR(50) AS ContactName,
           TRIM(address)::VARCHAR(50) AS Address,
           TRIM(city)::VARCHAR(20) AS City,
           TRIM(postalcode)::VARCHAR(10) AS PostalCode,
           TRIM(country)::VARCHAR(15) AS Country,
           TRIM(phone)::VARCHAR(15) AS Phone
FROM {{source('bronze', 'suppliers')}}