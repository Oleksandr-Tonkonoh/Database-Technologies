SELECT
    ROW_NUMBER() OVER (ORDER BY c.City, c.PostalCode) AS CityID,
    c.City,
    c.PostalCode
FROM (
    SELECT DISTINCT
        City,
        PostalCode
    FROM {{ref('stg_customers')}}
) c