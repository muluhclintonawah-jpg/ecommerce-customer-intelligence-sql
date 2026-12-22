# E-commerce Customer Intelligence — SQL Analysis

## Project Overview
An end-to-end SQL analysis of historical e-commerce transactions using SQLite. The project investigates revenue performance, customer purchasing behaviour, product performance and international markets.

The objective is to transform transaction-level data into business insights that support better commercial decisions.

## Tools
- SQLite
- SQL
- Python
- pandas

## Dataset
UCI Online Retail II dataset, containing historical transactions across two periods.

- Cleaned transaction records: 1,007,913
- Source fields include invoice, stock code, product description, quantity, invoice date, price, customer ID and country.
- Revenue is calculated from transaction data.

## SQL Analysis
The project includes queries for:

1. Dataset overview
2. Total revenue and average line revenue
3. Average order value
4. Units sold
5. Monthly revenue trends
6. Country performance
7. Product performance
8. Repeat versus one-time customer segmentation
9. Repeat customer rate
10. Top customers by revenue

## Key Findings

| Metric | Result |
|---|---:|
| Total revenue | 20,476,260.45 |
| Total orders | 40,077 |
| Average order value | 510.92 |
| Identifiable customers | 5,878 |
| Repeat customers | 4,255 |
| One-time customers | 1,623 |
| Repeat customer rate | 72.39% |

Revenue is shown in the dataset's monetary units; no currency is specified.

## Business Value
- Identifies repeat-purchasing behaviour.
- Highlights customers who may benefit from retention campaigns.
- Compares revenue performance across countries.
- Identifies high-revenue products and customers.
- Supports evidence-based commercial decisions.

## Important Limitations
- Some transactions have no identifiable customer ID.
- Customer segmentation uses identifiable customer records only.
- Product costs are not provided, so revenue is not presented as profit.
- The analysis describes historical data and does not predict future performance.

## Project Files
- `ecommerce_customer_analysis.sql` — SQL analysis queries.
- `SQL_Business_Insights.txt` — business findings and interpretation.
- `ecommerce_intelligence.db` — SQLite database generated from the cleaned dataset.

## Reproducibility
The database can be rebuilt from the cleaned CSV using the Python database-building script in the project's Python Analytics folder.


## Author
Muluh Clinton  
Data Analyst | E-commerce Analytics

[GitHub](https://github.com/muluhclintonawah-jpg)  
[Upwork](https://www.upwork.com/freelancers/~0152993132d2e46c29)

## Project Screenshots

### 1. Database Overview
![Database Overview](Screenshots/01_database_overview.png)

### 2. Monthly Revenue Analysis
![Monthly Revenue](Screenshots/02_monthly_revenue.png)

### 3. Customer Retention Analysis
![Customer Retention](Screenshots/03_customer_retention.png)

### 4. Country Performance
![Country Performance](Screenshots/04_country_performance.png)

### 5. Product Performance
![Product Performance](Screenshots/05_product_performance.png)
