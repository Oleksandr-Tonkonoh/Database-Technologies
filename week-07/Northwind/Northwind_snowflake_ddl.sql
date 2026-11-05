CREATE TABLE sdm_hour (
    HourID INT PRIMARY KEY,
    hour INT,
    hour12 INT
);

CREATE TABLE sdm_part_of_day (
    Part_of_dayID INT PRIMARY KEY,
    part_of_day VARCHAR(45)
);

CREATE TABLE dm_time (
    TimeID INT PRIMARY KEY,
    HourID INT,
    Part_od_dayID INT,
    FOREIGN KEY (HourID) REFERENCES sdm_hour(HourID),
    FOREIGN KEY (Part_od_dayID) REFERENCES sdm_part_of_day(Part_od_dayID)
);

CREATE TABLE dm_shippers (
    ShipperID INT PRIMARY KEY,
    ShipperName VARCHAR(25)
);

CREATE TABLE sdm_customer_city (
    CityID INT PRIMARY KEY,
    City VARCHAR(20),
    PostalCode VARCHAR(10)
);

CREATE TABLE sdm_customer_address (
    AddressID INT PRIMARY KEY,
    Address VARCHAR(50)
);

CREATE TABLE sdm_customer_country (
    CountryID INT PRIMARY KEY,
    Country VARCHAR(15)
);

CREATE TABLE dm_customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    ContactName VARCHAR(50),
    CustomerCityID INT,
    CustomerCountryID INT,
    CustomerAddressID INT,
    FOREIGN KEY (CustomerCityID) REFERENCES sdm_customer_city(CityID),
    FOREIGN KEY (CustomerCountryID) REFERENCES sdm_customer_country(CountryID),
    FOREIGN KEY (CustomerAddressID) REFERENCES sdm_customer_address(AddressID)
);

CREATE TABLE sdm_month (
    MonthID INT PRIMARY KEY,
    Month INT,
    MonthName VARCHAR(45)
);

CREATE TABLE sdm_quarter (
    QuarterID INT PRIMARY KEY,
    QuarterName VARCHAR(45),
    Quarter INT
);

CREATE TABLE sdm_day (
    DayID INT PRIMARY KEY,
    Day INT,
    Day_Of_Week VARCHAR(15)
);

CREATE TABLE dm_date (
    DateID INT PRIMARY KEY,
    Week INT,
    Year INT,
    DayID INT,
    MonthID INT,
    QuarterID INT,
    FOREIGN KEY (DayID) REFERENCES sdm_day(DayID),
    FOREIGN KEY (MonthID) REFERENCES sdm_month(MonthID),
    FOREIGN KEY (QuarterID) REFERENCES sdm_quarter(QuarterID)
);

CREATE TABLE dm_employees (
    EmployeeID INT PRIMARY KEY,
    LastName VARCHAR(15),
    FirstName VARCHAR(15),
    Notes VARCHAR(1024)
);

CREATE TABLE sdm_categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(25)
);

CREATE TABLE sdm_supplier_address (
    AddressID INT PRIMARY KEY,
    Address VARCHAR(50)
);

CREATE TABLE sdm_supplier_city (
    CityID INT PRIMARY KEY,
    City VARCHAR(20),
    PostalCode VARCHAR(10)
);

CREATE TABLE sdm_supplier_country (
    CountryID INT PRIMARY KEY,
    Country VARCHAR(15)
);

CREATE TABLE sdm_suppliers (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(50),
    ContactName VARCHAR(50),
    SupplierCityID INT,
    SupplierCountryID INT,
    SupplierAddressID INT,
    FOREIGN KEY (SupplierCityID) REFERENCES sdm_supplier_city(CityID),
    FOREIGN KEY (SupplierCountryID) REFERENCES sdm_supplier_country(CountryID),
    FOREIGN KEY (SupplierAddressID) REFERENCES sdm_supplier_address(AddressID)
);

CREATE TABLE dm_products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Unit VARCHAR(25),
    CategoryID INT,
    SupplierID INT,
    FOREIGN KEY (CategoryID) REFERENCES sdm_categories(CategoryID),
    FOREIGN KEY (SupplierID) REFERENCES sdm_suppliers(SupplierID)
);

CREATE TABLE fact_orders (
    OrderID INT PRIMARY KEY,
    Quantity INT,
    Price DECIMAL(10, 0),
    dm_employees_employee_id INT,
    dm_customers_customer_id INT,
    dm_shippers_shipper_id INT,
    dm_products_product_id INT,
    dm_date_date_id INT,
    dm_time_TimeID INT,
    FOREIGN KEY (dm_employees_employee_id) REFERENCES dm_employees(EmployeeID),
    FOREIGN KEY (dm_customers_customer_id) REFERENCES dm_customers(CustomerID),
    FOREIGN KEY (dm_shippers_shipper_id) REFERENCES dm_shippers(ShipperID),
    FOREIGN KEY (dm_products_product_id) REFERENCES dm_products(ProductID),
    FOREIGN KEY (dm_date_date_id) REFERENCES dm_date(DateID),
    FOREIGN KEY (dm_time_TimeID) REFERENCES dm_time(TimeID)
);