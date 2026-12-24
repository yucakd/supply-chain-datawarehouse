
/*
===============================================================================
Load Script: Load Bronze Table 
===============================================================================
Change the file path to your own machine. 
CODEPAGE 1252 because the CSV is ISO-8859-1. 
===============================================================================
*/

USE SupplyChainWarehouse;
GO

-- Empty the table before loading 
TRUNCATE TABLE bronze.supply_chain;
GO

BULK INSERT bronze.supply_chain
FROM 'C:\Users\dogukan\OneDrive\Masaüstü\DY\PROJELER\SupplyChainWarehouse\datasets\DataCoSupplyChainDataset.csv'
WITH (
    FIRSTROW = 2,            -- skip header 
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',  -- CSV uses CRLF 
    CODEPAGE = '1252',
    TABLOCK
);
GO

-- Row count check, expected 180519 
SELECT COUNT(*) AS row_count FROM bronze.supply_chain;
GO