=========================================
Stored Procedure: Load Bronze Layer (Sourse>> Bronze)
==========================================
Script Purpose: 
  This Stored Procedure loads data into bronze schema from CSV files.
  Truncates tables before loading data.
  This SP does not return any values.
  
 Usage : EXEC bronze.load_bronze
================================================  

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN 
    DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
    BEGIN TRY
    SET  @batch_start_time = GETDATE();
        PRINT '==============================================';
        PRINT 'Loading Bronze Layer';
        PRINT '==============================================';
    
        PRINT '----------------------------------------------';
        PRINT 'Loading CRM Tables';
        PRINT '----------------------------------------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_customers';
        TRUNCATE TABLE bronze.crm_customers;

        PRINT '>> Inserting Data Into Table: bronze.crm_customers';
        BULK INSERT bronze.crm_customers
        FROM 'C:\Users\study\Office_Supply_Analytics_Dataset\CRM_Customers.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>>Load Duration:' + CAST (DATEDIFF (second, @start_time, @end_time) AS nvarchar) + 'seconds';
        PRINT '-----------------------------------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_employees';
        TRUNCATE TABLE bronze.crm_employees;

        PRINT '>> Inserting Data Into Table: bronze.crm_employees';
        BULK INSERT bronze.crm_employees
        FROM 'C:\Users\study\Office_Supply_Analytics_Dataset\CRM_Employees.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>>Load Duration:' + CAST (DATEDIFF (second, @start_time, @end_time) AS nvarchar) + 'seconds';
        PRINT '-----------------------------------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_order_details';
        TRUNCATE TABLE bronze.crm_order_details;

        PRINT '>> Inserting Data Into Table: bronze.crm_order_details';
        BULK INSERT bronze.crm_order_details
        FROM 'C:\Users\study\Office_Supply_Analytics_Dataset\CRM_OrderDetails.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>>Load Duration:' + CAST (DATEDIFF (second, @start_time, @end_time) AS nvarchar) + 'seconds';
        PRINT '-----------------------------------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_orders';
        TRUNCATE TABLE bronze.crm_orders;

        PRINT '>> Inserting Data Into Table: bronze.crm_orders';
        BULK INSERT bronze.crm_orders
        FROM 'C:\Users\study\Office_Supply_Analytics_Dataset\CRM_Orders.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>>Load Duration:' + CAST (DATEDIFF (second, @start_time, @end_time) AS nvarchar) + 'seconds';
        PRINT '-----------------------------------------------';

        PRINT '----------------------------------------------';
        PRINT 'Loading ERP Tables';
        PRINT '----------------------------------------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_transactions';
        TRUNCATE TABLE bronze.erp_transactions;

        PRINT '>> Inserting Data Into Table: bronze.erp_transactions';
        BULK INSERT bronze.erp_transactions
        FROM 'C:\Users\study\Office_Supply_Analytics_Dataset\Bank_Transactions.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>>Load Duration:' + CAST (DATEDIFF (second, @start_time, @end_time) AS nvarchar) + 'seconds';
        PRINT '-----------------------------------------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_invoices';
        TRUNCATE TABLE bronze.erp_invoices;

        PRINT '>> Inserting Data Into Table: bronze.erp_invoices';
        BULK INSERT bronze.erp_invoices
        FROM 'C:\Users\study\Office_Supply_Analytics_Dataset\Invoices.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>>Load Duration:' + CAST (DATEDIFF (second, @start_time, @end_time) AS nvarchar) + 'seconds';
        PRINT '-----------------------------------------------';

        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_products';
        TRUNCATE TABLE bronze.erp_products;

        PRINT '>> Inserting Data Into Table: bronze.erp_products';
        BULK INSERT bronze.erp_products
        FROM 'C:\Users\study\Office_Supply_Analytics_Dataset\Products.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>>Load Duration:' + CAST (DATEDIFF (second, @start_time, @end_time) AS nvarchar) + 'seconds';
        PRINT '-----------------------------------------------';
       
        SET @batch_end_time = GETDATE();
        PRINT '================================================';
        PRINT' Loading Bronze Layer is Completed';
        PRINT '--Total Load Duration:' + CAST (DATEDIFF (second, @batch_start_time, @batch_end_time) AS NVARCHAR) + 'seconds';
        PRINT '=================================================';
    END TRY
    BEGIN CATCH
    PRINT '================================================';
    PRINT 'Error occured during loading Bronze Layer';
    PRINT 'Error Message' + ERROR_MESSAGE ();
    PRINT 'Error Message' + CAST(ERROR_NUMBER () AS NVARCHAR);
    PRINT 'Error Message' + CAST(ERROR_LINE () AS NVARCHAR);
    PRINT '================================================';
    END CATCH
END
