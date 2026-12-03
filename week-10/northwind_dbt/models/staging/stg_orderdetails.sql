SELECT TRIM(orderdetailid)::INT AS OrderDetailID,	
           TRIM(orderid)::INT AS OrderID,	
           TRIM(productid)::INT AS ProductID,
           TRIM(quantity)::INT AS Quantity
FROM {{source('bronze', 'orderdetails')}}