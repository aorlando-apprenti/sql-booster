-- schema.sql
-- Source System Schema
--
-- Purpose:
-- Create the operational source table used by the ETL pipeline.
--
-- This table simulates a legacy ticketing system that feeds
-- downstream reporting and CRM-aligned integration processes.

------------------------------------------------------------
-- Drop Existing Source Table
------------------------------------------------------------

IF OBJECT_ID('Tickets', 'U') IS NOT NULL
BEGIN
    DROP TABLE Tickets;
END

------------------------------------------------------------
-- Create Source Table
------------------------------------------------------------

CREATE TABLE Tickets (
    ticketId UNIQUEIDENTIFIER PRIMARY KEY,
    status VARCHAR(20) NULL,
    priority VARCHAR(20) NULL,
    createdDate DATETIME NOT NULL
);

------------------------------------------------------------
-- Optional Performance Indexes
------------------------------------------------------------

CREATE INDEX IX_Tickets_Status
ON Tickets(status);

CREATE INDEX IX_Tickets_CreatedDate
ON Tickets(createdDate);

------------------------------------------------------------
-- Validation: Confirm Table Exists
------------------------------------------------------------

SELECT
    TABLE_NAME,
    TABLE_TYPE
FROM
    INFORMATION_SCHEMA.TABLES
WHERE
    TABLE_NAME = 'Tickets';

------------------------------------------------------------
-- Validation: Confirm Column Definitions
------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM
    INFORMATION_SCHEMA.COLUMNS
WHERE
    TABLE_NAME = 'Tickets'
ORDER BY
    ORDINAL_POSITION;

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- Source table:
-- Tickets
--
-- Column definitions:
-- ticketId    -> unique ticket identifier
-- status      -> ticket workflow status
-- priority    -> ticket urgency level
-- createdDate -> date the ticket was created
--
-- This table serves as the operational source for ETL extraction.