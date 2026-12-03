SELECT
    p.ProductID,
    p.ProductName,
    SUM(f.quantity) AS total_quantity,
    ROUND(SUM(f.Quantity * f.Price), 2) AS total_sales
FROM {{ ref('fact_orders') }} f
JOIN {{ ref('dm_products') }} p ON f.dm_products_product_id = p.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY total_sales DESC