CREATE SCHEMA IF NOT EXISTS silver;


CREATE VIEW silver.stg_categories AS(
    SELECT TRIM(categoryid)::INT AS CategoryID,	
           TRIM(categoryname)::VARCHAR(25) AS CategoryName,	
           TRIM(description)::VARCHAR(25) AS Description
    FROM bronze.categories
);


CREATE VIEW silver.stg_customers AS(
    SELECT TRIM(customerid)::INT AS CustomerID,	
           TRIM(customername)::VARCHAR(50) AS CustomerName,	
           TRIM(contactname)::VARCHAR(50) AS ContactName,
           TRIM(address)::VARCHAR(50) AS Address,
           TRIM(city)::VARCHAR(20) AS City,
           TRIM(postalcode)::VARCHAR(10) AS PostalCode,
           TRIM(country)::VARCHAR(15) AS Country
    FROM bronze.customers
);


CREATE VIEW silver.stg_employees AS(
    SELECT TRIM(employeeid)::INT AS EmployeeID,	
           TRIM(lastname)::VARCHAR(15) AS LastName,	
           TRIM(firstname)::VARCHAR(15) AS FirstName,
           TRIM(birthdate)::TIMESTAMP AS BirthDate,
           TRIM(photo)::VARCHAR(25) AS Photo,
           TRIM(notes)::VARCHAR(1024) AS Notes
    FROM bronze.employees
);


CREATE VIEW silver.stg_orderdetails AS(
    SELECT TRIM(orderdetailid)::INT AS OrderDetailID,	
           TRIM(orderid)::INT AS OrderID,	
           TRIM(productid)::INT AS ProductID,
           TRIM(quantity)::INT AS Quantity
    FROM bronze.orderdetails
);


CREATE VIEW silver.stg_orders AS(
    SELECT TRIM(orderid)::INT AS OrderID,	
           TRIM(customerid)::INT AS CustomerID,	
           TRIM(employeeid)::INT AS EmployeeID,
           TRIM(orderdate)::TIMESTAMP AS OrderDate,
           TRIM(shipperid)::INT AS ShipperID
    FROM bronze.orders
);


CREATE VIEW silver.stg_products AS(
    SELECT TRIM(productid)::INT AS ProductID,	
           TRIM(productname)::VARCHAR(50) AS ProductName,	
           TRIM(supplierid)::INT AS SupplierID,
           TRIM(categoryid)::INT AS CategoryID,
           TRIM(unit)::VARCHAR(25) AS Unit,
           TRIM(price)::DECIMAL(10, 0) AS Price
    FROM bronze.products
);


CREATE VIEW silver.stg_shippers AS(
    SELECT TRIM(shipperid)::INT AS ShipperID,	
           TRIM(shippername)::VARCHAR(25) AS ShipperName,	
           TRIM(phone)::VARCHAR(15) AS Phone
    FROM bronze.shippers
);


CREATE VIEW silver.stg_suppliers AS(
    SELECT TRIM(supplierid)::INT AS SupplierID,	
           TRIM(suppliername)::VARCHAR(50) AS SupplierName,	
           TRIM(contactname)::VARCHAR(50) AS ContactName,
           TRIM(address)::VARCHAR(50) AS Address,
           TRIM(city)::VARCHAR(20) AS City,
           TRIM(postalcode)::VARCHAR(10) AS PostalCode,
           TRIM(country)::VARCHAR(15) AS Country,
           TRIM(phone)::VARCHAR(15) AS Phone
    FROM bronze.suppliers
);


