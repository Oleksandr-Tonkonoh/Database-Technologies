-- Active: 1790175058178@@127.0.0.1@5432@northwind_elt
\set ON_ERROR_STOP on
\encoding UTF8

CREATE SCHEMA IF NOT EXISTS gold;


CREATE TABLE gold.sdm_customer_city(
    CityID INT PRIMARY KEY,
    City VARCHAR(20),
    PostalCode VARCHAR(10)
);


CREATE TABLE gold.sdm_customer_country(
    CountryID INT PRIMARY KEY,
    Country VARCHAR(15)
);


CREATE TABLE gold.sdm_customer_address(
    AddressID INT PRIMARY KEY,
    Address VARCHAR(50)
);


CREATE TABLE gold.sdm_supplier_city(
    CityID INT PRIMARY KEY,
    City VARCHAR(20),
    PostalCode VARCHAR(10)
);


CREATE TABLE gold.sdm_supplier_country(
    CountryID INT PRIMARY KEY,
    Country VARCHAR(15)
);


CREATE TABLE gold.sdm_supplier_address(
    AddressID INT PRIMARY KEY,
    Address VARCHAR(50)
);


CREATE TABLE gold.sdm_suppliers(
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(50),
    ContactName VARCHAR(50),
    SupplierCityID INT, 
    SupplierCountryID INT, 
    SupplierAddressID INT,
    FOREIGN KEY (SupplierCountryID) REFERENCES gold.sdm_supplier_country(CountryID),
    FOREIGN KEY (SupplierCityID) REFERENCES gold.sdm_supplier_city(CityID),
    FOREIGN KEY (SupplierAddressID) REFERENCES gold.sdm_supplier_address(AddressID)
);


CREATE TABLE gold.sdm_categories(
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(25)
);


CREATE TABLE gold.sdm_day(
    DayID INT PRIMARY KEY,
    Day INT,
    Day_Of_Week VARCHAR(45)
);


CREATE TABLE gold.sdm_month(
    MonthID INT PRIMARY KEY,
    Month INT,
    MonthName VARCHAR(45)
);


CREATE TABLE gold.sdm_quarter(
    QuarterID INT PRIMARY KEY,
    QuarterName VARCHAR(45),
    Quarter INT
);


CREATE TABLE gold.sdm_hour(
    HourID INT PRIMARY KEY,
    hour INT,
    hour12 INT
);


CREATE TABLE gold.sdm_part_of_day(
    Part_of_dayID INT PRIMARY KEY,
    part_of_day VARCHAR(45)
);


CREATE TABLE gold.dm_customers(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    ContactName VARCHAR(50),
    CustomerCityID INT, 
    CustomerCountryID INT, 
    CustomerAddressID INT,
    FOREIGN KEY (CustomerCountryID) REFERENCES gold.sdm_customer_country(CountryID),
    FOREIGN KEY (CustomerCityID) REFERENCES gold.sdm_customer_city(CityID),
    FOREIGN KEY (CustomerAddressID) REFERENCES gold.sdm_customer_address(AddressID)
);


CREATE TABLE gold.dm_employees(
    EmployeeID INT PRIMARY KEY,
    LastName VARCHAR(15),
    FirstName VARCHAR(15),
    Notes VARCHAR(1024)
);


CREATE TABLE gold.dm_products(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Unit VARCHAR(25),
    CategoryID INT,
    SupplierID INT,
    FOREIGN KEY (CategoryID) REFERENCES gold.sdm_categories(CategoryID),
    FOREIGN KEY (SupplierID) REFERENCES gold.sdm_suppliers(SupplierID)
);


CREATE TABLE gold.dm_shippers(
    ShipperID INT PRIMARY KEY,
    ShipperName VARCHAR(25)
);


CREATE TABLE gold.dm_date(
    DateID INT PRIMARY KEY,
    Week INT,
    Year INT,
    DayID INT,
    MonthID INT,
    QuarterID INT,
    FOREIGN KEY (DayID) REFERENCES gold.sdm_day(DayID),
    FOREIGN KEY (MonthID) REFERENCES gold.sdm_month(MonthID),
    FOREIGN KEY (QuarterID) REFERENCES gold.sdm_quarter(QuarterID)
);


CREATE TABLE gold.dm_time(
    TimeID INT PRIMARY KEY,
    HourID INT,
    Part_of_dayID INT,
    FOREIGN KEY (HourID) REFERENCES gold.sdm_hour(HourID),
    FOREIGN KEY (Part_of_dayID) REFERENCES gold.sdm_part_of_day(Part_of_dayID)
);


