/*
===============================================================================
Quality Checks: Gold Layer
===============================================================================
Script Purpose:
    This script performs quality checks to validate the integrity, consistency, 
    and accuracy of the Gold Layer. These checks ensure:
    - Uniqueness of surrogate keys in dimension tables.
    - Standardization of integrated attributes across CRM and ERP sources.
    - Referential integrity between fact and dimension tables (Star Schema).

Usage Notes:
    - Run these checks after building or updating the Gold layer views.
    - Expectation for uniqueness and referential integrity checks: No results.
===============================================================================
*/

-- =============================================================================
-- Checking 'gold.dim_customers'
-- =============================================================================
-- 1. Check for uniqueness of Customer Key in gold.dim_customers
-- Expectation: No results
SELECT 
    Customer_Key,
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY Customer_Key
HAVING COUNT(*) > 1;
GO

-- 2. Verify data integration & standardization of Gender attribute
-- Expectation: Distinct clean values ('Male', 'Female', 'N/A')
SELECT DISTINCT 
    Gender 
FROM gold.dim_customers;
GO

-- =============================================================================
-- Checking 'gold.dim_products'
-- =============================================================================
-- 1. Check for uniqueness of Product Key in gold.dim_products
-- Expectation: No results
SELECT 
    Product_Key,
    COUNT(*) AS duplicate_count
FROM gold.dim_products
GROUP BY Product_Key
HAVING COUNT(*) > 1;
GO

-- =============================================================================
-- Checking 'gold.fact_sales'
-- =============================================================================
-- 1. Check the data model connectivity between fact and dimensions (Foreign Key Integrity)
-- Expectation: No results (all fact records must match valid dimension surrogate keys)
SELECT * 
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_customers AS c
    ON c.Customer_Key = f.Customer_Key
LEFT JOIN gold.dim_products AS p
    ON p.Product_Key = f.Product_Key
WHERE p.Product_Key IS NULL 
   OR c.Customer_Key IS NULL;
GO
