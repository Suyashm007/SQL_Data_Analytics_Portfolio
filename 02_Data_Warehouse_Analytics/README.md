# Data Warehouse Analytics

A SQL-based data analytics project focused on exploring a data warehouse, performing Exploratory Data Analysis (EDA), and generating meaningful business insights through analytical SQL queries.

The project primarily uses **PostgreSQL** for database exploration and business analysis. Additional query versions for MySQL and Microsoft SQL Server are included to make the project accessible to users working with different database platforms.

---

## Project Overview

The objective of this project is to analyze sales, products, customers, and business performance using structured data warehouse tables.

The repository is organized into two main sections:

1. **Exploratory Data Analysis (EDA):** Exploring the database, understanding its structure, identifying patterns, and analyzing key business metrics.
2. **SQL Projects:** Performing detailed business analysis using SQL queries to evaluate sales performance, customer behaviour, product performance, and business trends.

---

## Repository Structure

```text
Data_Warehouse_Analytics/
│
├── EDA/
│   ├── PostgreSQL/
│   ├── MySQL/
│   ├── Microsoft_SQL_Server/
│   └── README.md
│
├── SQL_Projects/
│   ├── PostgreSQL/
│   ├── MySQL/
│   ├── Microsoft_SQL_Server/
│   └── README.md
│
└── README.md
```

---

## 1. Exploratory Data Analysis (EDA)

The EDA section focuses on understanding the data warehouse and exploring business performance through SQL queries.

### Key Areas of Analysis

- Database exploration and understanding table structures.
- Top and bottom-performing products by revenue.
- Top and bottom-performing subcategories by revenue.
- Top and bottom customers based on order activity.
- Country-wise sales performance.
- Top-performing products across different countries.

---

## 2. SQL Analytics Projects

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

## 3. Database Platforms

**Primary Database: PostgreSQL**

PostgreSQL is the primary database management system used for developing, executing, and analyzing the SQL queries in this project.

For additional accessibility, alternative SQL versions are also provided:

| Database | Purpose |
|---|---|
| PostgreSQL | Primary development and analysis platform. |
| MySQL | Alternative SQL version for MySQL users. |
| Microsoft SQL Server | Alternative SQL version for SQL Server users. |

**Note:** PostgreSQL is the platform primarily used for this project. MySQL and Microsoft SQL Server scripts are included as alternative implementations for users who prefer those database systems. They are not the primary development or testing environments for this project.

---

## 4. SQL Concepts & Techniques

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

## 5. Tools & Technologies

- **PostgreSQL:** Primary database management system.
- **MySQL:** Alternative query compatibility.
- **Microsoft SQL Server:** Alternative query compatibility.
- **VS Code:** SQL development and query management.

---

## 6. Project Objectives & Learning Outcomes

- Develop practical SQL skills through business-oriented analytical scenarios.
- Explore and understand structured data warehouse datasets.
- Translate business questions into SQL queries.
- Perform customer, product, sales and geographical analysis.
- Apply intermediate and advanced SQL techniques.
- Understand SQL syntax differences across database platforms.
- Develop structured and reusable analytical SQL scripts.

---

## 7. How to Use This Repository

1. Clone or download the repository.
2. Navigate to the EDA or SQL Projects folder.
3. Select your preferred database platform.
4. Open the relevant SQL scripts in your SQL editor.
5. Connect to a database containing the required data warehouse tables.
6. Execute the queries and explore the results.

**Note:** The queries depend on the underlying data warehouse schema and its tables. Ensure the required database and datasets are available before executing the scripts.

---

## Conclusion

Data Warehouse Analytics is a practical SQL portfolio project demonstrating the application of SQL in data exploration, business analysis, and performance reporting.

With PostgreSQL as the primary development platform and alternative query versions for MySQL and Microsoft SQL Server, the project aims to make analytical SQL scripts accessible to users across different database environments.

