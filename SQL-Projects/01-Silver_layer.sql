-- Create Silver table
CREATE TABLE silver.crm_cust_info
(
  cst_id INT,
  cst_key VARCHAR(50),
  cst_firstname VARCHAR(50),
  cst_lastname VARCHAR(50),
  cst_marital_status VARCHAR(50),
  cst_gndr VARCHAR(50),
  cst_creation_date VARCHAR(50)
);

UPDATE silver.crm_cust_info
SET cst_creation_date = null
WHERE TRIM(cst_creation_date)='';

ALTER TABLE silver.crm_cust_info
MODIFY COLUMN cst_creation_date DATE;

CREATE TABLE silver.crm_prd_info
(
  prd_id INT,
  prd_key VARCHAR(50),
  prd_nm VARCHAR(50),
  prd_cost int,
  prd_line VARCHAR(50),
  prd_start_dt DATETIME,
  prd_end_dt DATETIME
);

ALTER TABLE silver.crm_prd_info
MODIFY COLUMN prd_start_dt DATE;

ALTER TABLE silver.crm_prd_info
MODIFY COLUMN prd_end_dt DATE;

ALTER TABLE silver.crm_prd_info
ADD cat_id VARCHAR(50);

CREATE TABLE silver.crm_sales_details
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

ALTER TABLE silver.crm_sales_details
MODIFY COLUMN sls_sales INT,
MODIFY COLUMN sls_quantity INT,
MODIFY COLUMN sls_price INT;

ALTER TABLE silver.crm_sales_details
MODIFY COLUMN sls_ord_dt DATE,
MODIFY COLUMN sls_ship_dt DATE,
MODIFY COLUMN sls_due_dt DATE;


CREATE TABLE silver.erp_loc_a101
(
  cid VARCHAR(50),
  Cntry VARCHAR(50)
);

CREATE TABLE silver.erp_cust_az12
(
 cid VARCHAR(50),
 bdate DATE,
 gen VARCHAR(50)
);

CREATE TABLE silver.erp_px_cat_g1v2
(
 id VARCHAR(50),
 cat VARCHAR(50),
 subcat VARCHAR(50),
 maintenance VARCHAR(50)
);

-- ================================================================================================================================
-- Cleanup the data insert into silver layer.Truncates Silver tables.
-- Inserts transformed and cleansed data from Bronze into Silver tables.
-- =================================================================================================================================

TRUNCATE TABLE silver.crm_cust_info;
INSERT INTO silver.crm_cust_info
(
  cst_id,
  cst_key,
  cst_firstname,
  cst_lastname,
  cst_marital_status,
  cst_gndr,	
  cst_creation_date
)
SELECT 
	  cst_id,
	  cst_key,
	  TRIM(cst_firstname) AS cst_firstname,
	  TRIM(cst_lastname) AS cst_lastname,
      
	  CASE 
			WHEN UPPER(TRIM(cst_marital_status)) = 'S' THEN 'Single'
			WHEN UPPER(TRIM(cst_marital_status)) = 'M' THEN 'Married'
			ELSE 'n/a'
     END cst_marital_status,
         
	   CASE 
			WHEN UPPER(TRIM(cst_gndr)) = 'F' THEN 'FEMALE'
			WHEN UPPER(TRIM(cst_gndr)) = 'M' THEN 'MALE'
			ELSE 'n/a'
		 END cst_gndr,
	  cst_creation_date
FROM
(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY cst_id ORDER  BY cst_creation_date DESC) AS flag_last
FROM bronze.crm_cust_info
WHERE cst_id IS NOT NULL AND cst_id<>0
) t
WHERE flag_last=1;  


-- Clean & insert crm_prd_info into silver
TRUNCATE TABLE silver.crm_prd_info;

