# Assignment 10: Export Table Data to a Flat File with a Text Qualifier

Goal: Export Table Data to a Flat File with a Text Qualifier.

Source
- SQL Server table DE_SsisLab.dbo.Sales_Source_TextQualifier
- Query file: SSIS_Tutorials/data/queries/sales_textqual_select.sql

Destination
- SSIS_Tutorials/data/exports_output/sales_export_text_qualifier.csv
- Expected: SSIS_Tutorials/data/exports_expected/sales_export_text_qualifier.csv

Notes
- Use comma delimiter and double-quote text qualifier. Include header.

Steps
1. Create a new SSIS package.
2. Add the required Connection Managers.
3. Build a Data Flow Task to move data from source to destination.
4. Map columns and configure delimiters or widths.
5. Run the package.

Validation
- Row count = 3 plus header.
