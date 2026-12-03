SELECT
    e.EmployeeID,
    e.FirstName,
    e.LastName,
    COUNT(DISTINCT f.OrderID) AS total_orders,
    SUM(f.Quantity) AS total_items,
    ROUND(SUM(f.Quantity * f.Price), 2) AS total_sales
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dm_employees') }} e ON f.dm_employees_employee_id = e.EmployeeID
GROUP BY e.EmployeeID, e.FirstName, e.LastName
ORDER BY total_sales DESC