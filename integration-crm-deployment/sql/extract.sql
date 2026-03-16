-- extract.sql
-- ETL Stage: Extract
--
-- Purpose:
-- Extract relevant records from the source system and load them
-- into a staging table for transformation.
--
-- This stage should not modify data. It only copies and filters it.

------------------------------------------------------------
-- Create Staging Table (if it does not exist)
------------------------------------------------------------

IF OBJECT_ID('stg_tickets', 'U') IS NULL
BEGIN
    CREATE TABLE stg_tickets (
        ticketId UNIQUEIDENTIFIER PRIMARY KEY,
        status VARCHAR(20),
        priority VARCHAR(20),
        createdDate DATETIME
    );
END

------------------------------------------------------------
-- Clear Staging Table
------------------------------------------------------------

TRUNCATE TABLE stg_tickets;

------------------------------------------------------------
-- Extract Data from Source System
------------------------------------------------------------

INSERT INTO stg_tickets (
    ticketId,
    status,
    priority,
    createdDate
)
SELECT
    ticketId,
    status,
    priority,
    createdDate
FROM
    Tickets
WHERE
    createdDate >= DATEADD(DAY, -90, GETDATE());

------------------------------------------------------------
-- Validation: Record Count
------------------------------------------------------------

SELECT
    COUNT(*) AS extracted_records
FROM
    stg_tickets;

------------------------------------------------------------
-- Validation: Status Distribution
------------------------------------------------------------

SELECT
    status,
    COUNT(*) AS total
FROM
    stg_tickets
GROUP BY
    status
ORDER BY
    total DESC;

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- This stage copies source data into a staging environment.
-- No transformations should occur here.
-- Data integrity checks should confirm that extraction
-- captured the expected records from the source system.