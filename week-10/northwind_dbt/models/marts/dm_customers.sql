SELECT 
    c.CustomerID,
    c.CustomerName,
    c.ContactName,
    cc.CityID,
    cco.CountryID,
    ca.AddressID
FROM {{ref('stg_customers')}} c
JOIN {{ref('sdm_customer_city')}} cc 
    ON c.City = cc.City
   AND c.PostalCode = cc.PostalCode
JOIN {{ref('sdm_customer_country')}} cco 
    ON c.Country = cco.Country
JOIN {{ref('sdm_customer_address')}} ca 
    ON c.Address = ca.Address