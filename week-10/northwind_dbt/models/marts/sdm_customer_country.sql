SELECT
    ROW_NUMBER() OVER (ORDER BY c.Country) AS CountryID,
    c.Country
FROM (
    SELECT DISTINCT Country
    FROM {{ref('stg_customers')}}
) c