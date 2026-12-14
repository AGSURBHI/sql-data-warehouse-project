/*
====================================================================
Quality Checks
====================================================================
Script Purposes:
This script performs various quality checks for data consistency accuracy,
and standardization across the 'silver' schema. It includes checks for:
- Null or duplicate primary keys.
- Unwanted spaces in string fields.
- Data standardization and consistency.
- Invalid date ranges and orders.
- Data consistency between related fields.

Usage Notes:
- Run these checks after data loading Silver Layer.
- Investigate and resolve any discrepancies found during the checks.
====================================================================
*/

--  [silver].[crm_cust_info]
-- Check for nulls or duplicates in primary key
-- Expectation: No results

select cst_id, count(*) as count from [silver].[crm_cust_info]
group by cst_id
having count(*)>1 or cst_id is null

--Check for unwanted spaces

select cst_firstname
from 
[silver].[crm_cust_info]
where cst_firstname != trim(cst_firstname)

select cst_lastname
from 
[silver].[crm_cust_info]
where cst_lastname != trim(cst_lastname)

select cst_gndr
from 
[silver].[crm_cust_info]
where cst_gndr != trim(cst_gndr)

-- Data Standardization & Consistency

SELECT DISTINCT cst_gndr
FROM [silver].[crm_cust_info]

-- ================================================================

--  [silver].[crm_prd_info]
-- end date can be null as it might be the posibility that we do not know the end date.

SELECT * from [DataWarehouse].[silver].[crm_prd_info];

-- Check for nulls or duplicates in primary key
-- Expectation: No results

select prd_id, count(*) from [silver].[crm_prd_info]
group by prd_id
having count(*)>1 or prd_id is null

--Check for unwanted spaces
-- Expectation: No results

select prd_line
from 
[silver].[crm_prd_info]
where  prd_line!= trim(prd_line)

select cst_lastname
from 
[silver].[crm_cust_info]
where cst_lastname != trim(cst_lastname)

select cst_gndr
from 
[silver].[crm_cust_info]
where cst_gndr != trim(cst_gndr)

-- Check for nulls or negative numbers
-- Expectation: No results

SELECT prd_cost
FROM silver.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL

-- Data Standardization & Consistency

SELECT DISTINCT prd_line
FROM silver.crm_prd_info 

-- Check for Invalid Date Orders

SELECT *
FROM silver.crm_prd_info 
WHERE prd_end_dt < prd_start_dt

-- ============================================

-- silver.crm_sales_details

SELECT TOP (100) [sls_ord_num]
      ,[sls_prd_key]
      ,[sls_cust_id]
      ,[sls_order_dt]
      ,[sls_ship_dt]
      ,[sls_due_dt]
      ,[sls_sales]
      ,[sls_quantity]
      ,[sls_price]
  FROM [DataWarehouse].[silver].[crm_sales_details]

-- Check for invalid dates, for 0s and negative dates. 
SELECT
NULLIF(sls_order_dt, 0) AS sls_order_dt
FROM silver.crm_sales_details
WHERE sls_order_dt<=0 
OR LEN(sls_order_dt) != 8
OR sls_order_dt > 20500101
OR sls_order_dt < 19000101

SELECT
NULLIF(sls_ship_dt, 0) AS sls_ship_dt
FROM silver.crm_sales_details
WHERE sls_ship_dt<=0 
OR LEN(sls_ship_dt) != 8
OR sls_ship_dt > 20500101
OR sls_ship_dt < 19000101

SELECT
NULLIF(sls_due_dt, 0) AS sls_due_dt
FROM silver.crm_sales_details
WHERE sls_due_dt<=0 
OR LEN(sls_due_dt) != 8
OR sls_due_dt > 20500101
OR sls_due_dt < 19000101

-- Order date should be less the ship date and due date.

SELECT * FROM silver.crm_sales_details
WHERE sls_order_dt>sls_ship_dt or sls_order_dt>sls_ship_dt

-- Check Data Consistency: Between Sales, Quantity, and Price
-- >> Sales = Quantity * Price
-- >> Values must not be NULL, zero, or negative.

-- Solution:1. Data Issues will be fixed direct in Source System.
-- 2. Data Issues has to be fixed in DataWarehouse.

-- Rules: If Sales is negative, zero, or null derive it using Quantity and Price.
      -- If Price is zero or null, calculate it using Sales and Quantity.
      -- If Price is negative, convert it to a positive value.

SELECT 
sls_sales,
sls_quantity,
sls_price 
FROM silver.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price
OR sls_sales IS NULL OR sls_quantity IS NULL OR sls_price IS NULL
OR sls_sales < 0 OR sls_quantity < 0 OR sls_price < 0 
ORDER BY sls_sales, sls_quantity, sls_price

SELECT * FROM silver.crm_sales_details;

-- ============================================

-- silver.erp_cust_az12

-- Identify out of range dates.
-- For solution report them to source or replace with nulls or extreme dates

SELECT DISTINCT bdate
FROM silver.erp_cust_az12
WHERE bdate < '1924-01-01' OR bdate > GETDATE()

-- Data Standardization & Consistency

SELECT distinct gen
FROM silver.erp_cust_az12

SELECT * FROM silver.erp_cust_az12

-- ============================================

-- silver.erp_loc_a101

-- Data Standardization & Consistency
SELECT DISTINCT cntry from silver.erp_loc_a101
ORDER BY cntry

-- ============================================

-- silver.erp_px_cat_g1v2

-- Check for unwanted spaces
SELECT * FROM silver.erp_px_cat_g1v2
WHERE cat != TRIM(cat) OR subcat != TRIM(subcat) OR maintenance != TRIM(maintenance)

-- Data Standardization & Consistency
SELECT DISTINCT
cat
from silver.erp_px_cat_g1v2

SELECT DISTINCT
subcat
from silver.erp_px_cat_g1v2

SELECT DISTINCT
maintenance
from silver.erp_px_cat_g1v2

select count(*) from silver.erp_px_cat_g1v2
