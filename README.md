# Zepto-Inventory-Data-Analysis | SQL

End-to-end SQL data analysis project on e-commerce inventory data using MySQL. Includes data cleaning, SKU-level analysis, revenue estimation, discount strategy evaluation, and business-driven insights extraction for retail optimization.

=================================

Project Overview

-This project analyzes real-world e-commerce inventory data scraped from Zepto’s official website.

-The objective was to simulate a professional retail analytics workflow using SQL to extract meaningful business insights related to pricing, stock management, discount strategies, and revenue opportunities.

-Each row in the dataset represents a unique SKU (Stock Keeping Unit), reflecting real-world inventory complexity where the same product may exist in multiple pack sizes or pricing variations.

Dataset

Source: Kaggle (Zepto product listings)

Rows: 3,732

Columns: 9

Unique Product Names: 1,681

Key attributes include:

-Category

-Product Name

-MRP

-Discount Percentage

-Discounted Selling Price

-Available Quantity

-Weight in Grams

-Stock Status (Out of Stock flag)

-Quantity per Pack

Tools & Technologies

MySQL – Database creation, data cleaning, business query analysis, Aggregations, filtering, grouping, case-based classification

Work Performed

4.1 Data Preparation & Cleaning (PostgreSQL)

-Created database and structured table with appropriate data types

-Added primary key (SKU_ID)

-Resolved UTF-8 encoding issues during import

-Identified and removed invalid pricing rows (MRP = 0)

-Converted MRP and discounted prices from paise to rupees

-Verified data integrity and checked for null values

4.2 Exploratory Data Analysis (SQL)

Performed structured business analysis including:

-Count of in-stock vs out-of-stock products

-Identification of duplicate product names across SKUs

-Category distribution analysis

-High-priced product identification

4.3 Business-Driven SQL Analysis

Key business questions answered:

-Top 10 products with highest discount percentages

-High-priced out-of-stock products (MRP > 300)

-Estimated total revenue by category (discounted price × available quantity)

-Expensive products with low discounts (MRP > 500 & discount < 10%)

-Categories with highest average discount

-Price per gram analysis for value comparison

-Weight-based segmentation (Low, Medium, Bulk)

-Category contributing most to total inventory weight

Key Insights

-453 products were out of stock, representing potential lost revenue opportunities.

-Certain high-MRP products sell without heavy discounts, indicating strong demand.

-Fruits & Vegetables and Meat categories show higher average discounts.

-SKU-level granularity highlights packaging-based pricing variations.

-Revenue estimation identifies high-priority categories for stock optimization.

Business Impact

This project demonstrates how SQL can be used to:

-Optimize inventory management

-Identify pricing strategy opportunities

-Detect revenue loss due to stockouts

-Support category-level business decisions

-Improve retail stock and warehouse planning

Outcome

-Delivered a complete SQL-based retail inventory analytics solution.

-Transformed raw SKU-level data into structured business insights suitable for operational, pricing, and revenue strategy decisions.

Author

Ishant Behwal
Author
Ishant Behwal
