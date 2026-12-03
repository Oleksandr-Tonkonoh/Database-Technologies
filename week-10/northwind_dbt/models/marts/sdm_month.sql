SELECT
    EXTRACT(MONTH FROM o.OrderDate)::INT AS MonthID,
    EXTRACT(MONTH FROM o.OrderDate)::INT AS Month,
    TRIM(TO_CHAR(o.OrderDate, 'Month')) AS MonthName
FROM (
    SELECT DISTINCT
        OrderDate::DATE AS OrderDate
    FROM {{ref('stg_orders')}}
) o
GROUP BY
    EXTRACT(MONTH FROM o.OrderDate),
    TRIM(TO_CHAR(o.OrderDate, 'Month'))