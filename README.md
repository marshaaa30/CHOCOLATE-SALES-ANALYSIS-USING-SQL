# CHOCOLATE-SALES-ANALYSIS-USING-SQL
Chocolate Sales Analysis Using SQL

Project Overview

This project analyzes chocolate sales data using MySQL to understand business performance across products, categories, stores, customers, and time periods. SQL queries are used to explore sales transactions, evaluate revenue and profitability, and identify important business trends. The analysis helps generate meaningful business insights that support data-driven decision-making.

Dataset Description

The dataset contains chocolate sales and business information across five relational tables, including:

- Sales transactions and order details
- Sales quantity, revenue, cost, and profit
- Product names and product information
- Customer demographics and loyalty information
- Store names, locations, and store types
- Order dates and calendar information

The Sales table contains more than 1 million records and serves as the central fact table for analysis.

Business Questions

1. What is the total quantity sold and total revenue generated?
   
   This helps understand overall business performance and total revenue generation.

2. What is the average revenue generated per sales record?
   
   This helps evaluate average transaction revenue and identify opportunities to increase sales value.

3. Which chocolate products generate the highest revenue?
   
   This helps identify top-performing products and supports product-level sales strategies.

4. How much revenue does each chocolate category generate?
   
   This helps compare category performance and identify the major contributors to revenue.

5. Which products generate revenue greater than the average product revenue?
   
   This helps identify above-average performing products and understand their contribution to business performance.

6. What are the top 10 best-selling products based on quantity sold?
   
   This helps identify popular products and supports inventory planning and demand management.

7. Which stores generate the highest total profit?
   
   This helps compare store profitability and identify high-performing business locations.

8. What is the revenue ranking of each product within its category?
   
   This helps compare product performance within categories and identify leading products.

9. Which cities generate revenue greater than a specified threshold?
   
   This helps identify high-revenue locations and potential opportunities for market expansion.

10. Which month generates the highest revenue, and how does it compare with the previous month?
    
    This helps understand monthly sales trends and supports seasonal planning and business forecasting.

Key Findings

The SQL analysis focuses on identifying:

- Overall sales quantity and revenue performance
- Average revenue per sales record
- Highest revenue-generating chocolate products
- Revenue contribution by product category
- Products performing above average
- Top 10 products based on sales quantity
- Most profitable stores
- Product revenue rankings within categories
- High-revenue cities and potential growth opportunities
- Monthly revenue trends and changes over time

The analysis provides a structured approach to understanding product performance, profitability, and business trends.

Data Preparation

The dataset was imported from CSV files into MySQL and organized into five relational tables: Sales, Products, Customers, Stores, and Calendar.

Data preparation and validation included:

- Creating appropriate table structures and data types
- Importing large sales datasets using "LOAD DATA LOCAL INFILE"
- Checking imported record counts
- Validating date values
- Identifying missing values and mismatched product IDs
- Checking consistency between Sales and Products tables
- Preparing the database for relational analysis

Database Structure

The project follows a Star Schema structure.

- Fact Table: Sales
- Dimension Tables: Products, Customers, Stores, Calendar

The Sales table contains measurable business information such as quantity, revenue, cost, and profit.

The dimension tables provide descriptive information that allows sales performance to be analyzed from different perspectives.

Relationships

- Sales → Products using "product_id"
- Sales → Customers using "customer_id"
- Sales → Stores using "store_id"
- Sales → Calendar using "order_date"

These relationships support integrated sales analysis across products, customers, stores, and time periods.

SQL Concepts Used

The project demonstrates practical SQL skills, including:

- Aggregate Functions: "SUM()", "AVG()", "COUNT()"
- Joins: "INNER JOIN", "LEFT JOIN"
- "GROUP BY"
- "HAVING"
- Subqueries
- "ORDER BY" and "LIMIT"
- Common Table Expressions (CTEs)
- Window Functions: "RANK()", "LAG()"
- Data Quality Checks
- Relational Database Design
- Business Data Analysis

Business Insights

The analysis supports business decisions related to:

- Identifying high-performing chocolate products
- Understanding revenue contribution by category
- Improving inventory planning based on sales quantity
- Comparing store profitability
- Evaluating product performance within categories
- Identifying high-revenue cities for potential expansion
- Understanding monthly sales trends
- Improving marketing and product strategies
- Supporting data-driven business planning

Recommendations

Based on the analysis objectives:

- Focus on high-revenue products and categories to improve business performance.
- Maintain sufficient inventory for high-demand products.
- Investigate lower-performing products to identify improvement opportunities.
- Compare store profitability to understand differences in business performance.
- Evaluate high-revenue cities for potential growth and expansion.
- Use monthly sales trends to support seasonal planning and forecasting.
- Monitor revenue and profit together to maintain healthy business performance.
- Improve data quality and resolve unmatched product references before enforcing database relationships.

Dataset Source
https://www.kaggle.com/datasets/ssssws/chocolate-sales-dataset-2023-2024

Tools Used

- MySQL
- MySQL Workbench
- SQL
- CSV Dataset
- Relational Database Design
- Business Data Analysis

Project Outcome

This project demonstrates the practical application of SQL in business data analysis. By importing and organizing more than one million sales records into a relational database, the project explores sales performance, product contribution, store profitability, and monthly trends.

It provides hands-on experience in data preparation, relational database management, SQL querying, business analysis, and extracting meaningful insights from large datasets.

Conclusion

Chocolate Sales Analysis demonstrates how SQL can transform raw sales data into useful business information. Through relational database design and business-focused SQL queries, the project helps evaluate sales performance, identify business trends, and support data-driven decision-making.
