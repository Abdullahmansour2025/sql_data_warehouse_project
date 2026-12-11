use data_Warehouse 
go

/* Segment products into cost ranges and 
count how many products fall into each segment */


SELECT 
count(Product_Key) total_products,
cost_range 
from 
(
    SELECT 
        Product_Key ,
        PRODUCT_name  ,
        cost  ,
        case
            when cost < 100 then 'Below 100' 
            when cost  between 100 and 500 then '100-500' 
            when cost between 500 and 1000 then '500-1000' 
        else 'Above 1000'
    end cost_range 
    from gold.dim_products    
)t 
group by cost_range 

Go 


with product_segments as 
(
    SELECT 
        Product_Key ,
        PRODUCT_name  ,
        cost  ,
        case
            when cost < 100 then 'Below 100' 
            when cost  between 100 and 500 then '100-500' 
            when cost between 500 and 1000 then '500-1000' 
            else 'Above 1000'
        end cost_range 
    from gold.dim_products    
)
SELECT 
    count(Product_Key) total_products,
    cost_range 
from product_segments 
group by cost_range 


/*Group customers into three segments based on their spending behavior:
    - VIP: Customers with at least 12 months of history and spending more than €5,000.
    - Regular: Customers with at least 12 months of history but spending €5,000 or less.
    - New: Customers with a lifespan less than 12 months.
And find the total number of customers by each group
*/


Select 
    Customer_Key ,
    Total_Spending ,
    Lifespan,
    Case
        When Lifespan >= 12 And Total_Spending > 5000 Then 'Vip'
        When Lifespan >= 12 And Total_Spending <=5000 Then 'Regular' 
        Else 'New'
    End Customer_Segment
From 
(
Select
    C.Customer_Key ,
    Sum(F.Sales_Amount)Total_Spending ,
    Min(Order_Date) As First_Order ,
    Max(Order_Date) As Last_Order  ,
    Datediff(Month,Min(Order_Date),Max(Order_Date)) As Lifespan
From Gold.Fact_Sales F
Left Join Gold.Dim_Customers C 
On C.Customer_Key = F.Customer_Key 
group by c.Customer_Key
)T

go


select 
customer_segment ,
count(customer_key)total_customers 
From
(
Select
    Customer_Key ,
    Case
        When Lifespan >= 12 And Total_Spending > 5000 Then 'Vip'
        When Lifespan >= 12 And Total_Spending <=5000 Then 'Regular' 
        Else 'New'
    End Customer_Segment
From 
(
Select
    C.Customer_Key ,
    Sum(F.Sales_Amount)Total_Spending ,
    Min(Order_Date) As First_Order ,
    Max(Order_Date) As Last_Order  ,
    Datediff(Month,Min(Order_Date),Max(Order_Date)) As Lifespan
From Gold.Fact_Sales F
Left Join Gold.Dim_Customers C 
On C.Customer_Key = F.Customer_Key 
group by c.Customer_Key
)t1)t2
group by customer_segment
order by total_customers desc
go





/*Group customers into three segments based on their spending behavior:
    - VIP: Customers with at least 12 months of history and spending more than €5,000.
    - Regular: Customers with at least 12 months of history but spending €5,000 or less.
    - New: Customers with a lifespan less than 12 months.
And find the total number of customers by each group
*/


with product_segments as 
(
select 
    c.customer_key , 
    sum(f.sales_amount) Total_Spending ,
    Min(Order_Date) As First_Order ,
    Max(Order_Date) As Last_Order  ,
    Datediff(Month,Min(Order_Date),Max(Order_Date)) As Lifespan 
from gold.fact_sales f
left join gold.Dim_Customers c
on c.customer_key = f.customer_key 
group by c.Customer_Key    
)
SELECT
 Customer_Segment ,
count(customer_key)total_customers 
from 
(
SELECT 
    customer_key ,
    Case
        When Lifespan >= 12 And Total_Spending > 5000 Then 'Vip'
        When Lifespan >= 12 And Total_Spending <=5000 Then 'Regular' 
        Else 'New'
    End Customer_Segment
from product_segments    
)t
group by Customer_Segment