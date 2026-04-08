# Assignment 08: Export Table Data to Semicolon Delimiter Text File

Goal: Export Table Data to Semicolon Delimiter Text File.

Source
- SQL Server table DE_SsisLab.dbo.Sales_Source
- Query file: SSIS_Tutorials/data/queries/sales_source_select.sql

Destination
- SSIS_Tutorials/data/exports_output/sales_export_semicolon.txt
- Expected: SSIS_Tutorials/data/exports_expected/sales_export_semicolon.txt

Notes
- Use semicolon delimiter and include a header row.

Steps
1. Create a new SSIS package.
2. Add the required Connection Managers.
3. Build a Data Flow Task to move data from source to destination.
4. Map columns and configure delimiters or widths.
5. Run the package.

Validation
- Row count = 8 plus header.
