use data_Warehouse 
go

/* Which categories contribute the most to overall sales? */

with category_sales as 
(
    SELECT 
        p.category ,
        sum(sales_Amount)total_Sales  
    from gold.fact_Sales f 
    LEFT JOIN gold.dim_products p 
    on p.Product_Key = f.Product_Key 
    group by p.Category
) 
SELECT 
    category ,
    total_Sales ,
    sum(total_Sales)over() as overall_sales ,
    concat(round((cast(total_Sales as float) / sum(total_Sales)over())*100 ,2),'%') percentage_of_total
from category_sales
order by percentage_of_total desc