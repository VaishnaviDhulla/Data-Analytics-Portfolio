-- Data Warehousing Project
-- Create Datebase
CREATE DATABASE DataWarehouse;

USE DataWarehouse;

-- Creating Database for each Bronze layer,Silver layer and Gold layer

CREATE SCHEMA bronze;
CREATE SCHEMA silver;
CREATE SCHEMA gold;

/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'bronze' schema, dropping existing tables
    if they already exist.
      Run this script to re-define the DDL structure of 'bronze' Tables
===============================================================================
*/
 DROP TABLE bronze.crm_cust_info;
-- Create Bronze table
CREATE TABLE bronze.crm_cust_info
(
  cst_id INT,
  cst_key VARCHAR(50),
  cst_firstname VARCHAR(50),
  cst_lastname VARCHAR(50),
  cst_marital_status VARCHAR(50),
  cst_gndr VARCHAR(50),
  cst_creation_date VARCHAR(50)
);


CREATE TABLE bronze.crm_prd_info
(
  prd_id INT,
  prd_key VARCHAR(50),
  prd_nm VARCHAR(50),
  prd_cost int,
  prd_line VARCHAR(50),
  prd_start_dt DATETIME,
  prd_end_dt DATETIME
);

  
CREATE TABLE bronze.crm_sales_details
(
  sls_ord_num VARCHAR(50),
  sls_prd_key VARCHAR(50),
  sls_cust_id INT,
  sls_ord_dt INT,
  sls_ship_dt INT,
  sls_due_dt INT,
  sls_sales INT,
  sls_quantity INT,
  sls_price INT
);

CREATE TABLE bronze.erp_loc_a101
(
  cid VARCHAR(50),
  Cntry VARCHAR(50)
);

CREATE TABLE bronze.erp_cust_az12
(
 cid VARCHAR(50),
 bdate DATE,
 gen VARCHAR(50)
);

CREATE TABLE bronze.erp_px_cat_g1v2
(
 id VARCHAR(50),
 cat VARCHAR(50),
 subcat VARCHAR(50),
 maintenance VARCHAR(50)
);


-- Raw data bulk Inserting into bronze tables cust_info.csv data

LOAD DATA LOCAl INFILE 'C:/Users/dshra/Desktop/SQL datbase 1/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
INTO TABLE bronze.crm_cust_info
FIELDS terminated by ','
LINES terminated by '\r\n'
IGNORE 1 Rows;

SET GLOBAL local_infile=1;

SHOW GLOBAL VARIABLES LIKE
'local_infile';


-- Inserting prd_info.csv data
LOAD DATA LOCAl INFILE 'C:/Users/dshra/Desktop/SQL datbase 1/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/prd_info.csv'
INTO TABLE bronze.crm_prd_info
FIELDS terminated by ','
LINES terminated by '\r\n'
IGNORE 1 Rows;

-- Inserting sales_details.csv data
LOAD DATA LOCAl INFILE 'C:/Users/dshra/Desktop/SQL datbase 1/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/sales_details.csv'
INTO TABLE bronze.crm_sales_details
FIELDS terminated by ','
LINES terminated by '\r\n'
IGNORE 1 Rows;

-- Inserting cust_az12.csv data
LOAD DATA LOCAl INFILE 'C:/Users/dshra/Desktop/SQL datbase 1/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/CUST_AZ12.csv'
INTO TABLE bronze.erp_cust_az12
FIELDS terminated by ','
LINES terminated by '\r\n'
IGNORE 1 Rows;

-- Inserting loc_a101.csv data
LOAD DATA LOCAl INFILE 'C:/Users/dshra/Desktop/SQL datbase 1/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/LOC_A101.csv'
INTO TABLE bronze.erp_loc_a101
FIELDS terminated by ','
LINES terminated by '\r\n'
IGNORE 1 Rows;

-- Inserting px_cat_g1v2.csv data
LOAD DATA LOCAl INFILE 'C:/Users/dshra/Desktop/SQL datbase 1/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/PX_CAT_G1V2.csv'
INTO TABLE bronze.erp_px_cat_g1v2
FIELDS terminated by ','
LINES terminated by '\r\n'
IGNORE 1 Rows;












