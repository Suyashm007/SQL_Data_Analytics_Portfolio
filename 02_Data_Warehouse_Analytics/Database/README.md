# Data Warehouse Analytics — Complete Setup

This project contains complete database setup scripts for PostgreSQL, MySQL, and Microsoft SQL Server.

Each `Database` file includes:
1. Gold schema and three table definitions.
2. All source data (18,484 customers, 295 products, 60,398 sales records).
3. Two reporting views: `customer_analysis_report` and `product_performance_report`.

## Choose your database engine

- PostgreSQL: `PostgreSQL/Database`
- MySQL: `MySQL/Database`
- Microsoft SQL Server: `Microsoft_SQL_Server/Database`

## Important

- Run the script in a fresh/empty database. Do not execute it repeatedly, as the tables have no primary/unique constraints and repeated inserts will duplicate rows.
- PostgreSQL table definitions preserve the schema metadata supplied for the user's existing database.
- MySQL and SQL Server scripts are dialect adaptations. Their date calculations and text formatting are adapted to each engine; validate them on the target server version before production use.
- CSV source files are retained in the `Data/` folder for transparency and reproducibility.

