# Tata 1mg SQL Analysis — Microsoft SQL Server 2019+

## Setup
1. Open SQL Server Management Studio (SSMS) and connect to your SQL Server instance.
2. Open and execute `00_Database_Setup_SQL_Server.sql`.
3. The script creates `tata1mg_db` if needed, creates all tables, and inserts the supplied sample data.
4. Run the analysis queries in this folder.

SQL Server's `TIMESTAMP` data type means `ROWVERSION`, so date/time columns have been converted to `DATETIME2(0)`. Foreign-key `RESTRICT` actions have been represented as `NO ACTION`.
