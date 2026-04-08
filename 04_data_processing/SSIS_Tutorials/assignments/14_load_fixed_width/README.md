# Assignment 14: Load Fixed Width Flat File Data to SQL Server

Goal: Load Fixed Width Flat File Data to SQL Server.

Source
- SSIS_Tutorials/data/imports/sales_fixedwidth_load.txt

Destination
- SQL table DE_SsisLab.dbo.Sales_Import_Fixed

Notes
- Use layout in data/layouts/fixed_width_layout.md. No header row.

Steps
1. Create a new SSIS package.
2. Add the required Connection Managers.
3. Build a Data Flow Task to move data from source to destination.
4. Map columns and configure delimiters or widths.
5. Run the package.

Validation
- SELECT COUNT(*) FROM dbo.Sales_Import_Fixed;
