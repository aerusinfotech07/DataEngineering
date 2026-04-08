# Assignment 16: Load Ragged Right Fixed Width File to SQL

Goal: Load Ragged Right Fixed Width File to SQL.

Source
- SSIS_Tutorials/data/imports/sales_ragged_load.txt

Destination
- SQL table DE_SsisLab.dbo.Sales_Import_Ragged

Notes
- Use fixed width for first columns and ragged right for Notes.

Steps
1. Create a new SSIS package.
2. Add the required Connection Managers.
3. Build a Data Flow Task to move data from source to destination.
4. Map columns and configure delimiters or widths.
5. Run the package.

Validation
- SELECT COUNT(*) FROM dbo.Sales_Import_Ragged;
