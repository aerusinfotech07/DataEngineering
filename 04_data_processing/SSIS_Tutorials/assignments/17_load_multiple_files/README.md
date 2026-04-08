# Assignment 17: Load Multiple Flat Files to SQL

Goal: Load Multiple Flat Files to SQL.

Source
- SSIS_Tutorials/data/imports/multi_files

Destination
- SQL table DE_SsisLab.dbo.Sales_Import_Multi

Notes
- Use Foreach Loop Container over all files in the folder.

Steps
1. Create a new SSIS package.
2. Add the required Connection Managers.
3. Build a Data Flow Task to move data from source to destination.
4. Map columns and configure delimiters or widths.
5. Run the package.

Validation
- SELECT COUNT(*) FROM dbo.Sales_Import_Multi;
