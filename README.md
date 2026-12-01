<<<<<<< HEAD
# Customer Shopping Behavior Analysis

## Project Overview

This project explores customer shopping behavior using Python, MySQL and Power BI. The goal is to analyze customer demographics, purchasing patterns, product performance and revenue trends to identify meaningful business insights and support data-driven decision-making.

The analysis uses a dataset containing 3,900 customer records and 18 columns.

## Tools and Technologies

- **Python:** Data cleaning, preparation and exploratory data analysis.
- **Pandas & NumPy:** Data manipulation and numerical analysis.
- **Matplotlib & Seaborn:** Data visualization.
- **MySQL:** Data storage, querying and business analysis.
- **Power BI:** Interactive dashboard development.
- **Jupyter Notebook:** Python analysis environment.
- **Git & GitHub:** Version control and project documentation.

## Dataset Overview

The dataset contains 3,900 customer records and 18 attributes, including:

- Customer ID
- Age and gender
- Product purchased and category
- Purchase amount
- Location
- Season
- Review rating
- Subscription status
- Shipping type
- Discount and promotional code usage
- Previous purchases
- Payment method
- Purchase frequency

### Data Preparation

The dataset was inspected and cleaned using Python.

Key preparation steps included:

- Checking the dataset structure and data types.
- Identifying missing values.
- Checking for duplicate records.
- Handling missing review ratings using the median.
- Renaming columns to make them SQL-friendly.
- Exporting the cleaned dataset for MySQL analysis.

## Project Workflow

### 1. Python Data Analysis

Python was used to explore and prepare the dataset.

The analysis included:

- Customer demographics.
- Average customer age.
- Purchase amount statistics.
- Missing value identification.
- Dataset cleaning and preparation.

### 2. MySQL Data Analysis

The cleaned dataset was imported into MySQL for business-focused analysis.

SQL techniques used included:

- SELECT, WHERE and ORDER BY.
- GROUP BY and HAVING.
- Aggregate functions such as COUNT, SUM, AVG, MIN and MAX.
- INNER JOIN and LEFT JOIN.
- Subqueries.
- Common Table Expressions (CTEs).
- CASE statements.
- Window functions including ROW_NUMBER, RANK, DENSE_RANK, LAG and LEAD.

### Business Questions Explored

1. What product categories generate the most revenue?
2. Which locations generate the most revenue?
3. Do subscribers spend more than non-subscribers?
4. Which payment methods are most popular?
5. How do purchasing patterns differ across seasons?
6. How do customer demographics relate to purchasing behavior?

### 3. Power BI Dashboard

Power BI was used to build an interactive dashboard to present the findings.

The dashboard includes four key performance indicators:

- Total Customers
- Total Revenue
- Average Purchase
- Highest Purchase

It also visualizes:

- Revenue by product category.
- Customer distribution by gender.
- Revenue by season.
- Customer distribution by payment method.
- Revenue by subscription status.
- Top 10 locations by revenue.

Interactive slicers allow users to filter the dashboard by season, category, gender and subscription status.

## Key Business Insights

### Product Category Performance

| Category | Total Revenue |
|---|---:|
| Clothing | $104,264 |
| Accessories | $74,200 |
| Footwear | $36,093 |
| Outerwear | $18,524 |

Key findings:

- Clothing generated the highest revenue, contributing approximately 44.7% of total revenue.
- Accessories ranked second in revenue.
- Footwear recorded the highest average purchase amount at $60.26.
- Outerwear generated the lowest revenue.

### Seasonal Shopping Performance

| Season | Total Purchases | Total Revenue |
|---|---:|---:|
| Fall | 975 | $60,018 |
| Spring | 999 | $58,679 |
| Winter | 971 | $58,607 |
| Summer | 955 | $55,777 |

Key findings:

- Fall generated the highest revenue.
- Spring recorded the highest number of purchases.
- Summer generated the lowest revenue.
- Fall also recorded the highest average purchase amount at $61.56.

### Overall Project KPIs

| Metric | Result |
|---|---:|
| Total Customers | 3,900 |
| Total Revenue | $233,081 |
| Average Purchase | $59.76 |
| Highest Purchase | $100 |

## Project Visuals

### MySQL Analysis

![MySQL Revenue Analysis](visuals/mql1.png)

![MySQL Customer Analysis](visuals/mysql2.png)

![MySQL Advanced Analysis](visuals/mysql3.png)

### Power BI Dashboard

![Customer Shopping Behavior Dashboard](visuals/customer_shopping.png)

## Project Structure

```text
customer-shopping-behavior-analysis/
│
├── data/
│   ├── customer_shopping_behavior.csv
│   └── customer_shopping_cleaned.csv
│
├── notebooks/
│   └── customer_analysis.ipynb
│
├── sql/
│   └── customer_shopping_analysis.sql
│
├── powerbi/
│   └── Customer_Shopping_Behavior_Dashboard.pbix
│
├── visuals/
│   ├── mysql_analysis.png
│   ├── mysql_customer_analysis.png
│   ├── mysql_advanced_analysis.png
│   └── powerbi_dashboard.png
│
├── README.md
└── requirements.txt
```

## How to Explore the Project

1. Clone or download this repository.
2. Install the required Python libraries using:

   ```bash
   pip install -r requirements.txt
   ```

3. Open `notebooks/customer_analysis.ipynb` to explore the Python analysis.
4. Import `data/customer_shopping_cleaned.csv` into MySQL.
5. Run the queries in `sql/customer_shopping_analysis.sql`.
6. Open `powerbi/Customer_Shopping_Behavior_Dashboard.pbix` using Power BI Desktop to explore the interactive dashboard.

## Skills Demonstrated

- Data cleaning and preprocessing.
- Exploratory data analysis.
- Python programming for data analytics.
- SQL querying and business analysis.
- Data aggregation and joins.
- Subqueries, CTEs and window functions.
- Data visualization.
- Power BI dashboard development.
- Business insight generation.
- Data storytelling.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from raw dataset preparation and SQL analysis to interactive Power BI visualization.

The findings highlight customer purchasing patterns, product category performance and seasonal revenue trends. These insights can help businesses better understand customer behavior and identify opportunities to improve sales performance.

---

**Project:** Customer Shopping Behavior Analysis  
**Tools:** Python | MySQL | Power BI  
**Focus:** Data Analytics | Business Intelligence | Data Visualization
=======
# Customer-Shopping-Behavior-Analysis
An end to end data analytics project using Python, MySQL and Power BI to analyze customer shopping behavior and generate business insights
>>>>>>> a300f9bf1ed7c05fb82ed847041ab994f4dd5698
