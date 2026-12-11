-- Rule: Aggregate A [Cumulative Measure] By A [Date Dimension] Using Window Functions (E.G., Running Total Sales By Month).

-- Calcilate The Total Sales Per Month 
--And The Running Total Of Sales Over Times 

Select 
    Order_Date ,
    Total_Sales ,
    Sum(Total_Sales)Over(PARTITION BY ORDER_DATE Order By Order_Date ASC)Running_Total
From 
(
        Select 
        Datetrunc(Month,Order_Date) As Order_Date ,
        Sum(Sales_Amount) As Total_Sales
        From Gold.Fact_Sales
        Where Order_Date Is Not Null 
        Group By Datetrunc(Month,Order_Date) 
)T


Select 
    Order_Date ,
    Total_Sales ,
    AVG_PRICE,
    Sum(Total_Sales)Over(PARTITION BY ORDER_DATE Order By Order_Date ASC)Running_Total ,
    AVG(AVG_PRICE)OVER(ORDER BY ORDER_DATE ASC)MOVING_AVG
From 
(
        Select 
        Datetrunc(YEAR,Order_Date) As Order_Date ,
        Sum(Sales_Amount) As Total_Sales ,
        AVG(PRICE) AS AVG_PRICE
        From Gold.Fact_Sales
        Where Order_Date Is Not Null 
        Group By Datetrunc(YEAR,Order_Date) 
)T



