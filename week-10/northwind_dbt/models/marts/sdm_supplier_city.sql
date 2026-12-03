SELECT
    ROW_NUMBER() OVER (ORDER BY s.City, s.PostalCode) AS CityID,
    s.City,
    s.PostalCode
FROM (
    SELECT DISTINCT
        City,
        PostalCode
    FROM {{ref('stg_suppliers')}}
) s