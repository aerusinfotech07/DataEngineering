# Assignment 05: Export Data to Fixed Width with Row Delimiters File

Goal: Export Data to Fixed Width with Row Delimiters File.

Source
- SQL Server table DE_SsisLab.dbo.Sales_Source
- Query file: SSIS_Tutorials/data/queries/sales_source_select.sql

Destination
- SSIS_Tutorials/data/exports_output/sales_export_fixedwidth_rowdelim.txt
- Expected: SSIS_Tutorials/data/exports_expected/sales_export_fixedwidth_rowdelim.txt

Notes
- Use layout and set row delimiter to tilde (~). No header row.

Steps
1. Create a new SSIS package.
2. Add the required Connection Managers.
3. Build a Data Flow Task to move data from source to destination.
4. Map columns and configure delimiters or widths.
5. Run the package.

Validation
- File should contain 8 rows separated by ~.
