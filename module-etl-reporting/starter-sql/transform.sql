-- transform.sql
-- ETL Implementation & Reporting Practice
-- Phase 2: Transform
--
-- Purpose:
-- Clean and standardize extracted ticket data before loading it
-- into the reporting system.
--
-- Requirements:
-- - Handle NULL status values
-- - Trim leading and trailing whitespace
-- - Normalize status values to uppercase
-- - Preserve the reporting window of the last 30 days
-- - Produce a clean transformed dataset for load validation

------------------------------------------------------------
-- Step 1 — Remove old temp table if it exists
------------------------------------------------------------

IF OBJECT_ID('tempdb..#TicketTransform') IS NOT NULL
    DROP TABLE #TicketTransform;

------------------------------------------------------------
-- Step 2 — Transform source data into staging
------------------------------------------------------------

SELECT
    ticketId,
    customerId,
    UPPER(LTRIM(RTRIM(COALESCE(status, 'UNKNOWN')))) AS status,
    createdDate,
    updatedDate,
    UPPER(LTRIM(RTRIM(COALESCE(priority, 'UNSPECIFIED')))) AS priority
INTO #TicketTransform
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE());

------------------------------------------------------------
-- Step 3 — Validate transformed dataset
------------------------------------------------------------

-- Preview transformed data
SELECT TOP 50
    ticketId,
    customerId,
    status,
    createdDate,
    updatedDate,
    priority
FROM #TicketTransform
ORDER BY createdDate DESC;

-- Count transformed records
SELECT
    COUNT(*) AS transform_record_count
FROM #TicketTransform;

-- Confirm no NULL status values remain
SELECT
    COUNT(*) AS null_status_count_after_transform
FROM #TicketTransform
WHERE status IS NULL;

-- Confirm no blank status values remain
SELECT
    COUNT(*) AS blank_status_count_after_transform
FROM #TicketTransform
WHERE LTRIM(RTRIM(COALESCE(status, ''))) = '';

-- Review distinct normalized status values
SELECT DISTINCT
    status
FROM #TicketTransform
ORDER BY status;

------------------------------------------------------------
-- Step 4 — Edge-case checks
------------------------------------------------------------

-- Check for duplicate ticket IDs after transform
SELECT
    ticketId,
    COUNT(*) AS duplicate_count
FROM #TicketTransform
GROUP BY ticketId
HAVING COUNT(*) > 1;

-- Check for records with future created dates
SELECT
    COUNT(*) AS future_created_date_count
FROM #TicketTransform
WHERE createdDate > GETDATE();

------------------------------------------------------------
-- Step 5 — Before / after comparison sample
------------------------------------------------------------

SELECT TOP 20
    t.ticketId,
    t.status AS source_status,
    tt.status AS transformed_status,
    t.priority AS source_priority,
    tt.priority AS transformed_priority
FROM Tickets t
JOIN #TicketTransform tt
    ON t.ticketId = tt.ticketId
ORDER BY t.createdDate DESC;

------------------------------------------------------------
-- Notes for students
------------------------------------------------------------

-- Use this script to document:
-- 1. Transformation rules applied
-- 2. Edge cases handled
-- 3. Before/after examples
-- 4. Validation results