SELECT 
    s.ShipperID,
    s.ShipperName
FROM {{ref('stg_shippers')}} s