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
