===============================
DDL Script: Creste Bronze Tables
===============================
USE [UkrOfficeSupplies]
GO

--- Bronze layer: raw copy of the source CSV files, loaded as-is (no transformations).

CREATE SCHEMA bronze;
GO

CREATE TABLE bronze.crm_customers (
    CustomerID NVARCHAR(50),
    CustomerName NVARCHAR(100) ,
    Email VARCHAR(250),
    Phone VARCHAR(20),
    City NVARCHAR(50),
    Oblast NVARCHAR(50),
    Country NVARCHAR(50),
    CustomerSegment NVARCHAR(50) 
);

CREATE TABLE bronze.crm_employees (
    EmployeeID VARCHAR(20),
    EmployeeName NVARCHAR(100),
    JobTitle NVARCHAR(100)
);

CREATE TABLE bronze.crm_order_details (
    OrderDetailID VARCHAR(50),
    OrderID VARCHAR(50),
    ProductID NVARCHAR(250) ,
    Quantity INT,
    UnitPrice DECIMAL(12,2)
);


CREATE TABLE bronze.crm_orders (
    OrderID NVARCHAR(50) ,
    CustomerID NVARCHAR(50),
    EmployeeID NVARCHAR(50) ,
    OrderDate DATE,
    Status NVARCHAR(50)
);

CREATE TABLE bronze.erp_transactions (
    TransactionID NVARCHAR(50),
    InvoiceID NVARCHAR(50),
    PaymentDate DATE,
    Amount DECIMAL(12,2),
    Currency CHAR(3),
    Payment_Method NVARCHAR(50)    --- Completed / Failed
);

CREATE TABLE bronze.erp_invoices (
    InvoiceID NVARCHAR(50),
    OrderID NVARCHAR(50),
    InvoiceDate DATE,
    DueDate DATE,
    Amount DECIMAL(12,2),
    Currency CHAR(3),
    InvoiceStatus NVARCHAR(50)
);

CREATE TABLE bronze.erp_products (
    ProductID NVARCHAR(50),
    ProductName NVARCHAR(200),
    Category NVARCHAR(100),
    Brand NVARCHAR(100),
    Description NVARCHAR(200),
    UnitOfMeasure NVARCHAR(20),
    UnitPrice DECIMAL(12,2),
    UnitCost DECIMAL(12,2),
    Currency CHAR(3),
    IsActive VARCHAR(5)    --- kept as text: BIT would reject 'True'/'False'
);
