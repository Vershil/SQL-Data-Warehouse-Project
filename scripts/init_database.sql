
/*
================================================================
Create Database and Schemas
================================================================

Script Purpose:
    This script creates a new database named 'DataWarehouse' after checking if it already exists.
    If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas
    within the database: 'bronze', 'silver', and 'gold'.

WARNING:
    Running this script will drop the entire 'DataWarehouse' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.
*/




USE master;

go

-- Drop recreate the 'DataWarehouse' datbase

IF EXISTS ( SELECT 1 FROM sys.database WHRER name = 'DataWarehouse')
BEGIN
  ALTER Database DataWarehouse SET SINGEL_USER WITH ROLLBACK IMMEDIATE;
END;
GO

-- Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create Schemas

CREATE SCHEMA bronze;
go

CREATE SCHEMA silver;
go

CREATE SCHEMA gold;
go