INSERT INTO silver.crm_prd_info
(
 prd_id,
 cat_id,
 prd_key,
 prd_nm,
 prd_cost,
 prd_line,
 prd_start_dt,
 prd_end_dt
)
SELECT 
      prd_id,
      REPLACE(substring(prd_key,1,5),'-','_') AS cat_id,
      SUBSTRING(prd_key,7,length(prd_key)) AS prd_key,
      prd_nm,
      IFNULL(prd_cost,0) AS prd_cost,       -- IFNULL or COALESCE
      CASE  
           WHEN UPPER(TRIM(prd_line))= 'M' THEN 'Mountain'
		   WHEN UPPER(TRIM(prd_line))= 'R' THEN 'Road'
		   WHEN UPPER(TRIM(prd_line))= 'S' THEN 'Other sales'
		   WHEN UPPER(TRIM(prd_line))= 'T' THEN 'Touring'
           ELSE 'n/a'
	 END AS prd_line,
     CAST(prd_start_dt AS DATE) AS prd_start_dt,
     CAST(DATE_SUB(LEAD(prd_start_dt) OVER(PARTITION BY prd_key ORDER BY prd_start_dt),INTERVAL 1 DAY) AS DATE) AS prd_end_dt
FROM bronze.crm_prd_info;


-- Clean & insert crm_sales_details into silver
TRUNCATE TABLE silver.crm_sales_details;

INSERT INTO silver.crm_sales_details
(
      sls_ord_num,
      sls_prd_key,
      sls_cust_id,
      sls_ord_dt,
      sls_ship_dt,
      sls_due_dt,
      sls_sales,
      sls_quantity,
      sls_price
)
SELECT 
      sls_ord_num,
      sls_prd_key,
      sls_cust_id,
      CASE 
          WHEN sls_ord_dt=0 OR LENGTH(sls_ord_dt)!=8 THEN null
          ELSE CAST(CAST(sls_ord_dt AS CHAR) AS DATE)
	 END AS sls_ord_dt,
     
     CASE 
          WHEN sls_ship_dt=0 OR LENGTH(sls_ship_dt)!=8 THEN null
          ELSE CAST(CAST(sls_ship_dt AS CHAR) AS DATE)
	 END AS sls_ship_dt,
     
     CASE 
          WHEN sls_due_dt=0 OR LENGTH(sls_due_dt)!=8 THEN null
          ELSE CAST(CAST(sls_due_dt AS CHAR) AS DATE)
	 END AS sls_due_dt,
     
     CASE 
         WHEN sls_sales IS NULL OR sls_sales<=0 OR sls_sales!=sls_quantity*ABS(sls_price)
         THEN sls_quantity * ABS(sls_price)
	ELSE sls_sales
    END AS sls_sales,
    
    sls_quantity,
    
    CASE  WHEN sls_price IS NULL OR sls_price <=0
          THEN sls_sales/NULLIF(sls_quantity,0)
	ELSE sls_price
    END AS sls_price
FROM bronze.crm_sales_details;

-- Clean & insert erp_cust_az12 into silver
INSERT INTO silver.erp_cust_az12(cid,bdate,gen)
SELECT
      CASE 
          WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid,4,LENGTH(cid))
	    ELSE cid
	 END AS cid,
     CASE 
         WHEN bdate > NOW() THEN NULL
         ELSE bdate
	END AS bdate,
    CASE 
        WHEN UPPER(TRIM(gen)) IN('F','FEMALE') THEN 'Female'
        WHEN UPPER(TRIM(gen)) IN('M','MALE') THEN 'Male'
        ELSE 'n/a'
	END AS gen
FROM bronze.erp_cust_az12;


-- Clean & insert erp_loc_a101 into silver
INSERT INTO silver.erp_loc_a101(cid,cntry)
SELECT 
REPLACE(cid,'-','') cid,
   CASE 
       WHEN TRIM(cntry)='DE' THEN 'Germany'
       WHEN TRIM(cntry)='' OR cntry IS NULL THEN 'n/a'
       WHEN TRIM(cntry) IN('US','USA') THEN 'United States'
       ELSE TRIM(cntry)
	END AS cntry
FROM bronze.erp_loc_a101;


-- Clean & insert erp_px_cat_g1v2 into silver
INSERT INTO silver.erp_px_cat_g1v2(id,cat,subcat,maintenance)
SELECT 
      id,
      cat,
      subcat,
      maintenance
FROM bronze.erp_px_cat_g1v2;

--  Data Checking

-- Handling the missing values or white spaces
UPDATE bronze.crm_cust_info
SET cst_creation_date = null
WHERE TRIM(cst_creation_date)='';

-- Changed the datatype from VARCHAR to DATE
ALTER TABLE bronze.crm_cust_info
MODIFY COLUMN cst_creation_date DATE;

select count(*)
from bronze.crm_prd_info;
 
select count(*)
from silver.crm_prd_info;
