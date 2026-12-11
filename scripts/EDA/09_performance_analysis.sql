-- Rule: Compare [Current Measure] To [Target/Previous Measure] Using Lag() Or Avg() Over() (E.G., Current Sales Vs. Previous Year Sales).

/* Analyze The Yearly Performance Of Products By Comparing Their Sales 
To Both The Average Sales Performance Of The Product And The Previous Year's Sales */
 

Select 
    Order_Year ,
    Product_Name ,
    Current_Sales ,
    Avg(Current_Sales)Over(Partition By Product_Name)Avg_Sales ,
    Current_Sales - Avg(Current_Sales)Over(Partition By Product_Name)Diff_Avg ,
    Case
        When  Current_Sales - Avg(Current_Sales)Over(Partition By Product_Name) > 0 Then 'Above Avg'
        When  Current_Sales - Avg(Current_Sales)Over(Partition By Product_Name) < 0 Then 'Below Avg' 
        Else 'Avg'
    End Avg_Change ,
    Lag(Current_Sales) Over(Partition By Product_Name Order By Order_Year)Py_Sales ,
    Current_Sales - Lag(Current_Sales) Over(Partition By Product_Name Order By Order_Year) Diff_Py,
    Case
        When Current_Sales - Lag(Current_Sales) Over(Partition By Product_Name Order By Order_Year) > 0 Then 'Increase'
        When  Current_Sales - Lag(Current_Sales) Over(Partition By Product_Name Order By Order_Year) < 0 Then 'Decrease' 
        Else 'No Change'
    End Py_Change  
From 
(
    Select
        Year(Order_Date) As Order_Year , 
        P.Product_Name , 
        Sum(F.Sales_Amount) As Current_Sales
    From Gold.Fact_Sales F
    Left Join Gold.Dim_Products P
    On P.Product_Key = F.Product_Key 
    Where F.Order_Date Is Not Null 
    Group By   P.Product_Name,Year(Order_Date) 
)T
 Order By Product_Name , Order_Year




/* Analyze The Yearly Performance Of Products By Comparing Their Sales 
To Both The Average Sales Performance Of The Product And The Previous Year's Sales */

with yearly_product_sales as 
(
    Select
        Year(Order_Date) As Order_Year , 
        P.Product_Name , 
        Sum(F.Sales_Amount) As Current_Sales
    From Gold.Fact_Sales F
    Left Join Gold.Dim_Products P
    On P.Product_Key = F.Product_Key 
    Where F.Order_Date Is Not Null 
    Group By   P.Product_Name,Year(Order_Date)  
) 
Select 
    Order_Year ,
    Product_Name ,
    Current_Sales ,
    -- 1. Average Performance Analysis (المقارنة بالمتوسط التاريخي للمنتج)
    Avg(Current_Sales)Over(Partition By Product_Name)Avg_Sales ,
    Current_Sales - Avg(Current_Sales)Over(Partition By Product_Name)Diff_Avg ,
    Case
        When  Current_Sales - Avg(Current_Sales)Over(Partition By Product_Name) > 0 Then 'Above Avg'
        When  Current_Sales - Avg(Current_Sales)Over(Partition By Product_Name) < 0 Then 'Below Avg' 
        Else 'Avg'
    End Avg_Change ,
    -- 2. Year-over-Year (YoY) Analysis (المقارنة بمبيعات السنة السابقة)
    Lag(Current_Sales) Over(Partition By Product_Name Order By Order_Year)Py_Sales ,
    Current_Sales - Lag(Current_Sales) Over(Partition By Product_Name Order By Order_Year) Diff_Py,
    Case
        When Current_Sales - Lag(Current_Sales) Over(Partition By Product_Name Order By Order_Year) > 0 Then 'Increase'
        When  Current_Sales - Lag(Current_Sales) Over(Partition By Product_Name Order By Order_Year) < 0 Then 'Decrease' 
        Else 'No Change'
    End Py_Change  
from yearly_product_sales
Order By Product_Name , Order_Year











/*"Analyze the yearly sales performance of countries by comparing each country's annual sales to both its historical average sales and the previous year's sales."*/


Select 
    order_year ,
    Country ,
    Current_Sales ,
    Avg(Current_Sales)Over(Partition By Country)Avg_Sales ,
    Current_Sales - Avg(Current_Sales)Over(Partition By Country)as diff_Avg ,
        Case
            When  Current_Sales - Avg(Current_Sales)Over(Partition By country) > 0 Then 'Above Avg'
            When  Current_Sales - Avg(Current_Sales)Over(Partition By country) < 0 Then 'Below Avg' 
        Else 'Avg'
    End Avg_Change ,
    lag(Current_Sales)over(partition by country order by order_year asc )Py_Sales ,
    Current_Sales -lag(Current_Sales)over(partition by country order by order_year asc )Diff_Py ,
        Case
            When Current_Sales - Lag(Current_Sales) Over(Partition By country Order By order_year) > 0 Then 'Increase'
            When  Current_Sales - Lag(Current_Sales) Over(Partition By country Order By order_year) < 0 Then 'Decrease' 
        Else 'No Change'
    End Py_Change  
From (
    Select 
        Datetrunc(Year,Order_Date)As order_year  ,
        C.Country ,
        Sum(Sales_Amount)As Current_Sales 
    From Gold.Fact_Sales F
    Left Join Gold.Dim_Customers C
    On C.Customer_Key = F.Customer_Key 
    Where Datetrunc(Year,Order_Date) Is Not Null
    Group By Country,Datetrunc(Year,Order_Date) 
)T
Order By country ,order_year Asc


with yearly_country_sales as 
(
     Select 
        Datetrunc(Year,Order_Date)As order_year  ,
        C.Country ,
        Sum(Sales_Amount)As Current_Sales 
    From Gold.Fact_Sales F
    Left Join Gold.Dim_Customers C
    On C.Customer_Key = F.Customer_Key 
    Where Datetrunc(Year,Order_Date) Is Not Null
    Group By Country,Datetrunc(Year,Order_Date) 
)
Select 
    order_year ,
    Country ,
    Current_Sales ,
    Avg(Current_Sales)Over(Partition By Country)Avg_Sales ,
    Current_Sales - Avg(Current_Sales)Over(Partition By Country)as diff_Avg ,
        Case
            When  Current_Sales - Avg(Current_Sales)Over(Partition By country) > 0 Then 'Above Avg'
            When  Current_Sales - Avg(Current_Sales)Over(Partition By country) < 0 Then 'Below Avg' 
        Else 'Avg'
    End Avg_Change ,
    lag(Current_Sales)over(partition by country order by order_year asc )Py_Sales ,
    Current_Sales -lag(Current_Sales)over(partition by country order by order_year asc )Diff_Py ,
        Case
            When Current_Sales - Lag(Current_Sales) Over(Partition By country Order By order_year) > 0 Then 'Increase'
            When  Current_Sales - Lag(Current_Sales) Over(Partition By country Order By order_year) < 0 Then 'Decrease' 
        Else 'No Change'
    End Py_Change   
 from yearly_country_sales   
   