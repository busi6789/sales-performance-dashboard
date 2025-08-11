
-- Create table for sales data (MySQL)
CREATE TABLE IF NOT EXISTS sales (
  Product_ID        INT,
  Sale_Date         DATE,
  Sales_Rep         VARCHAR(50),
  Region            VARCHAR(50),
  Sales_Amount      DECIMAL(12,2),
  Quantity_Sold     INT,
  Product_Category  VARCHAR(50),
  Unit_Cost         DECIMAL(12,2),
  Unit_Price        DECIMAL(12,2),
  Customer_Type     VARCHAR(20),
  Discount          DECIMAL(6,4),
  Payment_Method    VARCHAR(50),
  Sales_Channel     VARCHAR(50),
  Region_and_Sales_Rep VARCHAR(100),
  KEY idx_date (Sale_Date),
  KEY idx_region (Region),
  KEY idx_product (Product_ID),
  KEY idx_category (Product_Category)
);

-- Optional: load your CSV (adjust path & permissions as needed)
-- On Windows, escape backslashes like C:\\path\\to\\sales_data.csv
-- Ensure secure_file_priv is configured for LOAD DATA.
-- Uncomment to use:
/*
LOAD DATA INFILE '/absolute/path/to/sales_data.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '\"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Product_ID, Sale_Date, Sales_Rep, Region, Sales_Amount, Quantity_Sold,
 Product_Category, Unit_Cost, Unit_Price, Customer_Type, Discount,
 Payment_Method, Sales_Channel, Region_and_Sales_Rep);
*/
