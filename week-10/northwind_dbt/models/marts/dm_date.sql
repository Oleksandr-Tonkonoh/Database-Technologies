SELECT DISTINCT
    TO_CHAR(o.OrderDate::DATE, 'YYYYMMDD')::INT AS DateID,
    EXTRACT(WEEK FROM o.OrderDate)::INT AS Week,
    EXTRACT(YEAR FROM o.OrderDate)::INT AS Year,
    d.DayID,
    m.MonthID,
    q.QuarterID
FROM {{ref('stg_orders')}} o
JOIN {{ref('sdm_day')}} d
    ON d.Day = EXTRACT(DAY FROM o.OrderDate)::INT
   AND d.Day_Of_Week = TRIM(TO_CHAR(o.OrderDate, 'Day'))
JOIN {{ref('sdm_month')}} m
    ON m.MonthID = EXTRACT(MONTH FROM o.OrderDate)::INT
JOIN {{ref('sdm_quarter')}} q
    ON q.QuarterID = EXTRACT(QUARTER FROM o.OrderDate)::INT