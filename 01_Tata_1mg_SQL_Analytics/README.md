# Tata 1mg – SQL Business Analytics Project

A multi-database SQL analytics project focused on exploring business data and generating insights through practical, business-oriented SQL queries.

This project demonstrates how SQL can be used to analyze delivery performance, revenue, customer savings, product availability, and operational performance across different business dimensions.

The project includes implementations for **PostgreSQL, MySQL, and Microsoft SQL Server**.

---

## Project Overview

| Attribute | Details |
|---|---|
| Project | Tata 1mg SQL Analytics |
| Domain | Healthcare / E-commerce |
| Category | Data Analysis & Business Intelligence |
| Query Language | SQL |
| Database Platforms | PostgreSQL, MySQL, Microsoft SQL Server |
| Analysis Scripts | 8 per database platform |
| Database Setup | Included |

## Database Platforms

The project is organized into three database-specific folders:

- **PostgreSQL** – PostgreSQL database setup and analytical queries.
- **MySQL** – Adapted database setup and analytical queries for MySQL.
- **Microsoft SQL Server** – Adapted database setup and analytical queries for SQL Server.

## Project Structure

```text
Tata-1mg-SQL-Analytics/
│
├── README.md
│
├── PostgreSQL/
│   ├── 00_Database_Setup_PostgreSQL.sql
│   ├── 01_City_Wise_Fever_Cold_Out_of_Stock_Analysis.sql
│   ├── 02_Express_Delivery_Performance_Analysis.sql
│   ├── 03_City_Wise_Fever_Cold_Revenue_Analysis.sql
│   ├── 04_Top_3_Phlebotomists_Per_City.sql
│   ├── 05_Top_10_Cities_By_Order_Volume.sql
│   ├── 06_Weekly_Fever_Panel_Booking_Growth_Analysis.sql
│   ├── 07_Region_Wise_Fever_Cold_Revenue_Analysis.sql
│   └── 08_Category_Wise_Generic_Substitution_Customer_Savings.sql
│
├── MySQL/
│   └── Same structure with MySQL-compatible scripts
│
└── Microsoft_SQL_Server/
    └── Same structure with SQL Server-compatible scripts
```

## Business Analysis & SQL Queries

The project contains eight analytical SQL scripts covering the following business questions:

| No. | Analysis | Business Objective |
|---|---|---|
| 01 | City-wise Fever & Cold Out-of-Stock Analysis | Examine product availability across cities for Fever & Cold categories. |
| 02 | Express Delivery Performance Analysis | Analyze express delivery performance. |
| 03 | City-wise Fever & Cold Revenue Analysis | Compare Fever & Cold revenue across cities. |
| 04 | Top 3 Phlebotomists per City | Identify the top-performing phlebotomists in each city. |
| 05 | Top 10 Cities by Order Volume | Identify cities generating the highest order volumes. |
| 06 | Weekly Fever Panel Booking Growth | Analyze week-over-week Fever Panel booking growth. |
| 07 | Region-wise Fever & Cold Revenue Analysis | Evaluate revenue performance across regions. |
| 08 | Category-wise Generic Substitution Customer Savings | Analyze customer savings generated through generic substitutions. |

## SQL Concepts & Techniques

The analytical scripts demonstrate practical SQL skills, including:

- Data exploration and aggregation
- Filtering and sorting
- GROUP BY and HAVING
- Aggregate functions
- Date and time functions
- Common Table Expressions (CTEs)
- Joins and subqueries
- Window functions
- Ranking and partitioning
- Conditional logic
- Business KPI calculations
- Revenue and order analysis

## How to Run the Project

**Step 1 – Choose a database platform**

Select one of the following folders:

- PostgreSQL
- MySQL
- Microsoft_SQL_Server

**Step 2 – Set up the database**

Run the database setup script first:

- PostgreSQL: `00_Database_Setup_PostgreSQL.sql`
- MySQL: `00_Database_Setup_MySQL.sql`
- SQL Server: `00_Database_Setup_SQL_Server.sql`

**Step 3 – Execute analytical queries**

After the database setup, execute the eight SQL analysis scripts in numerical order, starting from `01` and ending at `08`.

**Step 4 – Explore the results**

Review the query outputs to understand business performance, identify trends, and derive actionable insights.

## Tools & Technologies

- PostgreSQL
- MySQL
- Microsoft SQL Server
- SQL
- pgAdmin
- MySQL Workbench
- SQL Server Management Studio

## Compatibility Note

The original database setup script was PostgreSQL-oriented. The MySQL and Microsoft SQL Server versions have been adapted to their respective SQL dialects.

The adapted scripts have not all been validated through execution on live instances of each database engine. Compatibility should be tested in the target database environment.

## Project Objective

The objective of this project is to demonstrate practical SQL-based business analysis and the ability to work with multiple relational database management systems.

The project emphasizes translating business questions into structured SQL queries and using data to understand business performance.

---

**Created as part of my Data Analytics & Business Intelligence portfolio.**
