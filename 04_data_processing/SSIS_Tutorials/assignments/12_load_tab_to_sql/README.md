# Assignment 12: Load Data From Tab Delimiter File to SQL Server

Goal: Load Data From Tab Delimiter File to SQL Server.

Source
- SSIS_Tutorials/data/imports/sales_tab_load.txt

Destination
- SQL table DE_SsisLab.dbo.Sales_Import_Tab

Notes
- Use tab delimiter and column names in the first data row.

Steps
1. Create a new SSIS package.
2. Add the required Connection Managers.
3. Build a Data Flow Task to move data from source to destination.
4. Map columns and configure delimiters or widths.
5. Run the package.

Validation
- SELECT COUNT(*) FROM dbo.Sales_Import_Tab;
