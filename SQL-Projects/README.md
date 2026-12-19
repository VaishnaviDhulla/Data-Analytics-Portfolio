SQL Data Warehouse Project

Project Overview

This project focuses on building a data warehouse using MySQL by following a structured ETL (Extract, Transform, Load) process.

The objective is to clean, transform, and organize raw data into structured tables to support efficient data analysis and reporting.

The project follows a Medallion Architecture consisting of Bronze and Silver layers.

Tools & Technologies

- MySQL
- Data Cleaning
- Data Transformation
- Data Modeling

Data Architecture

The project follows a layered data warehouse architecture.

1. Bronze Layer

- Stores raw data from source files.
- Loads data into staging tables.
- Maintains the original structure of the source data.

2. Silver Layer

- Cleans and transforms raw data.
- Handles duplicate records.
- Standardizes data formats and values.
- Handles missing and invalid data.
- Applies appropriate data types.
- Prepares clean data for further analysis.

SQL Concepts & Techniques Used

- Database and table creation
- CREATE, INSERT, UPDATE and ALTER statements
- SELECT statements
- WHERE and ORDER BY
- GROUP BY and aggregate functions
- JOIN operations
- CASE statements
- Common Table Expressions (CTEs)
- Subqueries
- Data type conversion
- Window functions
- Data cleaning and validation
- Duplicate detection and removal

Data Cleaning & Transformation

Key activities performed:

- Identified duplicate records.
- Checked for NULL and missing values.
- Standardized customer information.
- Cleaned product-related information.
- Corrected data types.
- Validated record counts between layers.
- Checked primary keys and data consistency.
- Transformed raw data into structured datasets.

Project Workflow

1. Created the data warehouse database.
2. Created Bronze layer tables.
3. Imported raw datasets into Bronze tables.
4. Performed data quality checks.
5. Transformed and cleaned data using SQL.
6. Loaded cleaned records into Silver layer tables.
7. Validated the data after transformation.

Key Learning Outcomes

- Gained practical experience working with MySQL.
- Understood the ETL process.
- Learned how to organize data using a layered architecture.
- Improved SQL querying and data transformation skills.
- Practiced identifying and resolving data quality issues.
- Developed an understanding of data warehouse design.


