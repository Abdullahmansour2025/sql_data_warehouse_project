select
    ci.cst_id ,
    ci.cst_key ,
    ci.cst_firstname,
    ci.cst_lastname ,
    ci.cst_marital_status ,
    ci.cst_gndr  ,
    ci.cst_create_date ,
    ca.BDATE ,
    ca.GEN ,
    la.CNTRY
from silver.crm_cust_info ci 
LEFT JOIN Silver.erp_CUST_AZ12 ca
on ci.cst_key = ca.CID 
LEFT JOIN silver.erp_LOC_A101 la
on ci.cst_key = la.CID 



SELECT cst_id ,count(*) 
from(select
         
        ci.cst_id ,
        ci.cst_key ,
        ci.cst_firstname,
        ci.cst_lastname ,
        ci.cst_marital_status ,
        ci.cst_gndr  ,
        ci.cst_create_date ,
        ca.BDATE ,
        ca.GEN ,
        la.CNTRY
        from silver.crm_cust_info ci 
        LEFT JOIN Silver.erp_CUST_AZ12 ca
        on ci.cst_key = ca.CID 
        LEFT JOIN silver.erp_LOC_A101 la
        on ci.cst_key = la.CID 
)t
group by cst_id
having count(*) >1




select distinct
    ci.cst_gndr  ,
    ca.GEN 
from silver.crm_cust_info ci 
LEFT JOIN Silver.erp_CUST_AZ12 ca
on ci.cst_key = ca.CID 
LEFT JOIN silver.erp_LOC_A101 la
on ci.cst_key = la.CID 
order by 1,2



select distinct
    ci.cst_gndr  ,
    ca.GEN ,
    case
        when ci.cst_gndr != 'N/A' THEN CI.cst_gndr -- Crm Is The Master Of Gender Info  
        ELSE COALESCE(CA.GEN ,'N/A') 
    end Gender
from silver.crm_cust_info ci 
LEFT JOIN Silver.erp_CUST_AZ12 ca
on ci.cst_key = ca.CID 
LEFT JOIN silver.erp_LOC_A101 la
on ci.cst_key = la.CID 
order by 1,2


go

Create VIEW Gold.dim_customers as 
select
    ROW_NUMBER()OVER(ORDER BY cst_id) AS Customer_Key ,
    ci.cst_id  as Customer_id ,
    ci.cst_key as Customer_Number,
    ci.cst_firstname as First_name  ,
    ci.cst_lastname as Last_name ,
    la.CNTRY AS Country ,
    ci.cst_marital_status  Marital_status,
    case
    when ci.cst_gndr != 'N/A' THEN CI.cst_gndr -- Crm Is The Master Of Gender Info  
    ELSE COALESCE(CA.GEN ,'N/A') 
    end Gender ,
    ca.BDATE as Birthdate ,
    ci.cst_create_date as Create_date
from silver.crm_cust_info ci 
LEFT JOIN Silver.erp_CUST_AZ12 ca
on ci.cst_key = ca.CID 
LEFT JOIN silver.erp_LOC_A101 la
on ci.cst_key = la.CID 

go 

SELECT * from gold.dim_customers

 
SELECT distinct gender from gold.dim_customers



-- 


SELECT 
    pi.prd_id ,
    pi.cat_id ,
    pi.prd_key,
    pi.prd_nm ,
    pi.prd_cost,
    pi.prd_start_dt ,
    pi.prd_end_dt--,
    --pc.CAT ,
    --pc.SUBCAT,
    --pc.MAINTENANCE
from silver.crm_prd_info  pi 
where prd_end_dt is null -- Filter out all historical data 

--
select prd_key ,count(*) from 
(SELECT 
    pi.prd_id ,
    pi.cat_id ,
    pi.prd_key,
    pi.prd_nm ,
    pi.prd_cost,
    pi.prd_start_dt ,
    pc.CAT ,
    pc.SUBCAT,
    pc.MAINTENANCE
from silver.crm_prd_info  pi 
LEFT JOIN silver.erp_PX_CAT_G1V2 pc
on pi.cat_id = pc.ID
where prd_end_dt is null )t-- Filter out all historical data 
group by prd_key 
having count(*) > 1

go 


CREATE view gold.dim_products as 
SELECT 
    ROW_NUMBER() OVER (ORDER BY pn.prd_start_dt, pn.prd_key) AS Product_Key,
    pn.prd_id       AS Product_Id,
    pn.prd_key      AS Product_Number,
    pn.prd_nm       AS Product_Name,
    pn.cat_id       AS Category_Id,
    pc.CAT          AS Category, 
    pc.SUBCAT       AS Subcategory,
    pc.MAINTENANCE  AS Maintenance, 
    pn.prd_cost     AS Cost,
    pn.prd_line     AS Product_Line,
    pn.prd_start_dt AS Start_Date
FROM silver.crm_prd_info AS pn
LEFT JOIN silver.erp_PX_CAT_G1V2 AS pc
    ON pn.cat_id = pc.ID
WHERE pn.prd_end_dt IS NULL; --Filter out all historical data

go 


CREATE view gold.fact_sales as 
SELECT 
    sd.sls_ord_num as order_number,
    pr.Product_Key , 
    cu.Customer_Key,
    sd.sls_order_dt as order_date,
    sd.sls_ship_dt as shipping_order ,
    sd.sls_due_dt as due_Date,
    sd.sls_sales as sales_Amount,
    sd.sls_quantity as quantity,
    sd.sls_price as price
from silver.crm_sales_details sd 
LEFT join gold.dim_products pr 
on sd.sls_prd_key = pr.Product_number
left join gold.dim_customers cu
on sd.sls_cust_id = cu.Customer_id


Go
SELECT *
from gold.dim_customers


---foreign key integrity (dimensions)
SELECT *
from gold.fact_sales f
left  JOIN gold.dim_customers c 
on f.Customer_Key = c.Customer_Key 
left JOIN gold.dim_products p 
on f.Product_Key = p.Product_Key 
where p.product_Key is null 
