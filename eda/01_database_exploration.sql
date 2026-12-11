Use Data_Warehouse 
Go 

-- Explore All Objects In The Database 
Select *
From Information_Schema.Tables
Order By Table_Type Asc

--Explore All Coulmns In The Database 
SELECT *
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME ='dim_customers'