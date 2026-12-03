SELECT
    ROW_NUMBER() OVER (ORDER BY s.Address) AS AddressID,
    s.Address
FROM (
    SELECT DISTINCT Address
    FROM {{ref('stg_suppliers')}}
) s