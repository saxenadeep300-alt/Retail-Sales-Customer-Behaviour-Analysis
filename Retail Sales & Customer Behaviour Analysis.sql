create database sql_project;
use sql_project;
select count(*) from sales_transaction;
select * from product_inventory;
select * from customer_profiles;

#DATA CLEANING

/*1:-Write a query to identify the number of duplicates in "sales_transaction" table. Also, create a separate table 
containing the unique values and remove the the original table from the databases and replace the name of the new table 
with the original name.*/
SELECT TransactionID,COUNT(*) from sales_transaction GROUP BY TransactionID having count(*)>1;
create table unique_sales_transaction as SELECT DISTINCT * from sales_transaction;
drop table sales_transaction;
alter table unique_sales_transaction rename to sales_transaction;
SELECT * from sales_transaction;


/*2:-Write a query to identify the discrepancies in the price of the same product in "sales_transaction" and "product_inventory" tables. 
Also, update those discrepancies to match the price in both the tables.*/
SELECT 
    st.TransactionID,
    st.Price AS TransactionPrice,
    pi.Price AS InventoryPrice
FROM sales_transaction as st
JOIN product_inventory as pi 
    ON st.ProductID = pi.ProductID
WHERE st.Price <> pi.Price;

UPDATE sales_transaction as st
JOIN product_inventory as pi 
    ON st.ProductID = pi.ProductID
SET st.Price = pi.Price
WHERE st.Price <> pi.Price and st.transactionid>0;

SELECT 
    TransactionID,
    CustomerID,
    ProductID,
    QuantityPurchased,
    TransactionDate,
    Price
FROM sales_transaction;

#3:-Write a SQL query to identify the null values in the dataset and replace those by “Unknown”.
SELECT COUNT(*) 
FROM customer_profiles 
WHERE Location IS NULL;

UPDATE customer_profiles 
SET Location = 'Unknown' 
WHERE Location IS NULL;

SELECT 
    CustomerID,
    Age,
    Gender,
    Location,
    JoinDate 
FROM customer_profiles;


#4:Write a SQL query to clean the DATE column in the dataset.
create table new as SELECT *,cast(TransactionDate as date) as TransactionDate_updated
from sales_transaction;

select transactionid,transactiondate,transactiondate_updated from new where transactiondate like '%/%' limit 5;

CREATE TABLE new AS
SELECT 
    *,
    CASE 
        WHEN TransactionDate LIKE '%/%' THEN STR_TO_DATE(TRIM(TransactionDate), '%d/%m/%Y')
        ELSE STR_TO_DATE(TRIM(TransactionDate), '%Y-%m-%d')
    END AS TransactionDate_updated
FROM sales_transaction;

drop table sales_transaction;

alter table new rename to sales_transaction;

SELECT TransactionID,CustomerID,ProductID,QuantityPurchased,TransactionDate,Price,TransactionDate_updated
from sales_transaction;


#PRODUCT PERFORMANCE ANALYSIS

#5:-Write a SQL query to summarize the total sales and quantities sold per product by the company.
SELECT ProductID,sum(QuantityPurchased) as totalunitssold,sum(QuantityPurchased*price) as totalsales
from sales_transaction
GROUP BY ProductID
ORDER BY totalsales DESC;


/*6:-Write a SQL query to evaluate the performance of the product categories based on the total sales which help us
 understand the product categories which needs to be promoted in the marketing campaigns.*/
 SELECT p.Category,sum(s.QuantityPurchased) as totalunitssold,sum(s.QuantityPurchased*s.price) as totalsales
from sales_transaction as s
join product_inventory as p on p.ProductID=s.ProductID
GROUP BY P.Category
ORDER BY totalsales DESC;


/*7:-Write a SQL query to find the top 10 products with the highest total sales revenue from the sales transactions. 
This will help the company to identify the High sales products which needs to be focused to increase the revenue of the company.*/
SELECT ProductID,sum(QuantityPurchased*price) as totalrevenue
from sales_transaction
GROUP BY ProductID
ORDER BY totalrevenue DESC
LIMIT 10;

/*8:-Write a SQL query to find the ten products with the least amount of units sold from the sales transactions, provided that at 
least one unit was sold for those products.*/
SELECT ProductID,sum(QuantityPurchased) as totalunitssold
from sales_transaction
GROUP BY ProductID
HAVING totalunitssold>0
ORDER BY totalunitssold asc 
LIMIT 10;


#SALES TREND ANALYSIS

