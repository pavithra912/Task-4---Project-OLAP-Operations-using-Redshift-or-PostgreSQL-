CREATE DATABASE sales_analytics;
use sales_analytics;
---- database creation ---
CREATE TABLE sales_sample (
    Product_Id INTEGER,
    Region VARCHAR(50),
    Date DATE,
    Sales_Amount NUMERIC
);
---- Data Creation ---
INSERT INTO sales_sample (Product_Id, Region, Date, Sales_Amount) VALUES
  (101, 'East',  '2025-01-05',  500),
  (102, 'East',  '2025-01-15', 1200),
  (101, 'West',  '2025-02-10',  800),
  (103, 'North', '2025-02-20', 1500),
  (102, 'South', '2025-03-05',  700),
  (101, 'East',  '2025-03-15', 1300),
  (104, 'West',  '2025-04-01',  900),
  (103, 'South', '2025-04-20', 1100),
  (104, 'North', '2025-05-10', 1600),
  (102, 'West',  '2025-05-25', 1400);
  
---- Drill down ---
SELECT
  Region,
  Product_Id,
  SUM(Sales_Amount) AS Total_Sales
FROM sales_sample
GROUP BY Region, Product_Id
ORDER BY Region, Product_Id;

--- Roll up ---
SELECT
  Product_Id,
  Region,
  SUM(Sales_Amount) AS Total_Sales
FROM sales_sample
GROUP BY Product_Id, Region WITH ROLLUP;

--- cube---
SELECT
  Product_Id,
  Region,
  DATE_FORMAT(Date, '%Y-%m-01') AS sale_month,
  SUM(Sales_Amount) AS total_sales
FROM sales_sample
GROUP BY GROUPING SETS (
  (Product_Id, Region, sale_month),
  (Product_Id, Region),
  (Product_Id, sale_month),
  (Region, sale_month),
  (Product_Id),
  (Region),
  (sale_month),
  ()
)
ORDER BY Product_Id, Region, sale_month;
