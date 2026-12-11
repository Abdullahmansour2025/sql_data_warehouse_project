-- Ranking Analysis Rule: Always order a [Dimension] BY a [Measure] to identify Top N / Bottom N performers (e.g., Top 5 Products BY Total Sales).

Use Data_Warehouse 
Go

-- Which 5 products generate the highest revenue?
select  top 5
    p.Product_Name  ,
    sum(sales_Amount) Total_revenue
from gold.fact_sales f
LEFT JOIN gold.dim_products p 
on p.Product_Key = f.Product_Key
group by p.Product_Name
ORDER BY Total_revenue  desc
--= 
SELECT *
from 
(
    select 
        p.Product_Name  ,
        sum(sales_Amount) Total_revenue ,
        ROW_NUMBER()over(order by sum(sales_Amount))as rank_products
    from gold.fact_sales f
    LEFT JOIN gold.dim_products p 
    on p.Product_Key = f.Product_Key 
    group by p.Product_Name   
)t
where rank_products <=5
ORDER BY rank_products desc


-- What are the 5 worst-performing products in terms of sales?
select  top 5
    p.Product_Name  ,
    sum(sales_Amount) Total_revenue
from gold.fact_sales f
LEFT JOIN gold.dim_products p 
on p.Product_Key = f.Product_Key
group by p.Product_Name
ORDER BY Total_revenue  asc


-- find the top 10 customers who generated the highest revenue  
select  top 10
    c.Customer_Key  ,
    c.first_name ,
    c.last_name ,
    sum(sales_Amount) Total_revenue
from gold.fact_sales f
LEFT JOIN gold.dim_customers c
on c.Customer_Key = f.Customer_Key
group by c.Customer_Key ,  c.first_name , c.last_name 
ORDER BY Total_revenue  desc

-- =
select  top 10
    c.Customer_Key  ,
    c.first_name ,
    c.last_name ,
    sum(sales_Amount) Total_revenue 
from gold.fact_sales f
LEFT JOIN gold.dim_customers c
on c.Customer_Key = f.Customer_Key
group by c.Customer_Key ,  c.first_name , c.last_name 
ORDER BY Total_revenue  desc

-- the 3 customers with the fewest orders placed 

select  top 3
    c.Customer_Key  ,
    c.first_name ,
    c.last_name ,
    count(distinct order_number) Total_orders 
from gold.fact_sales f
LEFT JOIN gold.dim_customers c
on c.Customer_Key = f.Customer_Key
group by c.Customer_Key ,  c.first_name , c.last_name
order by Total_orders asc