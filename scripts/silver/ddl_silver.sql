/*
======================================================================
DDL Script: Create silver Tables
======================================================================
Script purpose:
	This Script creates tables in the 'silver' schema, dropping existing tables
	if they already exist.
	Run this script to re-define the DDL structure of 'silver' tables
======================================================================
*/

--TABLE CREATION

IF OBJECT_ID ('silver.crm_cust_info','U') is not null
    Drop table silver.crm_cust_info;

Create Table silver.crm_cust_info(
cst_id int,
cst_key nvarchar(50),
cst_firstname nvarchar(50),
cst_lastname nvarchar(50),
cst_marital_status nvarchar(50),
cst_gndr nvarchar(50),
cst_create_date date,
dwh_create_date DATETIME2 DEFAULT GETDATE()
);

IF OBJECT_ID ('silver.crm_prd_info','U') is not null
    Drop table silver.crm_prd_info

-- Sometimes we need to adjust the metadata if the quality of the datatypes and so on is not good or we build new derive
-- informations in order to integrate the data so it is like the bronze layer but with few modification

Create Table silver.crm_prd_info(
prd_id int,
cat_id nvarchar(50),      -------modification
prd_key nvarchar(50),
prd_nm nvarchar(50),
prd_cost int,
prd_line nvarchar(50),
prd_start_dt date,         ----modification
prd_end_dt date,           ------modification
dwh_create_date DATETIME2 DEFAULT GETDATE()
);

IF OBJECT_ID ('silver.crm_sales_details','U') is not null
    Drop table silver.crm_sales_details;

Create Table silver.crm_sales_details(
sls_ord_num nvarchar(50),
sls_prd_key nvarchar(50),
sls_cust_id int,
sls_order_dt date,       ---modification
sls_ship_dt date,         ---modification
sls_due_dt date,           ---modification
sls_sales int,
sls_quantity int,
sls_price int,
dwh_create_date DATETIME2 DEFAULT GETDATE()
)

-- erp tables

IF OBJECT_ID ('silver.erp_cust_az12','U') is not null
    Drop table silver.erp_cust_az12;

Create Table silver.erp_cust_az12(
cid nvarchar(50),
bdate date,
gen nvarchar(50),
dwh_create_date DATETIME2 DEFAULT GETDATE()
)

IF OBJECT_ID ('silver.erp_loc_a101','U') is not null
    Drop table silver.erp_loc_a101;

Create Table silver.erp_loc_a101(
CID nvarchar(50),
CNTRY nvarchar(50),
dwh_create_date DATETIME2 DEFAULT GETDATE()
)

IF OBJECT_ID ('silver.erp_px_cat_g1v2','U') is not null
    Drop table silver.erp_px_cat_g1v2;

Create Table  silver.erp_px_cat_g1v2(
id nvarchar(50),
cat nvarchar(50),
subcat nvarchar(50),
maintenance nvarchar(50),
dwh_create_date DATETIME2 DEFAULT GETDATE()
);
