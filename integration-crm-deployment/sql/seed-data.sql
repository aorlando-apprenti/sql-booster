-- seed-data.sql
-- Source System Seed Data
--
-- Purpose:
-- Populate the Tickets source table with realistic sample data
-- for ETL extraction, transformation, reporting, and regression testing.
--
-- This dataset intentionally includes:
-- - valid clean records
-- - inconsistent status casing
-- - leading/trailing whitespace
-- - null values
-- - blank values
-- - mixed priorities
-- - records both inside and outside common reporting windows

------------------------------------------------------------
-- Clear Existing Data
------------------------------------------------------------

DELETE FROM Tickets;

------------------------------------------------------------
-- Insert Seed Records
------------------------------------------------------------

INSERT INTO Tickets (
    ticketId,
    status,
    priority,
    createdDate
)
VALUES
-- Clean records
(NEWID(), 'OPEN',    'HIGH',   DATEADD(DAY, -1,  GETDATE())),
(NEWID(), 'CLOSED',  'MEDIUM', DATEADD(DAY, -2,  GETDATE())),
(NEWID(), 'PENDING', 'LOW',    DATEADD(DAY, -3,  GETDATE())),
(NEWID(), 'OPEN',    'HIGH',   DATEADD(DAY, -4,  GETDATE())),
(NEWID(), 'CLOSED',  'LOW',    DATEADD(DAY, -5,  GETDATE())),

-- Mixed casing
(NEWID(), 'open',    'HIGH',   DATEADD(DAY, -6,  GETDATE())),
(NEWID(), 'Closed',  'MEDIUM', DATEADD(DAY, -7,  GETDATE())),
(NEWID(), 'pending', 'LOW',    DATEADD(DAY, -8,  GETDATE())),

-- Whitespace issues
(NEWID(), ' OPEN',    'HIGH',   DATEADD(DAY, -9,  GETDATE())),
(NEWID(), 'CLOSED ',  'MEDIUM', DATEADD(DAY, -10, GETDATE())),
(NEWID(), ' Pending ','LOW',    DATEADD(DAY, -11, GETDATE())),

-- Null / blank values
(NEWID(), NULL,      'HIGH',   DATEADD(DAY, -12, GETDATE())),
(NEWID(), '',        'LOW',    DATEADD(DAY, -13, GETDATE())),
(NEWID(), ' ',       'MEDIUM', DATEADD(DAY, -14, GETDATE())),

-- Additional valid records for aggregation
(NEWID(), 'OPEN',    'HIGH',   DATEADD(DAY, -15, GETDATE())),
(NEWID(), 'OPEN',    'MEDIUM', DATEADD(DAY, -16, GETDATE())),
(NEWID(), 'CLOSED',  'LOW',    DATEADD(DAY, -17, GETDATE())),
(NEWID(), 'PENDING', 'MEDIUM', DATEADD(DAY, -18, GETDATE())),
(NEWID(), 'OPEN',    'HIGH',   DATEADD(DAY, -19, GETDATE())),
(NEWID(), 'CLOSED',  'HIGH',   DATEADD(DAY, -20, GETDATE())),

-- Records outside a tighter reporting window but still useful
(NEWID(), 'OPEN',    'LOW',    DATEADD(DAY, -35, GETDATE())),
(NEWID(), 'CLOSED',  'MEDIUM', DATEADD(DAY, -45, GETDATE())),
(NEWID(), 'PENDING', 'HIGH',   DATEADD(DAY, -60, GETDATE())),

-- More clean records
(NEWID(), 'OPEN',    'MEDIUM', DATEADD(DAY, -21, GETDATE())),
(NEWID(), 'PENDING', 'HIGH',   DATEADD(DAY, -22, GETDATE())),
(NEWID(), 'CLOSED',  'LOW',    DATEADD(DAY, -23, GETDATE())),
(NEWID(), 'OPEN',    'HIGH',   DATEADD(DAY, -24, GETDATE())),
(NEWID(), 'PENDING', 'MEDIUM', DATEADD(DAY, -25, GETDATE())),
(NEWID(), 'CLOSED',  'HIGH',   DATEADD(DAY, -26, GETDATE())),
(NEWID(), 'OPEN',    'LOW',    DATEADD(DAY, -27, GETDATE())),
(NEWID(), 'OPEN',    'MEDIUM', DATEADD(DAY, -28, GETDATE())),
(NEWID(), 'CLOSED',  'LOW',    DATEADD(DAY, -29, GETDATE())),
(NEWID(), 'PENDING', 'HIGH',   DATEADD(DAY, -30, GETDATE()));

------------------------------------------------------------
-- Validation: Total Record Count
------------------------------------------------------------

SELECT
    COUNT(*) AS total_ticket_records
FROM
    Tickets;

------------------------------------------------------------
-- Validation: Distinct Raw Status Values
------------------------------------------------------------

SELECT DISTINCT
    status
FROM
    Tickets
ORDER BY
    status;

------------------------------------------------------------
-- Validation: Status Distribution
------------------------------------------------------------

SELECT
    status,
    COUNT(*) AS total
FROM
    Tickets
GROUP BY
    status
ORDER BY
    total DESC;

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- This seed data is designed to support:
-- - extract filtering
-- - transformation cleanup
-- - reporting aggregation
-- - regression validation
-- - CRM integration testing
--
-- Students should not assume source cleanliness.
-- Source anomalies must be detected and handled during transform.sql.