USE DE_SsisLab;
GO

IF OBJECT_ID('dbo.Sales_Source','U') IS NOT NULL DROP TABLE dbo.Sales_Source;
CREATE TABLE dbo.Sales_Source (
    SaleID INT NOT NULL,
    SaleDate DATE NOT NULL,
    CustomerName VARCHAR(50) NOT NULL,
    ProductName VARCHAR(50) NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    Region VARCHAR(20) NOT NULL,
    Notes VARCHAR(100) NULL
);

IF OBJECT_ID('dbo.Sales_Source_TextQualifier','U') IS NOT NULL DROP TABLE dbo.Sales_Source_TextQualifier;
CREATE TABLE dbo.Sales_Source_TextQualifier (
    SaleID INT NOT NULL,
    SaleDate DATE NOT NULL,
    CustomerName VARCHAR(50) NOT NULL,
    ProductName VARCHAR(50) NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    Region VARCHAR(20) NOT NULL,
    Notes VARCHAR(100) NULL
);

IF OBJECT_ID('dbo.Sales_Import_Pipe','U') IS NOT NULL DROP TABLE dbo.Sales_Import_Pipe;
CREATE TABLE dbo.Sales_Import_Pipe (
    SaleID INT NULL,
    SaleDate DATE NULL,
    CustomerName VARCHAR(50) NULL,
    ProductName VARCHAR(50) NULL,
    Quantity INT NULL,
    UnitPrice DECIMAL(10,2) NULL,
    Region VARCHAR(20) NULL,
    Notes VARCHAR(100) NULL
);

IF OBJECT_ID('dbo.Sales_Import_Tab','U') IS NOT NULL DROP TABLE dbo.Sales_Import_Tab;
CREATE TABLE dbo.Sales_Import_Tab (
    SaleID INT NULL,
    SaleDate DATE NULL,
    CustomerName VARCHAR(50) NULL,
    ProductName VARCHAR(50) NULL,
    Quantity INT NULL,
    UnitPrice DECIMAL(10,2) NULL,
    Region VARCHAR(20) NULL,
    Notes VARCHAR(100) NULL
);

IF OBJECT_ID('dbo.Sales_Import_Nulls','U') IS NOT NULL DROP TABLE dbo.Sales_Import_Nulls;
CREATE TABLE dbo.Sales_Import_Nulls (
    SaleID INT NULL,
    SaleDate DATE NULL,
    CustomerName VARCHAR(50) NULL,
    ProductName VARCHAR(50) NULL,
    Quantity INT NULL,
    UnitPrice DECIMAL(10,2) NULL,
    Region VARCHAR(20) NULL,
    Notes VARCHAR(100) NULL
);

IF OBJECT_ID('dbo.Sales_Import_Fixed','U') IS NOT NULL DROP TABLE dbo.Sales_Import_Fixed;
CREATE TABLE dbo.Sales_Import_Fixed (
    SaleID INT NULL,
    SaleDate DATE NULL,
    CustomerName VARCHAR(50) NULL,
    ProductName VARCHAR(50) NULL,
    Quantity INT NULL,
    UnitPrice DECIMAL(10,2) NULL,
    Region VARCHAR(20) NULL,
    Notes VARCHAR(100) NULL
);

IF OBJECT_ID('dbo.Sales_Import_Fixed_RowDelim','U') IS NOT NULL DROP TABLE dbo.Sales_Import_Fixed_RowDelim;
CREATE TABLE dbo.Sales_Import_Fixed_RowDelim (
    SaleID INT NULL,
    SaleDate DATE NULL,
    CustomerName VARCHAR(50) NULL,
    ProductName VARCHAR(50) NULL,
    Quantity INT NULL,
    UnitPrice DECIMAL(10,2) NULL,
    Region VARCHAR(20) NULL,
    Notes VARCHAR(100) NULL
);

IF OBJECT_ID('dbo.Sales_Import_Ragged','U') IS NOT NULL DROP TABLE dbo.Sales_Import_Ragged;
CREATE TABLE dbo.Sales_Import_Ragged (
    SaleID INT NULL,
    SaleDate DATE NULL,
    CustomerName VARCHAR(50) NULL,
    ProductName VARCHAR(50) NULL,
    Quantity INT NULL,
    UnitPrice DECIMAL(10,2) NULL,
    Region VARCHAR(20) NULL,
    Notes VARCHAR(100) NULL
);

IF OBJECT_ID('dbo.Sales_Import_Multi','U') IS NOT NULL DROP TABLE dbo.Sales_Import_Multi;
CREATE TABLE dbo.Sales_Import_Multi (
    SaleID INT NULL,
    SaleDate DATE NULL,
    CustomerName VARCHAR(50) NULL,
    ProductName VARCHAR(50) NULL,
    Quantity INT NULL,
    UnitPrice DECIMAL(10,2) NULL,
    Region VARCHAR(20) NULL,
    Notes VARCHAR(100) NULL
);
GO