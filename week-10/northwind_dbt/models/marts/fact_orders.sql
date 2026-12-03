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
FROM {{ref('stg_orders')}} o
JOIN {{ref('stg_orderdetails')}} od 
    ON o.OrderID = od.OrderID
JOIN {{ref('stg_products')}} pr 
    ON od.ProductID = pr.ProductID
JOIN {{ref('dm_employees')}} e 
    ON o.EmployeeID = e.EmployeeID
JOIN {{ref('dm_customers')}} c 
    ON o.CustomerID = c.CustomerID
JOIN {{ref('dm_shippers')}} s 
    ON o.ShipperID = s.ShipperID
JOIN {{ref('dm_products')}} p 
    ON pr.ProductID = p.ProductID
JOIN {{ref('dm_date')}} d 
    ON o.OrderDate::DATE = TO_DATE(d.DateID::TEXT, 'YYYYMMDD')
JOIN {{ref('dm_time')}} t 
    ON TO_CHAR(o.OrderDate, 'HH24MISS')::INT = t.TimeID