#9:-Write a SQL query to identify the sales trend to understand the revenue pattern of the company.
SELECT date(TransactionDate) as datetrans,COUNT(TransactionDate) as transaction_count,SUM(QuantityPurchased) as totalunitssold,
         round(SUM(QuantityPurchased*Price),2) as totalsales
from sales_transaction
GROUP BY datetrans
ORDER BY datetrans desc;


/*10:-Write a SQL query to understand the month on month growth rate of sales of the company which will help understand the growth 
trend of the company.*/
with output as(SELECT month(TransactionDate) as month,round(SUM(QuantityPurchased*Price),2) as total_sales from sales_transaction
GROUP BY month
order by month asc),
output2 as(SELECT month,total_sales,round(lag(total_sales)over(ORDER BY month),2) as previous_month_sales from output
order by month asc)
SELECT month,total_sales,previous_month_sales,round(sum(((total_sales-previous_month_sales)/previous_month_sales)*100),2) as mom_growth_percentage
from output2
GROUP BY month
ORDER BY month asc;


#CUSTOMER PURCHASE FREQUENCY AND SPENDING ANALYSIS

#11:-Write a SQL query to count the number of transactions per customer to understand purchase frequency.
SELECT CustomerID,COUNT(*) as NumberOfTransactions from sales_transaction
GROUP BY CustomerID
ORDER BY NumberOfTransactions desc;


/*12:-Write a SQL query that describes the number of transaction along with the total amount spent by each customer which are on the higher
 side and will help us understand the customers who are the high frequency purchase customers in the company.*/
SELECT CustomerID,COUNT(CustomerID) as numberoftransactions,sum(QuantityPurchased*Price) as totalspent
from sales_transaction
GROUP BY CustomerID
having count(CustomerID)> 10 and sum(QuantityPurchased*Price)>1000
ORDER BY totalspent desc;


/*13:-Write a SQL query that describes the number of transaction along with the total amount spent by each customer, 
which will help us understand the customers who are occasional customers or have low purchase frequency in the company.*/
SELECT CustomerID,COUNT(CustomerID) as numberoftransactions,sum(QuantityPurchased*Price) as totalspent
from sales_transaction
GROUP BY CustomerID
having count(CustomerID)<=2 
ORDER BY numberoftransactions asc, totalspent desc;


#REPEAT PURCHASE AND CUSTOMER LOYALTY

/*14:-Write a SQL query that describes the total number of purchases made by each customer against each productID to understand
 the repeat customers in the company.*/
SELECT CustomerID,ProductID,COUNT(ProductID) as timespurchased
from sales_transaction
GROUP BY CustomerID,ProductID
HAVING count(ProductID)>1
ORDER BY timespurchased desc;


/*15:-Write a SQL query that describes the duration between the first and the last purchase of the customer in that particular
 company to understand the loyalty of the customer.*/
 SELECT 
    CustomerID,
    MIN(STR_TO_DATE(TransactionDate, '%Y-%m-%d')) AS FirstPurchase,
    MAX(STR_TO_DATE(TransactionDate, '%Y-%m-%d')) AS LastPurchase,
    DATEDIFF(
        MAX(STR_TO_DATE(TransactionDate, '%Y-%m-%d')), 
        MIN(STR_TO_DATE(TransactionDate, '%Y-%m-%d'))
    ) AS DaysBetweenPurchases
FROM 
    Sales_transaction
GROUP BY 
    CustomerID
HAVING 
    DaysBetweenPurchases > 0
ORDER BY 
    DaysBetweenPurchases DESC;
    
    
#CUSTOMER SEGMENTATION
    
/*16:-Write an SQL query that segments customers based on the total quantity of products they have purchased. Also, count the number of 
customers in each segment which will help us target a particular segment for marketing.*/
WITH customer_segment AS (
    SELECT 
        cp.CustomerID,
        CASE 
            WHEN SUM(st.QuantityPurchased) BETWEEN 1 AND 10 THEN 'Low'
            WHEN SUM(st.QuantityPurchased) BETWEEN 11 AND 30 THEN 'Med'
            WHEN SUM(st.QuantityPurchased) > 30 THEN 'High'
        END AS CustomerSegment
    FROM 
        customer_profiles cp
    JOIN 
        sales_transaction st ON cp.CustomerID = st.CustomerID
    GROUP BY 
        cp.CustomerID
)
SELECT 
    CustomerSegment,
    COUNT(*)
FROM 
    customer_segment
WHERE 
    CustomerSegment IS NOT NULL
GROUP BY 
    CustomerSegment;
    











