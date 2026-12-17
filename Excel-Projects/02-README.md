☕ Coffee Sales Analysis Dashboard – Excel

📌 Project Overview

This project focuses on analyzing coffee sales data using Microsoft Excel. The objective was to transform raw sales data into meaningful business insights through data cleaning, data preparation, Excel formulas, PivotTables, and interactive dashboard development.

The dashboard provides an overview of sales performance, order trends, product performance, country-wise sales, and top customers.

🛠️ Tools & Technologies

- Microsoft Excel
- Excel Formulas and Functions
- PivotTables and PivotCharts
- Excel Data Model
- Slicers and Timeline
- Data Cleaning and Analysis

📂 Dataset Description

The dataset contains coffee sales information across three countries:

- United States
- Ireland
- United Kingdom

The dataset consists of multiple tables containing:

- Order details
- Customer information
- Product information

🧹 Data Cleaning & Preparation

Performed the following data preparation activities:

1. Formatted date columns into a consistent date format.
2. Changed number formats and decimal places where required.
3. Converted the data range into Excel Tables using "Ctrl + T".
4. Retrieved customer information from the customer table using XLOOKUP.
5. Retrieved product information using INDEX and MATCH.
6. Used absolute cell references ("F4") to lock lookup ranges.
7. Converted abbreviated coffee type names into full names using conditional formulas.
8. Created a calculated Sales column using Price × Quantity.
9. Prepared the consolidated dataset for PivotTable analysis.

📊 Excel Functions Used

Function| Purpose
XLOOKUP| Retrieved customer name, email, and country.
INDEX + MATCH| Retrieved product information dynamically.
IFS| Converted abbreviated coffee types into full names.
IF / Nested IF| Applied conditional logic to categorize data.
SUM| Calculated total sales and quantity.
F4| Locked cell references in lookup formulas.

Example Formulas

1. XLOOKUP – Customer Details

=XLOOKUP(C2,Customer_ID,Customer_Name,0)

2. INDEX + MATCH – Product Details

=INDEX(Product_Column,
MATCH(Product_ID,Product_ID_Column,0))

3. Calculated Sales

=Price*Quantity

📈 KPI Analysis

Created five Key Performance Indicators to monitor overall sales performance.

KPI| Result
Total Sales| $45,134.26
Total Orders| 957
Average Selling Price| $12.71
Total Quantity Sold| 3,551
Average Order Value| $47.16

KPI Calculations

- Total Sales: Sum of sales revenue.
- Total Orders: Distinct count of Order IDs.
- Average Selling Price: Total Sales / Total Quantity.
- Total Quantity Sold: Sum of quantities sold.
- Average Order Value: Total Sales / Total Orders.

Used Excel's Data Model to enable the Distinct Count aggregation for calculating unique orders.

📊 Dashboard Visualizations

Developed three major visualizations:

1. Total Sales Over Time

- Created a line chart to analyze sales trends over time.
- Compared sales performance across different coffee types.

2. Sales by Country

- Created a horizontal bar chart to compare sales across the United States, Ireland, and the United Kingdom.
- Analyzed geographical sales performance.

3. Top 5 Customers

- Created a horizontal bar chart to identify the five highest-value customers based on sales.
- Analyzed customer contribution to overall revenue.

🎛️ Interactive Dashboard Features

Implemented interactive filtering to make the dashboard dynamic.

- Roast Type Slicer: Filter sales by Dark, Light, and Medium roast.
- Size Slicer: Analyze sales across different coffee package sizes.
- Loyalty Card Slicer: Compare sales based on loyalty card membership.
- Order Date Timeline: Filter sales data across different time periods.

Connected the relevant PivotTables to shared slicers and timeline to enable interactive analysis.

🔍 Key Business Insights

The dashboard supports the following business analysis:

1. Sales Performance: Monitor overall revenue and sales trends over time.
2. Geographical Analysis: Compare coffee sales across three countries.
3. Product Analysis: Explore sales performance across different coffee types and package sizes.
4. Customer Analysis: Identify the top five customers contributing to sales.
5. Order Analysis: Monitor order volume and average revenue generated per order.
6. Customer Segmentation: Explore purchasing patterns based on loyalty card membership.

💡 Project Outcome

Successfully developed an interactive Coffee Sales Dashboard using Microsoft Excel.

This project demonstrates practical skills in data cleaning, data extraction, Excel formulas, PivotTables, PivotCharts, Data Model analysis, and interactive dashboard development.

The dashboard transforms raw sales data into an organized reporting solution that helps users explore business performance and make data-driven decisions.

