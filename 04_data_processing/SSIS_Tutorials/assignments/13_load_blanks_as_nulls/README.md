# Assignment 13: Load Flat File Blank spaces as SQL Server Nulls

Goal: Load Flat File Blank spaces as SQL Server Nulls.

Source
- SSIS_Tutorials/data/imports/sales_nulls_pipe.txt

Destination
- SQL table DE_SsisLab.dbo.Sales_Import_Nulls

Notes
- Use pipe delimiter. Convert blank or space-only values to NULL using a Derived Column.

Steps
1. Create a new SSIS package.
2. Add the required Connection Managers.
3. Build a Data Flow Task to move data from source to destination.
4. Map columns and configure delimiters or widths.
5. Run the package.

Validation
- SELECT * FROM dbo.Sales_Import_Nulls WHERE UnitPrice IS NULL OR Region IS NULL OR Notes IS NULL;
