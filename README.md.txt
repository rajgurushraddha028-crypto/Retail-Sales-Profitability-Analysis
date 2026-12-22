# Retail Sales & Profitability Analysis

## 1. Project Overview

This project analyses retail sales data to understand sales performance, profitability, customer behaviour, product performance, and regional trends.

The goal is to identify business opportunities, understand profit challenges, and support data-driven decision-making.

## 2. Tools & Technologies

- **Python:** Data cleaning, preprocessing, exploratory data analysis (EDA), and visualisation.
- **MySQL:** SQL queries and business data analysis.
- **Power BI:** Interactive dashboard and business reporting.
- **Libraries:** Pandas, NumPy, Matplotlib, Seaborn.

## 3. Dataset

- Dataset: Sample Superstore
- Total Records: 10,194
- Total Customers: 804
- Total Products: 1,862
- Total Orders: 5,111

## 4. Project Workflow

### Python – Exploratory Data Analysis
- Data loading and cleaning
- Missing-value and duplicate checks
- Data preprocessing
- 28 EDA analysis steps
- Sales and profit analysis
- Category and regional performance
- Product and customer analysis
- Discount and profitability analysis
- Data visualisation
- Business insights

### MySQL – Business Analysis
- Database and table creation
- Data validation
- Aggregate functions
- GROUP BY and ORDER BY
- Subqueries
- Category and regional analysis
- Product and customer performance
- Monthly and yearly sales analysis
- Discount and profit analysis

### Power BI – Dashboard
Created an interactive dashboard containing:

- Total Sales
- Total Profit
- Total Orders
- Total Customers
- Profit Margin
- Monthly Sales Trend
- Sales by Category
- Profit by Category
- Sales by Region
- Top 10 Products by Profit
- Discount vs Profit
- Interactive slicers for Year, Region, Category, Segment, and Ship Mode

## 5. Key Business KPIs

| KPI | Result |
|---|---:|
| Total Sales | 2,326,534.35 |
| Total Profit | 292,296.81 |
| Total Orders | 5,111 |
| Total Customers | 804 |
| Total Products | 1,862 |
| Profit Margin | 12.56% |

## 6. Key Business Insights

- Technology generated the highest category sales and profit.
- Furniture had the lowest category profit margin at approximately 2.61%.
- The West region generated the highest sales.
- The discount-profit relationship showed a weak negative correlation.
- Product-level analysis identified both high-profit and loss-making products.

## 7. Business Recommendations

- Review Furniture pricing, discounts, and costs to improve profitability.
- Focus on high-performing Technology products.
- Investigate loss-making products and evaluate their discount strategies.
- Analyse regional performance to identify growth opportunities.
- Monitor profitability alongside sales instead of focusing only on revenue.

## 8. Project Folder Structure

```text
Retail_Sales_Analysis/
│
├── data/
│   ├── Cleaned_Retail_Sales.csv
│   └── Sample_Superstore.csv
│
├── python/
│   └── Retail_Sales_Analysis.ipynb
│
├── sql/
│   └── retail_sales_analysis.sql
│
├── powerbi/
│   └── Retail_Sales_Analysis.pbix
│
├── reports/
│   └── Retail_Sales_Dashboard.pdf
│
└── README.md
```

## 9. Conclusion

This project demonstrates an end-to-end retail data analytics workflow using Python, MySQL, and Power BI.

It converts raw retail data into meaningful business insights through data cleaning, SQL analysis, exploratory data analysis, and interactive visualisation.