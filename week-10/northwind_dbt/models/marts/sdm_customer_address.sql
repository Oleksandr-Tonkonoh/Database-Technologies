SELECT
    ROW_NUMBER() OVER (ORDER BY c.Address) AS AddressID,
    c.Address
FROM (
    SELECT DISTINCT Address
    FROM {{ref('stg_customers')}}
) c