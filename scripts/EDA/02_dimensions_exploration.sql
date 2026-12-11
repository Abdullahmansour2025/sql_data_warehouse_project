Use Data_Warehouse 
Go 
-- Explore All Countries Our Customers Come From 
Select Distinct Country 
From Gold.Dim_Customers 

--Explore All Categories 'The Major Divisions'
SELECT DISTINCT  CATEGORY  ,Subcategory ,Product_Name
FROM GOLD.dim_products 
ORDER BY 1,2,3
