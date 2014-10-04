/*
 * Banking Operations Analytics Warehouse
 * Project #49 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, OLAP
 * Created: 2014
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'BankingDW')
BEGIN
    ALTER DATABASE BankingDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BankingDW;
END
GO

CREATE DATABASE BankingDW
ON PRIMARY
(
    NAME = 'BankingDW_Data',
    FILENAME = 'C:\SQLData\BankingDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'BankingDW_Log',
    FILENAME = 'C:\SQLData\BankingDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE BankingDW SET RECOVERY SIMPLE;
ALTER DATABASE BankingDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE BankingDW;
GO

PRINT 'Database BankingDW created successfully';
PRINT 'Project: Banking Operations Analytics Warehouse';
PRINT 'Description: Deposits and loan trends analysis';
GO
