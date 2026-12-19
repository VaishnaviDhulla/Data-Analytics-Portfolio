Olist Brazilian E-Commerce Sales Analysis | Power BI

Project Overview

This project focuses on analyzing Brazilian e-commerce sales data using Power BI. The objective is to understand sales performance, customer behavior, order trends, product performance, and delivery patterns through an interactive dashboard.

The project uses a Star Schema data model to organize the data and improve reporting and analysis.

Dataset

- Source: Olist Brazilian E-Commerce Public Dataset (Kaggle)
- Domain: E-commerce
- Data includes: Orders, customers, products, sellers, and order items.

Data Cleaning & Transformation

Data preparation was performed using Power Query.

Key activities:

- Removed unnecessary columns.
- Handled blank and missing values.
- Removed unwanted rows.
- Changed data types appropriately.
- Standardized customer and seller city names.
- Cleaned and transformed individual dimension tables.
- Created a date dimension table.
- Merged relevant order and sales information.

Data Modeling

Designed a Star Schema consisting of:

Fact Table

- Fact Sales

Dimension Tables

- Dim Customer
- Dim Product
- Dim Seller
- Dim Date
- Dim Order

Established relationships between fact and dimension tables to support interactive analysis.

DAX Measures & KPIs

Created DAX measures to calculate key business metrics, including:

- Total Sales
- Total Orders
- Total Customers
- Average Order Value (AOV)
- Total Quantity

These measures are used in KPI cards and visualizations to track business performance.

Dashboard Analysis

The interactive dashboard provides insights into:

- Overall sales performance.
- Order trends over time.
- Customer distribution.
- Product performance.
- Sales by category.
- Top-performing products.
- Order and delivery status.

Interactive slicers allow users to filter the dashboard and explore business performance across different dimensions.

Tools & Technologies

- Power BI
- Power Query
- DAX
- Data Modeling (Star Schema)
- Microsoft Excel
- Kaggle Dataset

Key Learning Outcomes

- Practical experience in cleaning and transforming real-world datasets.
- Understanding and implementing Star Schema data modeling.
- Creating relationships between fact and dimension tables.
- Writing DAX measures for business KPIs.
- Designing interactive dashboards for business analysis.



Project Type: Data Analytics | Business Intelligence

Created using: Microsoft Power BI
