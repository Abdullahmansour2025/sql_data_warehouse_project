Use Data_Warehouse 
Go

-- Find The Date Of The First And The Last Order  
-- How Many Years Of Sales Are Avaiable
Select 
Min(Order_Date) First_Order_Date ,
Max(Order_Date)Last_Order_Date ,
Datediff(Year,(Min(Order_Date)),(Max(Order_Date))) Order_Range_Years
From Gold.Fact_Sales 

 -- Find The Youngest And The Oldest Customer
Select 
Min(Birthdate) Oldest_Birthdate,
Min(Datediff(Year,Birthdate,Getdate()))Oldest_Age ,
Max(Birthdate) Youngest_Birthdate,
Max(Datediff(Year,Birthdate,Getdate())) Youngest_Age
 From Gold.Dim_Customers  