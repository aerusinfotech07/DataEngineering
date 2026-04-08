# Assignment 15: Load Fixed Width With Row Delimiter File to SQL

Goal: Load Fixed Width With Row Delimiter File to SQL.

Source
- SSIS_Tutorials/data/imports/sales_fixedwidth_rowdelim_load.txt

Destination
- SQL table DE_SsisLab.dbo.Sales_Import_Fixed_RowDelim

Notes
- Use layout and set row delimiter to tilde (~). No header row.

Steps
1. Create a new SSIS package.
2. Add the required Connection Managers.
3. Build a Data Flow Task to move data from source to destination.
4. Map columns and configure delimiters or widths.
5. Run the package.

Validation
- SELECT COUNT(*) FROM dbo.Sales_Import_Fixed_RowDelim;
