SELECT 
    p.ProductID,
    p.ProductName,
    p.Unit,
    p.CategoryID,
    p.SupplierID
FROM {{ref('stg_products')}} p