CREATE TABLE gold.fact_orders(
    OrderID INT PRIMARY KEY,
    Quantity INT NOT NULL CHECK(Quantity >= 0),
    Price DECIMAL(10, 0) NOT NULL CHECK(Price >= 0),
    dm_employees_employee_id INT,
    dm_customers_customer_id INT,
    dm_shippers_shipper_id INT,
    dm_products_product_id INT,
    dm_date_date_id INT,
    dm_time_TimeID INT,
    FOREIGN KEY (dm_employees_employee_id) REFERENCES gold.dm_employees(EmployeeID),
    FOREIGN KEY (dm_customers_customer_id) REFERENCES gold.dm_customers(CustomerID),
    FOREIGN KEY (dm_shippers_shipper_id) REFERENCES  gold.dm_shippers(ShipperID),
    FOREIGN KEY (dm_products_product_id) REFERENCES gold.dm_products(ProductID),
    FOREIGN KEY (dm_date_date_id) REFERENCES gold.dm_date(DateID),
    FOREIGN KEY (dm_time_TimeID) REFERENCES gold.dm_time(TimeID)
);


CREATE INDEX ON gold.fact_orders(dm_employees_employee_id);

CREATE INDEX ON gold.fact_orders(dm_customers_customer_id);

CREATE INDEX ON gold.fact_orders(dm_shippers_shipper_id);

CREATE INDEX ON gold.fact_orders(dm_products_product_id);

CREATE INDEX ON gold.fact_orders(dm_date_date_id);

CREATE INDEX ON gold.fact_orders(dm_time_TimeID);


BEGIN;

TRUNCATE gold.fact_orders,
         gold.sdm_customer_city,
         gold.sdm_customer_country,
         gold.sdm_customer_address,
         gold.sdm_supplier_city,
         gold.sdm_supplier_country,
         gold.sdm_supplier_address,
         gold.sdm_suppliers,
         gold.sdm_categories,
         gold.sdm_day,
         gold.sdm_month,
         gold.sdm_quarter,
         gold.sdm_hour,
         gold.sdm_part_of_day,
         gold.dm_customers,
         gold.dm_employees,
         gold.dm_products,
         gold.dm_shippers,
         gold.dm_date,
         gold.dm_time;


INSERT INTO gold.sdm_customer_city(
    CityID,
    City,
    PostalCode
)
SELECT
    ROW_NUMBER() OVER (ORDER BY c.City, c.PostalCode) AS CityID,
    c.City,
    c.PostalCode
FROM (
    SELECT DISTINCT
        City,
        PostalCode
    FROM silver.stg_customers
) c;


INSERT INTO gold.sdm_customer_country(
    CountryID,
    Country
)
SELECT
    ROW_NUMBER() OVER (ORDER BY c.Country) AS CountryID,
    c.Country
FROM (
    SELECT DISTINCT Country
    FROM silver.stg_customers
) c;


INSERT INTO gold.sdm_customer_address(
    AddressID,
    Address
)
SELECT
    ROW_NUMBER() OVER (ORDER BY c.Address) AS AddressID,
    c.Address
FROM (
    SELECT DISTINCT Address
    FROM silver.stg_customers
) c;


INSERT INTO gold.sdm_supplier_city(
    CityID,
    City,
    PostalCode
)
SELECT
    ROW_NUMBER() OVER (ORDER BY s.City, s.PostalCode) AS CityID,
    s.City,
    s.PostalCode
FROM (
    SELECT DISTINCT
        City,
        PostalCode
    FROM silver.stg_suppliers
) s;


INSERT INTO gold.sdm_supplier_country(
    CountryID,
    Country
)
SELECT
    ROW_NUMBER() OVER (ORDER BY s.Country) AS CountryID,
    s.Country
FROM (
    SELECT DISTINCT Country
    FROM silver.stg_suppliers
) s;


INSERT INTO gold.sdm_supplier_address(
    AddressID,
    Address
)
SELECT
    ROW_NUMBER() OVER (ORDER BY s.Address) AS AddressID,
    s.Address
FROM (
    SELECT DISTINCT Address
    FROM silver.stg_suppliers
) s;


