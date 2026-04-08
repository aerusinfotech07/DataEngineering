# Assignment 01: Export Data From the Database to an Excel File

Goal: Export Data From the Database to an Excel File.

Source
- SQL Server table DE_SsisLab.dbo.Sales_Source
- Query file: SSIS_Tutorials/data/queries/sales_source_select.sql

Destination
- SSIS_Tutorials/data/exports_output/sales_export_excel.xlsx
- Expected: SSIS_Tutorials/data/excel/sales_export_expected.xlsx

Notes
- Use the Excel template at SSIS_Tutorials/data/excel/sales_export_template.xlsx.

Steps
1. Create a new SSIS package.
2. Add the required Connection Managers.
3. Build a Data Flow Task to move data from source to destination.
4. Map columns and configure delimiters or widths.
5. Run the package.

Validation
- Row count = 8. Compare with expected Excel.
