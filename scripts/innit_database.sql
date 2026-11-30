-- Create Database 'DataWarehouse'

=========================================
  Create Database and Schemas
  =======================================
  Script Purpose:
    This script creates a new database named 'DataWarehouse' after checking if it already exists.
    If the database exists, it is dropped and recreated. Aditionally, the script sets up three schemas within the database: 'Bronze', 'Silver', and 'Gold'.

  Warning:
    Running this script wil drop the entire 'DataWarehouse' database if it exists. 
    All data in the database will be permanently deleted. Proceed with caustion and ensure you have proper backups before running this script.

  */
  
USE master;
go

--Drop and recreate the 'DataWarehouse' database
If exists (select 1 from sys.databases where name = 'DataWarehouse')
Begin
	Alter database DataWarehouse SET single_user with rollback immediate;
	drop database DataWarehouse;
End;

GO

-- Create the 'DataWarehouse' database
Create Database DataWarehouse;
GO

Use DataWarehouse;
GO

--Create Schemas
Create schema Bronze;
Go

Create schema Silver;
go

Create schema Gold;
GO
