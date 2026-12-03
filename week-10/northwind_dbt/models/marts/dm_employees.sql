SELECT 
    e.EmployeeID,
    e.LastName,
    e.FirstName,
    e.Notes
FROM {{ref('stg_employees')}} e