INSERT INTO gold.sdm_suppliers(
    SupplierID,
    SupplierName,
    ContactName,
    SupplierCityID, 
    SupplierCountryID, 
    SupplierAddressID
)
SELECT
    s.SupplierID,
    s.SupplierName,
    s.ContactName,
    sc.CityID,
    sco.CountryID,
    sa.AddressID
FROM silver.stg_suppliers s
JOIN gold.sdm_supplier_city sc
    ON s.City = sc.City
    AND s.PostalCode = sc.PostalCode
JOIN gold.sdm_supplier_country sco
    ON s.Country = sco.Country
JOIN gold.sdm_supplier_address sa
    ON s.Address = sa.Address;


INSERT INTO gold.sdm_categories(
    CategoryID,
    CategoryName
)
SELECT
    c.CategoryID,
    c.CategoryName
FROM silver.stg_categories c;


INSERT INTO gold.sdm_day(
    DayID,
    Day,
    Day_Of_Week
)
SELECT
    ROW_NUMBER() OVER(ORDER BY d.Day, d.Day_Of_Week) AS DayID,
    d.Day,
    d.Day_Of_Week
FROM (
    SELECT DISTINCT 
        EXTRACT(DAY FROM o.OrderDate)::INT AS Day,
        TRIM(TO_CHAR(o.OrderDate, 'Day')) AS Day_Of_Week
    FROM silver.stg_orders o
) d;


INSERT INTO gold.sdm_month(
    MonthID,
    Month,
    MonthName
)
SELECT
    EXTRACT(MONTH FROM o.OrderDate)::INT AS MonthID,
    EXTRACT(MONTH FROM o.OrderDate)::INT AS Month,
    TRIM(TO_CHAR(o.OrderDate, 'Month')) AS MonthName
FROM (
    SELECT DISTINCT
        OrderDate::DATE AS OrderDate
    FROM silver.stg_orders
) o
GROUP BY
    EXTRACT(MONTH FROM o.OrderDate),
    TRIM(TO_CHAR(o.OrderDate, 'Month'));


INSERT INTO gold.sdm_quarter(
    QuarterID,
    QuarterName,
    Quarter
)
SELECT
    EXTRACT(QUARTER FROM o.OrderDate)::INT AS QuarterID,
    'Q' || EXTRACT(QUARTER FROM o.OrderDate)::INT AS QuarterName,
    EXTRACT(QUARTER FROM o.OrderDate)::INT AS Quarter
FROM (
    SELECT DISTINCT OrderDate::DATE AS OrderDate
    FROM silver.stg_orders
) o
GROUP BY
    EXTRACT(QUARTER FROM o.OrderDate);


INSERT INTO gold.sdm_hour(
    HourID,
    hour,
    hour12
)
SELECT
    EXTRACT(HOUR FROM o.OrderDate)::INT AS HourID,
    EXTRACT(HOUR FROM o.OrderDate)::INT AS hour,
    CASE
        WHEN EXTRACT(HOUR FROM o.OrderDate)::INT = 0 THEN 12
        WHEN EXTRACT(HOUR FROM o.OrderDate)::INT > 12
            THEN EXTRACT(HOUR FROM o.OrderDate)::INT - 12
        ELSE EXTRACT(HOUR FROM o.OrderDate)::INT
    END AS hour12
FROM (
    SELECT DISTINCT OrderDate
    FROM silver.stg_orders
) o
GROUP BY EXTRACT(HOUR FROM o.OrderDate);


INSERT INTO gold.sdm_part_of_day(
    Part_of_dayID,
    part_of_day
)
SELECT
    CASE
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 5 AND 11 THEN 2
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 12 AND 17 THEN 3
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 18 AND 21 THEN 4
        ELSE 1
    END AS Part_of_dayID,

    CASE
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 5 AND 11 THEN 'morning'
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END AS part_of_day
FROM (
    SELECT DISTINCT OrderDate
    FROM silver.stg_orders
) o
GROUP BY
    CASE
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 5 AND 11 THEN 2
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 12 AND 17 THEN 3
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 18 AND 21 THEN 4
        ELSE 1
    END,
    CASE
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 5 AND 11 THEN 'morning'
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 12 AND 17 THEN 'afternoon'
        WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 18 AND 21 THEN 'evening'
        ELSE 'night'
    END;


INSERT INTO gold.dm_customers(
    CustomerID,
    CustomerName,
    ContactName,
    CustomerCityID, 
    CustomerCountryID, 
    CustomerAddressID
)
SELECT 
    c.CustomerID,
    c.CustomerName,
    c.ContactName,
    cc.CityID,
    cco.CountryID,
    ca.AddressID
