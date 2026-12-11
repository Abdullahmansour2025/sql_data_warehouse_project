Use Data_Warehouse 
Go

/*

===============================================================================
Customer Report
===============================================================================
Purpose:
    - This Report Consolidates Key Customer Metrics And Behaviors

Highlights:
    1. Gathers Essential Fields Such As Names, Ages, And Transaction Details.
    2. Segments Customers Into Categories (Vip, Regular, New) And Age Groups.
    3. Aggregates Customer-Level Metrics:
       - Total Orders
       - Total Sales
       - Total Quantity Purchased
       - Total Products
       - Lifespan (In Months)
    4. Calculates Valuable Kpis:
       - Recency (Months Since Last Order)
       - Average Order Value
       - Average Monthly Spend
===============================================================================
*/
/*---------------------------------------------------------------------------
1) Base Query: Retrieves Core Columns From Tables
---------------------------------------------------------------------------*/
Drop view if EXISTS gold.report_customers 
Go 

CREATE  or alter view gold.report_customers as 
With Base_Query As 
(
    Select 
    F.Order_Number ,
    C.Customer_Key ,
    F.Product_Key ,
    F.Order_Date ,
    F.Sales_Amount ,
    F.Quantity ,
    C.Customer_Number ,
    Concat(C.First_Name ,' ',C.Last_Name ) As Customer_Name ,
    Datediff(Year,C.Birthdate,Getdate()) As Age 
From Gold.Fact_Sales F
Left Join Gold.Dim_Customers C
On C.Customer_Key = F.Customer_Key 
Where Order_Date Is Not Null  )   
,Customer_Aggregation As (
/*---------------------------------------------------------------------------
2) Customer Aggregations: Summarizes Key Metrics At The Customer Level
---------------------------------------------------------------------------*/    
Select 
    Customer_Key ,
    Customer_Number ,
    Customer_Name ,
    Age ,
    Count(Distinct Order_Number) As Total_Orders , 
    Sum(Sales_Amount) As Total_Sales ,
    Sum(Quantity) As Total_Quantity ,
    Count(Distinct Product_Key) Total_Products ,
    Max(Order_Date) As Last_Order_Date  ,
    Datediff(Month,Min(Order_Date),Max(Order_Date)) As Lifespan
From Base_Query 
Group By 
    Customer_Key ,
    Customer_Number ,
    Customer_Name ,
    Age 
) 
Select
    Customer_Key , 
    Customer_Number ,
    Customer_Name ,
    Age ,
    Case 
        When Age < 20 Then 'Under20 '
        When Age Between 20 And 29 Then '20-29'
        When Age Between 30 And 39 Then '30-39'
        When Age Between 40 And 49 Then '40-49'
        Else '50 And Above' 
    End As Age_Group ,
    Case
        When Lifespan >=12 And Total_Sales > 5000 Then 'Vip'
        When Lifespan >=12 And Total_Sales <=5000 Then 'Regular'
        Else 'New' 
    End Customer_Segment ,
    Last_Order_Date,
    Datediff(Month,Last_Order_Date,Getdate())As Recency ,
    Total_Orders , 
    Total_Sales ,
    Total_Quantity ,
    Total_Products ,
    Lifespan ,
    -- Compuate Avg Order Value (Avd)
    Case When Total_Orders = 0 Then 0
    Else Total_Sales / Total_Orders
    End  As Avg_Order_Value , 

    -- Compute Avg Monthly Spend -- 
    Case When Lifespan = 0 Then Total_Sales 
    Else Total_Sales / Lifespan 
    End  As Avg_Monthly_Spend 
From Customer_Aggregation       

go

select 
Customer_Segment ,
count(customer_number) as total_customers ,
sum(Total_Sales)as total_sales 
from gold.report_customers
group by Customer_Segment