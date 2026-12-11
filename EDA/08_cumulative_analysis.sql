-- Rule: Aggregate A [Measure] By A [Date Dimension] (E.G., Total Sales By Year/Month).

Select 
    YEAR(Order_Date) AS ORDER_YEAR ,
    Sum(Sales_Amount) AS Total_Sales , 
    COUNT(DISTINCT Customer_Key) AS TOTAL_CUSTOMERS ,
    SUM(quantity) AS TOTAL_QUANTITY
From Gold.Fact_Sales  
Where Order_Date Is Not Null
GROUP BY YEAR(Order_Date)
Order By YEAR(Order_Date) Asc

Select 
    YEAR(Order_Date) AS ORDER_YEAR ,
    MONTH(Order_Date) AS ORDER_MONTH ,
    Sum(Sales_Amount) AS  Total_Sales , 
    COUNT(DISTINCT Customer_Key) AS TOTAL_CUSTOMERS ,
    SUM(quantity) AS TOTAL_QUANTITY
From Gold.Fact_Sales  
Where Order_Date Is Not Null
GROUP BY  YEAR(Order_Date),MONTH(Order_Date)
Order By  YEAR(Order_Date),MONTH(Order_Date) Asc 



Select 
    DATETRUNC(MONTH,ORDER_DATE) AS Order_Date ,
    Sum(Sales_Amount) AS Total_Sales , 
    COUNT(DISTINCT Customer_Key) AS TOTAL_CUSTOMERS ,
    SUM(quantity) AS TOTAL_QUANTITY
From Gold.Fact_Sales  
Where Order_Date Is Not Null
GROUP BY  DATETRUNC(MONTH,ORDER_DATE)
Order By DATETRUNC(MONTH,ORDER_DATE) Asc  