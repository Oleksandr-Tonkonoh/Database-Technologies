SELECT    
    c.CustomerID,
    c.CustomerName,
    COUNT(DISTINCT f.OrderID) AS total_orders,
    SUM(f.Quantity) AS total_items,
    ROUND(SUM(f.Quantity * f.Price), 2) AS total_spent
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dm_customers') }} c ON f.dm_customers_customer_id = c.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY total_spent DESC