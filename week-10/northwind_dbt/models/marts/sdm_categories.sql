SELECT
    c.CategoryID,
    c.CategoryName
FROM {{ref('stg_categories')}} c