SELECT
    ROW_NUMBER() OVER (ORDER BY s.Country) AS CountryID,
    s.Country
FROM (
    SELECT DISTINCT Country
    FROM {{ref('stg_suppliers')}}
) s