# Retail Sales & Customer Behaviour Analysis Using SQL

## Project Overview

This project uses **MySQL** to analyse retail sales transactions, product performance and customer purchasing behaviour. The objective is to turn transactional data into useful business insights that can support sales performance monitoring, product decisions and customer retention strategies.

The project contains **three relational tables** and **16 SQL questions**, organised into six analytical areas.

## Business Problem

The business wants to understand:

- Which products and categories generate the most revenue?
- Which products have the lowest sales volume?
- How does revenue change over time?
- Which customers purchase frequently and spend more?
- Which customers make repeat purchases?
- How can customers be segmented by purchasing behaviour?

## Dataset Description

The project uses three tables:

### 1. `sales_transaction`

| Column | Description |
|---|---|
| `TransactionID` | Transaction identifier |
| `CustomerID` | Customer identifier |
| `ProductID` | Product identifier |
| `QuantityPurchased` | Number of units purchased |
| `TransactionDate` | Transaction date |
| `Price` | Price recorded for the transaction |

### 2. `customer_profiles`

| Column | Description |
|---|---|
| `CustomerID` | Customer identifier |
| `Age` | Customer age |
| `Gender` | Customer gender |
| `Location` | Customer location |
| `JoinDate` | Customer registration date |

### 3. `product_inventory`

| Column | Description |
|---|---|
| `ProductID` | Product identifier |
| `ProductName` | Product name |
| `Category` | Product category |
| `StockLevel` | Available stock level |
| `Price` | Product price |

**Table relationships:** `sales_transaction.CustomerID` links to `customer_profiles.CustomerID`, while `sales_transaction.ProductID` links to `product_inventory.ProductID`.

## Project Workflow and SQL Analysis

The 16 questions are grouped into six sections.

### 1. Data Cleaning — Questions 1–4

- Identified repeated transaction IDs and created a table containing distinct complete rows.
- Compared transaction prices with product inventory prices to identify discrepancies.
- Counted missing customer locations and replaced NULL values with `Unknown`.
- Converted the transaction date into the `DATE` data type for date-based analysis.

**SQL concepts:** `GROUP BY`, `HAVING`, `COUNT()`, `DISTINCT`, `JOIN`, `UPDATE`, `IS NULL`, `CAST()`.

### 2. Product Performance Analysis — Questions 5, 7–9

- Calculated total units sold and revenue for each product.
- Analysed sales and revenue by product category.
- Identified the top 10 products by sales revenue.
- Identified the 10 products with the lowest positive unit sales.

**SQL concepts:** `SUM()`, `GROUP BY`, `ORDER BY`, `JOIN`, `HAVING`, `LIMIT`.

**Business use:** Understand product and category performance, and identify products that may need further investigation or promotion.

### 3. Sales Trend Analysis — Questions 10–11

- Calculated daily transaction counts, units sold and revenue.
- Calculated month-on-month revenue growth using CTEs and the `LAG()` window function.

**SQL concepts:** `DATE()`, `DATE_FORMAT()`, `SUM()`, `ROUND()`, CTEs, `LAG()` and `NULLIF()`.

**Business use:** Monitor revenue patterns and identify periods of growth or decline.

### 4. Customer Purchase Frequency and Spending — Questions 6, 12–13

- Counted transactions for each customer.
- Identified customers meeting the project's high-frequency and high-spending thresholds.
- Identified customers with two or fewer transactions.

**SQL concepts:** `COUNT()`, `SUM()`, `GROUP BY`, `HAVING`, `ORDER BY`.

**Business use:** Distinguish frequent purchasers from occasional purchasers and identify potential customer engagement opportunities.

### 5. Repeat Purchase and Purchase-Span Analysis — Questions 14–15

- Identified customer–product combinations with more than one transaction.
- Calculated the number of days between each customer's first and last recorded purchase.

**SQL concepts:** `COUNT()`, `MIN()`, `MAX()`, `DATEDIFF()`, `GROUP BY`, `HAVING`.

**Business use:** Understand repeat purchasing patterns and the span of observed customer activity. The first-to-last purchase span is not, by itself, a complete measure of customer loyalty.

### 6. Customer Segmentation — Question 16

Segmented customers according to their total quantity purchased:

| Segment | Total quantity purchased |
|---|---:|
| Low | 1–10 units |
| Medium | 11–30 units |
| High Value | More than 30 units |
| No Orders | 0 units |

The analysis uses a CTE and `CASE WHEN` logic to assign segments, then counts customers in each segment. The extended version uses a `LEFT JOIN` to include customers with no recorded purchases.

**SQL concepts:** CTEs, `CASE WHEN`, `SUM()`, `COALESCE()`, `LEFT JOIN`, `GROUP BY`.

**Business use:** Support differentiated marketing and customer engagement strategies.

## SQL Skills Demonstrated

| Area | SQL concepts |
|---|---|
| Data cleaning | `DISTINCT`, `IS NULL`, `CAST()`, `UPDATE` |
| Filtering | `WHERE`, `HAVING` |
| Aggregation | `SUM()`, `COUNT()`, `MIN()`, `MAX()` |
| Joins | `INNER JOIN`, `LEFT JOIN` |
| Conditional logic | `CASE WHEN`, `COALESCE()` |
| Date analysis | `DATE()`, `DATE_FORMAT()`, `DATEDIFF()` |
| Advanced SQL | CTEs, window functions, `LAG()` |
| Sorting and limiting | `ORDER BY`, `LIMIT` |

## Potential Business Recommendations

The analysis can help the business consider the following actions:

1. Review high-revenue and slow-moving products when planning product and inventory decisions.
2. Compare category-level performance when allocating promotional resources.
3. Consider loyalty initiatives for frequent and high-spending customers.
4. Consider re-engagement campaigns for occasional purchasers.
5. Use customer segments to tailor marketing communication.
6. Monitor monthly revenue trends to identify changes that need investigation.

These are potential recommendations based on the analysis framework. Specific findings and business impact should be reported only after reviewing the actual query outputs.

## Tools and Technologies

- **Database:** MySQL
- **Language:** SQL
- **Analysis:** Data cleaning, exploratory analysis, sales analysis, customer behaviour analysis and segmentation

## Project Learning Outcomes

Through this project, I practised:

- Working with related tables in a relational database.
- Identifying data quality issues and preparing data for analysis.
- Writing queries with joins and aggregate functions.
- Analysing product, category and time-based sales performance.
- Using CTEs and window functions for analytical calculations.
- Examining customer purchase frequency and repeat purchases.
- Applying conditional logic to segment customers.
- Translating business questions into SQL analysis.

## Conclusion

This project demonstrates how SQL can be used to examine retail sales performance and customer purchasing behaviour. It brings together data cleaning, product analysis, sales trend analysis, repeat-purchase analysis and customer segmentation to support data-informed business decisions.
