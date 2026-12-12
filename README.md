# Indian E-Commerce Sales & Customer Analytics Using SQL

## Project Overview

This project analyzes an Indian e-commerce business dataset using PostgreSQL to identify trends and generate actionable business insights.

The analysis covers sales performance, customer purchasing behaviour, product profitability, marketing effectiveness, payment trends, shipping performance, product returns, and customer satisfaction.

The project includes **50 business-driven SQL questions** designed to explore key business metrics and support data-driven decision-making.

## Dataset

- **Dataset:** Indian E-Commerce Sales Dataset
- **Geographical Context:** India
- **Period:** 2023–2025
- **Format:** CSV
- **Database:** PostgreSQL

### Database Schema

The project uses nine relational tables:

1. `customers`
2. `orders`
3. `order_items`
4. `products`
5. `payments`
6. `shipments`
7. `returns`
8. `marketing_campaigns`
9. `customer_reviews`

## Tools & Technologies

- PostgreSQL
- SQL
- pgAdmin 4
- GitHub

## Project Objectives

1. Analyze overall sales and revenue performance.
2. Identify top-performing products, brands, and categories.
3. Understand customer purchasing behaviour and segmentation.
4. Analyze customer lifetime value and repeat purchase patterns.
5. Evaluate marketing campaign performance and ROI.
6. Examine product returns and return reasons.
7. Analyze shipping efficiency and delivery delays.
8. Evaluate payment methods and transaction success rates.
9. Understand customer reviews and product satisfaction.
10. Generate actionable business insights through SQL analysis.

## SQL Concepts Used

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK() and DENSE_RANK()
- LAG() and NTILE()
- CASE WHEN
- Date and String Functions
- NULL Handling
- FILTER Clause
- COALESCE and NULLIF

## Business Analysis

The project contains 50 business questions across the following areas:

| Analysis Area | Focus |
|---|---|
| Sales Analysis | Revenue trends, order distribution, and geographical performance |
| Product Analysis | Best-selling products, profitability, and inventory |
| Customer Analysis | Customer segments, lifetime value, and RFM analysis |
| Marketing Analysis | Campaign revenue, ROI, and acquisition performance |
| Returns Analysis | Return patterns and return reasons |
| Shipping Analysis | Delivery performance and shipment delays |
| Payment Analysis | Payment methods, failures, and successful collections |
| Customer Reviews | Product ratings and customer sentiment |

## Key Business Findings

Selected findings from the SQL analysis:

- **Customer Retention:** Repeat purchase rate was approximately 82.87%.
- **Shipping Performance:** Next-Day shipping had the lowest observed delay percentage at 10.60%.
- **Shipping Delays:** Same-Day shipping had a delay percentage of 56.40%.
- **Returns Analysis:** Size-related issues represented the largest return reason, accounting for 18.23% of recorded returns.
- **Payment Analysis:** Cardless EMI had the highest payment failure percentage at 7.77%.
- **Marketing Performance:** The highest campaign ROI in the exported results was 677.44%.
- **Product Performance:** The highest-revenue product in the selected product results was Chaudhry, Advanced Smartwatche.

## Selected SQL Query Results

Eight selected query outputs are available in the `results/` folder:

| File | Analysis |
|---|---|
| `sales_performance.csv` | Sales and revenue performance |
| `product_performance.csv` | Product performance |
| `customer_segmentation.csv` | RFM customer segmentation |
| `customer_retention.csv` | Repeat purchase analysis |
| `shipping_performance.csv` | Shipping delay analysis |
| `payment_analysis.csv` | Payment method performance |
| `returns_analysis.csv` | Return reason analysis |
| `marketing_performance.csv` | Campaign revenue and ROI |

## Business Recommendations

Based on the selected findings:

1. Investigate size-related product returns and improve product size information.
2. Review delivery operations for shipping methods with higher delay percentages.
3. Investigate payment failure patterns, particularly for Cardless EMI.
4. Use customer segmentation to develop targeted retention campaigns.
5. Evaluate marketing campaigns using both revenue generated and ROI before allocating future budgets.

## Project Structure

```text
ecommerce-sql-analysis/
│
├── data/
│   └── Dataset CSV files
│
├── sql/
│   └── ecommerce_analysis.sql
│
├── results/
│   ├── sales_performance.csv
│   ├── product_performance.csv
│   ├── customer_segmentation.csv
│   ├── customer_retention.csv
│   ├── shipping_performance.csv
│   ├── payment_analysis.csv
│   ├── returns_analysis.csv
│   └── marketing_performance.csv
│
├── screenshots/
│
└── README.md
```

## How to Run the Project

1. Install PostgreSQL and open pgAdmin 4.
2. Create a database for the project.
3. Import the dataset CSV files into their respective tables.
4. Open `sql/ecommerce_analysis.sql`.
5. Execute the SQL queries to explore the business questions.
6. Review the selected exported results in the `results/` folder.

## Author

**Ravi Teja**

GitHub: https://github.com/RaviTejaG45
LinkedIn: [https://www.linkedin.com/in/ravi-teja45/](https://www.linkedin.com/in/ravi-teja45/)
