USE master;
GO


IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'SupplyChainWarehouse')
BEGIN
    ALTER DATABASE SupplyChainWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE SupplyChainWarehouse;
END;
GO

CREATE DATABASE SupplyChainWarehouse;
GO

USE SupplyChainWarehouse;
GO

CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO