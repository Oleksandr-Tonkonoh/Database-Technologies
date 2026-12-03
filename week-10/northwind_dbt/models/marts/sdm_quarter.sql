SELECT
    EXTRACT(QUARTER FROM o.OrderDate)::INT AS QuarterID,
    'Q' || EXTRACT(QUARTER FROM o.OrderDate)::INT AS QuarterName,
    EXTRACT(QUARTER FROM o.OrderDate)::INT AS Quarter
FROM (
    SELECT DISTINCT OrderDate::DATE AS OrderDate
    FROM {{ref('stg_orders')}}
) o
GROUP BY
    EXTRACT(QUARTER FROM o.OrderDate)