FROM silver.stg_customers c
JOIN gold.sdm_customer_city cc 
    ON c.City = cc.City
   AND c.PostalCode = cc.PostalCode
JOIN gold.sdm_customer_country cco 
    ON c.Country = cco.Country
JOIN gold.sdm_customer_address ca 
    ON c.Address = ca.Address;


INSERT INTO gold.dm_employees(
    EmployeeID,
    LastName,
    FirstName,
    Notes
)
SELECT 
    e.EmployeeID,
    e.LastName,
    e.FirstName,
    e.Notes
FROM silver.stg_employees e;


INSERT INTO gold.dm_products(
    ProductID,
    ProductName,
    Unit,
    CategoryID,
    SupplierID
)
SELECT 
    p.ProductID,
    p.ProductName,
    p.Unit,
    p.CategoryID,
    p.SupplierID
FROM silver.stg_products p;


INSERT INTO gold.dm_shippers(
    ShipperID,
    ShipperName
)
SELECT 
    s.ShipperID,
    s.ShipperName
FROM silver.stg_shippers s;


INSERT INTO gold.dm_date(
    DateID,
    Week,
    Year,
    DayID,
    MonthID,
    QuarterID
)
SELECT DISTINCT
    TO_CHAR(o.OrderDate::DATE, 'YYYYMMDD')::INT AS DateID,
    EXTRACT(WEEK FROM o.OrderDate)::INT AS Week,
    EXTRACT(YEAR FROM o.OrderDate)::INT AS Year,
    d.DayID,
    m.MonthID,
    q.QuarterID
FROM silver.stg_orders o
JOIN gold.sdm_day d
    ON d.Day = EXTRACT(DAY FROM o.OrderDate)::INT
   AND d.Day_Of_Week = TRIM(TO_CHAR(o.OrderDate, 'Day'))
JOIN gold.sdm_month m
    ON m.MonthID = EXTRACT(MONTH FROM o.OrderDate)::INT
JOIN gold.sdm_quarter q
    ON q.QuarterID = EXTRACT(QUARTER FROM o.OrderDate)::INT;


INSERT INTO gold.dm_time(
    TimeID,
    HourID,
    Part_of_dayID
)
SELECT DISTINCT
    TO_CHAR(o.OrderDate, 'HH24MISS')::INT AS TimeID,
    h.HourID,
    p.Part_of_dayID
FROM silver.stg_orders o
JOIN gold.sdm_hour h
    ON h.HourID = EXTRACT(HOUR FROM o.OrderDate)::INT
JOIN gold.sdm_part_of_day p
    ON p.Part_of_dayID =
       CASE
           WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 5 AND 11 THEN 2
           WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 12 AND 17 THEN 3
           WHEN EXTRACT(HOUR FROM o.OrderDate) BETWEEN 18 AND 21 THEN 4
           ELSE 1
       END;


INSERT INTO gold.fact_orders(
    OrderID,
    Quantity,
    Price,
    dm_employees_employee_id,
    dm_customers_customer_id,
    dm_shippers_shipper_id,
    dm_products_product_id,
    dm_date_date_id,
    dm_time_TimeID
)
SELECT 
    o.OrderID,
    od.Quantity,
    pr.Price,
    e.EmployeeID AS dm_employees_employee_id,
    c.CustomerID AS dm_customers_customer_id,
    s.ShipperID AS dm_shippers_shipper_id,
    p.ProductID AS dm_products_product_id,
    d.DateID AS dm_date_date_id,
    t.TimeID AS dm_time_TimeID
FROM silver.stg_orders o
JOIN silver.stg_orderdetails od 
    ON o.OrderID = od.OrderID
JOIN silver.stg_products pr 
    ON od.ProductID = pr.ProductID
JOIN gold.dm_employees e 
    ON o.EmployeeID = e.EmployeeID
JOIN gold.dm_customers c 
    ON o.CustomerID = c.CustomerID
JOIN gold.dm_shippers s 
    ON o.ShipperID = s.ShipperID
JOIN gold.dm_products p 
    ON pr.ProductID = p.ProductID
JOIN gold.dm_date d 
    ON o.OrderDate::DATE = TO_DATE(d.DateID::TEXT, 'YYYYMMDD')
JOIN gold.dm_time t 
    ON TO_CHAR(o.OrderDate, 'HH24MISS')::INT = t.TimeID;

COMMIT;