SELECT
    EXTRACT(HOUR FROM o.OrderDate)::INT AS HourID,
    EXTRACT(HOUR FROM o.OrderDate)::INT AS hour,
    CASE
        WHEN EXTRACT(HOUR FROM o.OrderDate)::INT = 0 THEN 12
        WHEN EXTRACT(HOUR FROM o.OrderDate)::INT > 12
            THEN EXTRACT(HOUR FROM o.OrderDate)::INT - 12
        ELSE EXTRACT(HOUR FROM o.OrderDate)::INT
    END AS hour12
FROM (
    SELECT DISTINCT OrderDate
    FROM {{ref('stg_orders')}}
) o
GROUP BY EXTRACT(HOUR FROM o.OrderDate)