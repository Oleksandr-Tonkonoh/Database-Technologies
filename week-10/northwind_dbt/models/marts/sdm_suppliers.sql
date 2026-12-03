SELECT
    s.SupplierID,
    s.SupplierName,
    s.ContactName,
    sc.CityID,
    sco.CountryID,
    sa.AddressID
FROM {{ref('stg_suppliers')}} s
JOIN {{ref('sdm_supplier_city')}} sc
    ON s.City = sc.City
    AND s.PostalCode = sc.PostalCode
JOIN {{ref('sdm_supplier_country')}} sco
    ON s.Country = sco.Country
JOIN {{ref('sdm_supplier_address')}} sa
    ON s.Address = sa.Address