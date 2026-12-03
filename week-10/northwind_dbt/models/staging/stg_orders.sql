SELECT TRIM(orderid)::INT AS OrderID,	
           TRIM(customerid)::INT AS CustomerID,	
           TRIM(employeeid)::INT AS EmployeeID,
           TRIM(orderdate)::TIMESTAMP AS OrderDate,
           TRIM(shipperid)::INT AS ShipperID
FROM {{source('bronze', 'orders')}}