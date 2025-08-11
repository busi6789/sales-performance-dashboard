# Sales Performance Dashboard (SQL + Power BI)

An end‑to‑end analytics project using **MySQL** for data prep and **Power BI** for interactive reporting.
It analyzes sales across regions, product categories, and time with clear KPIs and drillable visuals.

## 📦 Dataset
- Source: `data/sales_data.csv`
- Model fields (key columns): `Sale_Date`, `Region`, `Product_ID`, `Product_Category`, `Sales_Amount`, `Quantity_Sold`, `Unit_Cost`, `Unit_Price`, `Discount`, `Sales_Rep`, `Sales_Channel`, `Payment_Method`.

## 🧱 Project Structure
```
sales-performance-dashboard/
│
├── data/
│   ├── sales_data.csv              # raw data (add your file)
│   └── sales_powerbi_dataset.xlsx  # curated tables for Power BI (optional)
│
├── sql/
│   ├── create_table.sql            # CREATE TABLE + LOAD DATA (MySQL)
│   └── analysis_queries.sql        # reusable analysis queries
│
├── dashboard/
│   ├── sales_performance.pbix      # Power BI report (optional)
│   └── sample_dashboard.png        # screenshot/preview
│
└── README.md
```

## 🚀 Quick Start
1) **MySQL**
- Run `sql/create_table.sql` to create the `sales` table (and optionally load your CSV).
- Use queries from `sql/analysis_queries.sql` to generate aggregates.

2) **Power BI**
- Load `data/sales_powerbi_dataset.xlsx` *or* connect to your MySQL table.
- Build visuals using these measures (DAX):
```DAX
Total Sales       = SUM(sales[Sales_Amount])
Total Quantity    = SUM(sales[Quantity_Sold])
Avg Discount %    = AVERAGE(sales[Discount])
Avg Unit Price    = AVERAGE(sales[Unit_Price])
```
- Suggested visuals:
  - **KPI cards**: Total Sales, Total Quantity, Avg Discount, Avg Unit Price
  - **Slicers**: Region, Product_Category, Sale_Date (Between)
  - **Line chart**: Monthly Sales (Month vs Total Sales)
  - **Bar chart**: Top 10 Products by Sales
  - **Map/Filled Map**: Sales by Region
  - **Table**: Product Performance (Product_ID, Product_Category, Total Sales, Total Quantity, Avg Discount %)

### Tooltip fields
Add to chart **Tooltips**: `Total Quantity`, `Avg Discount %`.

## 🧮 Helpful SQL Snippets
> Full list in `sql/analysis_queries.sql`

**Monthly sales trend**
```sql
SELECT DATE_FORMAT(Sale_Date, '%Y-%m') AS Month, ROUND(SUM(Sales_Amount),2) AS Total_Sales
FROM sales
GROUP BY Month
ORDER BY Month;
```

**Top products by sales**
```sql
SELECT Product_ID, Product_Category, ROUND(SUM(Sales_Amount),2) AS Total_Sales
FROM sales
GROUP BY Product_ID, Product_Category
ORDER BY Total_Sales DESC
LIMIT 10;
```

**Sales by region**
```sql
SELECT Region, ROUND(SUM(Sales_Amount),2) AS Total_Sales
FROM sales
GROUP BY Region
ORDER BY Total_Sales DESC;
```

## 📷 Preview
<img width="1306" height="753" alt="image" src="https://github.com/user-attachments/assets/a9bf0954-a833-4452-ab8b-ea3800f21143" />



![Dashboard Preview](C:\Users\busib\Downloads\Power bi Dashboard)

## 📝 Notes
- If Map visuals are disabled in Power BI: **File → Options and settings → Options → Global → Security → Use Map and Filled Map visuals**.
- Consider Git LFS for storing large `.pbix` files.

## 📄 License
MIT (or choose your own)
