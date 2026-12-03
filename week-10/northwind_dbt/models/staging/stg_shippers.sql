SELECT TRIM(shipperid)::INT AS ShipperID,	
           TRIM(shippername)::VARCHAR(25) AS ShipperName,	
           TRIM(phone)::VARCHAR(15) AS Phone
FROM {{source('bronze', 'shippers')}}