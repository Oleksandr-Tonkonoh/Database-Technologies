SELECT TRIM(customerid)::INT AS CustomerID,	
           TRIM(customername)::VARCHAR(50) AS CustomerName,	
           TRIM(contactname)::VARCHAR(50) AS ContactName,
           TRIM(address)::VARCHAR(50) AS Address,
           TRIM(city)::VARCHAR(20) AS City,
           TRIM(postalcode)::VARCHAR(10) AS PostalCode,
           TRIM(country)::VARCHAR(15) AS Country
FROM {{source('bronze', 'customers')}}