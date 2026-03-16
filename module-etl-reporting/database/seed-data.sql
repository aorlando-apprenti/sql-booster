-- seed-data.sql
-- ETL Implementation & Reporting Practice
-- Seed Data for Source System
--
-- Purpose:
-- Populate the Tickets table with sample operational data
-- for ETL extraction, transformation, loading, and reporting.
--
-- This dataset intentionally includes:
-- - clean records
-- - NULL values
-- - inconsistent casing
-- - leading/trailing whitespace
-- - unexpected status values
-- - records outside the 30-day reporting window

------------------------------------------------------------
-- Step 1 — Clear existing source data
------------------------------------------------------------

DELETE FROM Tickets;

------------------------------------------------------------
-- Step 2 — Insert sample ticket records
------------------------------------------------------------

INSERT INTO Tickets (
    ticketId,
    customerId,
    status,
    createdDate,
    updatedDate,
    priority
)
VALUES
-- In reporting window, clean statuses
('11111111-1111-1111-1111-111111111111', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa1', 'OPEN',       DATEADD(DAY, -2,  GETDATE()), DATEADD(DAY, -1,  GETDATE()), 'HIGH'),
('22222222-2222-2222-2222-222222222222', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa2', 'CLOSED',     DATEADD(DAY, -5,  GETDATE()), DATEADD(DAY, -3,  GETDATE()), 'MEDIUM'),
('33333333-3333-3333-3333-333333333333', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa3', 'PENDING',    DATEADD(DAY, -7,  GETDATE()), DATEADD(DAY, -6,  GETDATE()), 'LOW'),

-- In reporting window, inconsistent casing
('44444444-4444-4444-4444-444444444444', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa4', 'open',       DATEADD(DAY, -1,  GETDATE()), DATEADD(HOUR, -6, GETDATE()), 'high'),
('55555555-5555-5555-5555-555555555555', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa5', 'Closed',     DATEADD(DAY, -9,  GETDATE()), DATEADD(DAY, -2,  GETDATE()), 'Medium'),
('66666666-6666-6666-6666-666666666666', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa6', 'pending',    DATEADD(DAY, -12, GETDATE()), DATEADD(DAY, -10, GETDATE()), 'low'),

-- In reporting window, whitespace issues
('77777777-7777-7777-7777-777777777777', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa7', ' OPEN',      DATEADD(DAY, -4,  GETDATE()), DATEADD(DAY, -2,  GETDATE()), ' HIGH '),
('88888888-8888-8888-8888-888888888888', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa8', 'CLOSED ',    DATEADD(DAY, -8,  GETDATE()), DATEADD(DAY, -5,  GETDATE()), ' LOW'),
('99999999-9999-9999-9999-999999999999', 'aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaa9', ' Pending ',  DATEADD(DAY, -14, GETDATE()), DATEADD(DAY, -11, GETDATE()), ' medium '),

-- In reporting window, NULL / blank / unexpected status values
('aaaaaaaa-1111-1111-1111-111111111111', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1', NULL,         DATEADD(DAY, -3,  GETDATE()), DATEADD(DAY, -1,  GETDATE()), 'HIGH'),
('bbbbbbbb-2222-2222-2222-222222222222', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb2', '',           DATEADD(DAY, -6,  GETDATE()), DATEADD(DAY, -4,  GETDATE()), 'MEDIUM'),
('cccccccc-3333-3333-3333-333333333333', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb3', 'ON HOLD',    DATEADD(DAY, -10, GETDATE()), DATEADD(DAY, -9,  GETDATE()), 'LOW'),
('dddddddd-4444-4444-4444-444444444444', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb4', 'resolved',   DATEADD(DAY, -15, GETDATE()), DATEADD(DAY, -13, GETDATE()), NULL),

-- In reporting window, more normal rows for aggregation
('eeeeeeee-5555-5555-5555-555555555555', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb5', 'OPEN',       DATEADD(DAY, -16, GETDATE()), DATEADD(DAY, -15, GETDATE()), 'HIGH'),
('ffffffff-6666-6666-6666-666666666666', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb6', 'OPEN',       DATEADD(DAY, -18, GETDATE()), DATEADD(DAY, -17, GETDATE()), 'MEDIUM'),
('12121212-1212-1212-1212-121212121212', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb7', 'CLOSED',     DATEADD(DAY, -20, GETDATE()), DATEADD(DAY, -19, GETDATE()), 'LOW'),
('13131313-1313-1313-1313-131313131313', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb8', 'PENDING',    DATEADD(DAY, -22, GETDATE()), DATEADD(DAY, -21, GETDATE()), 'HIGH'),
('14141414-1414-1414-1414-141414141414', 'bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb9', 'OPEN',       DATEADD(DAY, -25, GETDATE()), DATEADD(DAY, -23, GETDATE()), 'MEDIUM'),
('15151515-1515-1515-1515-151515151515', 'cccccccc-cccc-cccc-cccc-ccccccccccc1', 'CLOSED',     DATEADD(DAY, -27, GETDATE()), DATEADD(DAY, -24, GETDATE()), 'LOW'),
('16161616-1616-1616-1616-161616161616', 'cccccccc-cccc-cccc-cccc-ccccccccccc2', 'PENDING',    DATEADD(DAY, -29, GETDATE()), DATEADD(DAY, -28, GETDATE()), 'HIGH'),

-- Outside reporting window
('17171717-1717-1717-1717-171717171717', 'cccccccc-cccc-cccc-cccc-ccccccccccc3', 'OPEN',       DATEADD(DAY, -31, GETDATE()), DATEADD(DAY, -30, GETDATE()), 'HIGH'),
('18181818-1818-1818-1818-181818181818', 'cccccccc-cccc-cccc-cccc-ccccccccccc4', 'CLOSED',     DATEADD(DAY, -35, GETDATE()), DATEADD(DAY, -34, GETDATE()), 'MEDIUM'),
('19191919-1919-1919-1919-191919191919', 'cccccccc-cccc-cccc-cccc-ccccccccccc5', NULL,         DATEADD(DAY, -40, GETDATE()), DATEADD(DAY, -39, GETDATE()), 'LOW');

------------------------------------------------------------
-- Step 3 — Verify inserted data
------------------------------------------------------------

SELECT COUNT(*) AS total_ticket_count
FROM Tickets;

SELECT
    COUNT(*) AS reporting_window_count
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE());

------------------------------------------------------------
-- Step 4 — Preview sample data
------------------------------------------------------------

SELECT TOP 25
    ticketId,
    customerId,
    status,
    createdDate,
    updatedDate,
    priority
FROM Tickets
ORDER BY createdDate DESC;

------------------------------------------------------------
-- Step 5 — Distinct raw statuses for transformation practice
------------------------------------------------------------

SELECT DISTINCT
    status
FROM Tickets
ORDER BY status;

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- Expected learning conditions in this seed data:
-- - Some records should be excluded by the 30-day filter
-- - Some statuses require normalization
-- - Some statuses are NULL or blank
-- - Some priorities are inconsistent or NULL
-- - Students must validate and document anomalies before transforming