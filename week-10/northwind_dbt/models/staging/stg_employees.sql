SELECT TRIM(employeeid)::INT AS EmployeeID,	
           TRIM(lastname)::VARCHAR(15) AS LastName,	
           TRIM(firstname)::VARCHAR(15) AS FirstName,
           TRIM(birthdate)::TIMESTAMP AS BirthDate,
           TRIM(photo)::VARCHAR(25) AS Photo,
           TRIM(notes)::VARCHAR(1024) AS Notes
FROM {{source('bronze', 'employees')}}