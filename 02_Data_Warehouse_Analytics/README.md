# Data Warehouse Analytics

A SQL-based data analytics project focused on exploring a data warehouse, performing Exploratory Data Analysis (EDA), and generating meaningful business insights through analytical SQL queries.

The project primarily uses **PostgreSQL** for database exploration and business analysis. Alternative SQL implementations for MySQL and Microsoft SQL Server are also included to make the project accessible to users working with different database platforms.

---

## Project Overview

The objective of this project is to analyze sales, products, customers, and business performance using structured data warehouse tables.

The repository is organized into three main sections:

1. **Database Setup:** SQL scripts to create the database structure, tables, load the dataset, and create reporting views.
2. **Exploratory Data Analysis (EDA):** Exploring the database, understanding its structure, identifying patterns, and analyzing key business metrics.
3. **SQL Projects:** Performing detailed business analysis using SQL queries to evaluate sales performance, customer behaviour, product performance, and business trends.

---

## Repository Structure

```text
Data_Warehouse_Analytics/
│
├── Database/
│   ├── PostgreSQL/
│   │   └── Database.sql
│   ├── MySQL/
│   │   └── Database.sql
│   └── Microsoft_SQL_Server/
│       └── Database.sql
│
├── EDA/
│   ├── PostgreSQL/
│   ├── MySQL/
│   ├── Microsoft_SQL_Server/
│   └── README.md
│
├── ANALYSIS/
│   ├── PostgreSQL/
│   ├── MySQL/
│   ├── Microsoft_SQL_Server/
│   └── README.md
│
└── README.md
```

---

## 1. Database Setup

The Database section contains complete SQL setup scripts for three database platforms.

Each `Database.sql` file includes:

- Database and schema creation.
- Creation of three data warehouse tables:
  - `gold.customers_dim`
  - `gold.products_dim`
  - `gold.sales_fact`
- Loading of the original dataset into the respective tables.
- Creation of two analytical reporting views:
  - `gold.customer_analysis_report`
  - `gold.product_performance_report`

### Database Platforms

| Database | Script |
|---|---|
| PostgreSQL | `Database/PostgreSQL/Database.sql` |
| MySQL | `Database/MySQL/Database.sql` |
| Microsoft SQL Server | `Database/Microsoft_SQL_Server/Database.sql` |

**Note:** PostgreSQL is the primary implementation used in this project. MySQL and Microsoft SQL Server scripts are alternative dialect adaptations and are not the primary development or testing environments.

---

## 2. Exploratory Data Analysis (EDA)

The EDA section focuses on understanding the data warehouse and exploring business performance through SQL queries.

### Key Areas of Analysis

- Database exploration and understanding table structures.
- Top and bottom-performing products by revenue.
- Top and bottom-performing subcategories by revenue.
- Top and bottom customers based on order activity.
- Country-wise sales performance.
- Top-performing products across different countries.

---

## 3. SQL Analytics Projects

This section contains analytical SQL projects designed to answer business questions and evaluate different aspects of business performance.

### Projects Included

| Project | Analysis |
|---|---|
| Category Sales Contribution | Category-wise revenue and percentage contribution to total sales. |
| Monthly Sales & Customer Trends | Monthly sales, customer activity and month-over-month changes. |
| Product Cost Segmentation | Classification of products into different cost categories. |
| Country Quantity Contribution | Country-wise quantity sold and percentage contribution. |
| Customer Analysis Report | Customer purchase history, activity and spending behaviour. |
| Customer Segmentation Analysis | Classification of customers into different segments. |
| Gender Sales Contribution | Revenue contribution across customer gender segments. |
| Product Performance Report | Product-level sales, customer activity and performance metrics. |
| Cumulative Sales & Moving Average Analysis | Running sales totals and moving average calculations. |
| Yearly Product Sales Analysis | Year-over-year product performance and sales trends. |

---

## 4. Database Platforms

**Primary Database: PostgreSQL**

PostgreSQL is the primary database management system used for developing, executing, and analyzing the SQL queries in this project.

For additional accessibility, alternative SQL versions are also provided:

| Database | Purpose |
|---|---|
| PostgreSQL | Primary development and analysis platform. |
| MySQL | Alternative SQL implementation. |
| Microsoft SQL Server | Alternative SQL implementation. |

**Note:** PostgreSQL is the platform primarily used for this project. MySQL and Microsoft SQL Server scripts are included as alternative implementations for users who prefer those database systems. They are not the primary development or testing environments for this project.

---

## 5. SQL Concepts & Techniques

The project demonstrates the practical application of various SQL concepts.

### SQL Fundamentals
- SELECT, WHERE, GROUP BY and ORDER BY
- DISTINCT and filtering
- Aggregate Functions (SUM, COUNT, AVG)
- CASE Statements

### Intermediate SQL
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Date and Time Functions
- String Functions
- NULL Handling

### Advanced SQL
- Window Functions
- ROW_NUMBER, RANK and DENSE_RANK
- LAG and LEAD
- Running Totals
- Moving Averages
- PARTITION BY
- Percentage Contribution Analysis
- Customer Segmentation
- Year-over-Year Analysis

---

## 6. Tools & Technologies

- **PostgreSQL:** Primary database management system.
- **MySQL:** Alternative query compatibility.
- **Microsoft SQL Server:** Alternative query compatibility.
- **VS Code:** SQL development and query management.

---

## 7. Project Objectives & Learning Outcomes

- Develop practical SQL skills through business-oriented analytical scenarios.
- Explore and understand structured data warehouse datasets.
- Translate business questions into SQL queries.
- Perform customer, product, sales and geographical analysis.
- Apply intermediate and advanced SQL techniques.
- Understand SQL syntax differences across database platforms.
- Develop structured and reusable analytical SQL scripts.

---

## 8. How to Use This Repository

1. Clone or download the repository.
2. Navigate to the `Database` folder.
3. Select your preferred database platform.
4. Open and execute the corresponding `Database.sql` script to create the database structure, load the data, and generate the reporting views.
5. Navigate to the `EDA` or `ANALYSIS` folder.
6. Select your preferred database platform.
7. Open the relevant SQL scripts in your SQL editor.
8. Connect to the database created during the setup process and execute the queries.

**Note:** Run the database setup script only once in a fresh database. The analytical queries depend on the tables and views created during the setup process.

---

## Conclusion

Data Warehouse Analytics is a practical SQL portfolio project demonstrating the application of SQL in data exploration, business analysis, and performance reporting.

With PostgreSQL as the primary development platform and alternative query versions for MySQL and Microsoft SQL Server, the project aims to make analytical SQL scripts accessible to users across different database environments.
