# Olist E-Commerce SQL Data Analysis

## Project Overview

This project focuses on analyzing the Brazilian Olist E-Commerce dataset using **MySQL**. The objective is to explore e-commerce business performance, identify sales trends, understand customer purchasing behavior, and evaluate seller delivery performance through SQL queries.

The project uses multiple relational tables and applies practical SQL concepts to answer real-world business questions.

## Dataset Information

- **Dataset:** Brazilian E-Commerce Public Dataset by Olist
- **Source:** [Kaggle – Olist Brazilian E-Commerce Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)
- **Database:** MySQL
- **Tool:** MySQL Workbench
- **Tables:** 9

### Tables Used

1. customers
2. orders
3. order_items
4. order_payments
5. order_reviews
6. products
7. sellers
8. category_translation
9. geolocation

*Note: The original CSV files are not included in this repository. Please download the dataset from Kaggle.*

## Project Objectives

- Analyze e-commerce sales and revenue performance.
- Validate data and identify data quality issues.
- Understand monthly revenue trends and growth.
- Identify top-performing product categories.
- Segment customers using RFM analysis.
- Evaluate seller performance and late deliveries.
- Analyze order status and business operations.

## SQL Concepts Used

- Database and table creation
- Data import and validation
- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate functions: COUNT, SUM, AVG
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions: LAG(), NTILE()
- CASE statements
- Date functions
- Indexes and Views

## Project Workflow

### 1. Database Setup
Created the MySQL database and imported the nine Olist dataset tables.

### 2. Data Validation and Quality Checks
Checked table row counts, order statuses, missing values, and data consistency.

### 3. Views and Indexes
Created reusable SQL views and indexes to support business analysis.

### 4. Business Analysis
Performed SQL analysis to answer key business questions.

## Business Questions & Analysis

1. What is the distribution of orders by status?
2. How does monthly revenue change over time?
3. Which product categories generate the highest revenue?
4. How can customers be segmented using RFM analysis?
5. Which sellers have higher late-delivery percentages?
6. What are the major trends in e-commerce business performance?

## Key Findings

- Delivered orders account for approximately **97.02%** of orders in the order-status analysis.
- Health & Beauty is the highest-revenue category in the displayed top-10 category analysis.
- Monthly revenue analysis uses CTEs and the LAG() window function to calculate month-over-month growth.
- RFM analysis segments customers into groups such as Loyal Customers, Recent Customers, At Risk, and Regular Customers.
- Seller analysis highlights sellers with high late-delivery percentages for further investigation.

## SQL Project Screenshots

### 1. Database Setup
![Database Setup](screenshots/01_database_setup.png)

### 2. Data Validation
![Data Validation](screenshots/02_data_validation.png)

### 3. Order Status Analysis
![Order Status Analysis](screenshots/03_order_status_analysis.png)

### 4. Monthly Revenue Analysis
![Monthly Revenue Analysis](screenshots/04_monthly_revenue.png)

### 5. Category Analysis
![Category Analysis](screenshots/05_category_analysis.png)

### 6. Customer RFM Segmentation
![Customer RFM](screenshots/06_customer_rfm.png)

### 7. Seller Performance Analysis
![Seller Performance](07_seller_performance.png)

## Project Scope

This repository currently covers the **SQL analysis phase** of the Olist E-Commerce project using MySQL. Power BI dashboard development is not included in this version.

## Dataset Credit

Dataset provided by Olist and published on Kaggle.

[Access the Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

---

**Created as part of my Data Analyst portfolio to strengthen practical SQL and business analysis skills.**
