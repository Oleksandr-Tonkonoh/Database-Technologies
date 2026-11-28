-- Active: 1790175058178@@127.0.0.1@5432@northwind_elt
\set ON_ERROR_STOP on
SET client_encoding = 'UTF-8';


CREATE SCHEMA IF NOT EXISTS bronze;


CREATE TABLE IF NOT EXISTS bronze.categories(
    categoryid TEXT,
    categoryname TEXT,
    description TEXT,
    _source_file TEXT DEFAULT 'categories.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);



CREATE TABLE IF NOT EXISTS bronze.customers(
    customerid TEXT,
    customername TEXT,
    contactname TEXT,
    address TEXT,
    city TEXT,
    postalcode TEXT,
    country TEXT,
    _source_file TEXT DEFAULT 'customers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.employees(
    employeeid TEXT,
    lastname TEXT,
    firstname TEXT,
    birthdate TEXT,
    photo TEXT,
    notes TEXT,
    _source_file TEXT DEFAULT 'employees.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.orderdetails(
    orderdetailid TEXT,
    orderid TEXT,
    productid TEXT,
    quantity TEXT,
    _source_file TEXT DEFAULT 'orderdetails.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.orders(
    orderid TEXT,
    customerid TEXT,
    employeeid TEXT,
    orderdate TEXT,
    shipperid TEXT,
    _source_file TEXT DEFAULT 'orders.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.products(
    productid TEXT,
    productname TEXT,
    supplierid TEXT,
    categoryid TEXT,
    unit TEXT,
    price TEXT,
    _source_file TEXT DEFAULT 'products.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.shippers(
    shipperid TEXT,
    shippername TEXT,
    phone TEXT,
    _source_file TEXT DEFAULT 'shippers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


CREATE TABLE IF NOT EXISTS bronze.suppliers(
    supplierid TEXT,
    suppliername TEXT,
    contactname TEXT,
    address TEXT,
    city TEXT,
    postalcode TEXT,
    country TEXT,
    phone TEXT,
    _source_file TEXT DEFAULT 'suppliers.csv',
    _loaded_at TIMESTAMPTZ DEFAULT now()
);


BEGIN;

TRUNCATE 
        bronze.categories,
        bronze.customers,
        bronze.employees,
        bronze.orderdetails,
        bronze.orders,
        bronze.products,
        bronze.shippers,
        bronze.suppliers;


\COPY bronze.categories (categoryid, categoryname, description) FROM 'E:/Python/DB/week-09/Northwind/categories.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');

\COPY bronze.customers (customerid, customername, contactname, address, city, postalcode, country) FROM 'E:/Python/DB/week-09/Northwind/customers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');

\COPY bronze.employees (employeeid, lastname, firstname, birthdate, photo, notes) FROM 'E:/Python/DB/week-09/Northwind/employees.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');

\COPY bronze.orderdetails (orderdetailid, orderid, productid, quantity) FROM 'E:/Python/DB/week-09/Northwind/orderdetails.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');

\COPY bronze.orders (orderid, customerid, employeeid, orderdate, shipperid) FROM 'E:/Python/DB/week-09/Northwind/orders.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');

\COPY bronze.products (productid, productname, supplierid, categoryid, unit, price) FROM 'E:/Python/DB/week-09/Northwind/products.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');

\COPY bronze.shippers (shipperid, shippername, phone) FROM 'E:/Python/DB/week-09/Northwind/shippers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');

\COPY bronze.suppliers (supplierid, suppliername, contactname, address, city, postalcode, country, phone) FROM 'E:/Python/DB/week-09/Northwind/suppliers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';');

COMMIT;


