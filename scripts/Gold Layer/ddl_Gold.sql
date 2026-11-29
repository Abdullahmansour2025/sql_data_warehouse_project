/*
===============================================================================
DDL Script: Create Gold Views
===============================================================================
Script Purpose:
    This script creates views for the Gold layer in the data warehouse. 
    The Gold layer represents the final dimension and fact tables (Star Schema).

    Each view performs transformations and combines data from the Silver layer 
    to produce a clean, enriched, and business-ready dataset.

Usage:
    - These views can be queried directly for analytics and reporting.
===============================================================================
*/

-- =============================================================================
-- Create Dimension: gold.dim_customers
-- =============================================================================
IF OBJECT_ID('gold.dim_customers', 'V') IS NOT NULL
    DROP VIEW gold.dim_customers;
GO

CREATE VIEW gold.dim_customers AS
SELECT
    ROW_NUMBER() OVER (ORDER BY ci.cst_id) AS Customer_Key, -- Surrogate key
    ci.cst_id                              AS Customer_id,
    ci.cst_key                             AS Customer_Number,
    ci.cst_firstname                       AS First_name,
    ci.cst_lastname                        AS Last_name,
    la.CNTRY                               AS Country,
    ci.cst_marital_status                  AS Marital_status,
    CASE 
        WHEN ci.cst_gndr != 'N/A' THEN ci.cst_gndr -- CRM is the primary source for gender
        ELSE COALESCE(ca.GEN, 'N/A')               -- Fallback to ERP data
    END                                    AS Gender,
    ca.BDATE                               AS Birthdate,
    ci.cst_create_date                     AS Create_date
FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_CUST_AZ12 AS ca
    ON ci.cst_key = ca.CID
LEFT JOIN silver.erp_LOC_A101 AS la
    ON ci.cst_key = la.CID;
GO

-- =============================================================================
-- Create Dimension: gold.dim_products
-- =============================================================================
IF OBJECT_ID('gold.dim_products', 'V') IS NOT NULL
    DROP VIEW gold.dim_products;
GO

CREATE VIEW gold.dim_products AS
SELECT
    ROW_NUMBER() OVER (ORDER BY pn.prd_start_dt, pn.prd_key) AS Product_Key, -- Surrogate key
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
WHERE pn.prd_end_dt IS NULL; -- Filter out all historical data
GO

-- =============================================================================
-- Create Fact Table: gold.fact_sales
-- =============================================================================
IF OBJECT_ID('gold.fact_sales', 'V') IS NOT NULL
    DROP VIEW gold.fact_sales;
GO

CREATE VIEW gold.fact_sales AS
SELECT
    sd.sls_ord_num  AS order_number,
    pr.Product_Key  AS Product_Key,  -- Foreign key from gold.dim_products
    cu.Customer_Key AS Customer_Key, -- Foreign key from gold.dim_customers
    sd.sls_order_dt AS order_date,
    sd.sls_ship_dt  AS shipping_date,
    sd.sls_due_dt   AS due_Date,
    sd.sls_sales    AS sales_Amount,
    sd.sls_quantity AS quantity,
    sd.sls_price    AS price
FROM silver.crm_sales_details AS sd
LEFT JOIN gold.dim_products AS pr
    ON sd.sls_prd_key = pr.Product_Number
LEFT JOIN gold.dim_customers AS cu
    ON sd.sls_cust_id = cu.Customer_id;
GO
