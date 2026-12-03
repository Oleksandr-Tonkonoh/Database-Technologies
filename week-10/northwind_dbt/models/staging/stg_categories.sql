SELECT TRIM(categoryid)::INT AS CategoryID,	
           TRIM(categoryname)::VARCHAR(25) AS CategoryName,	
           TRIM(description)::VARCHAR(25) AS Description
FROM {{source('bronze', 'categories')}}