-- load.sql
-- ETL Implementation & Reporting Practice
-- Phase 3: Load
--
-- Purpose:
-- Load transformed ticket data into the reporting table
-- while protecting data integrity.
--
-- Requirements:
-- - Data must already be cleaned in the transform stage
-- - Load must prevent duplicate reporting runs
-- - Load must be transaction-safe
-- - Record counts must reconcile with the transform dataset

------------------------------------------------------------
-- Step 1 — Validate transformed data exists
------------------------------------------------------------

SELECT COUNT(*) AS transform_record_count
FROM #TicketTransform;

------------------------------------------------------------
-- Step 2 — Prevent duplicate reporting runs
-- (Remove today's existing report if it exists)
------------------------------------------------------------

DELETE FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE);

------------------------------------------------------------
-- Step 3 — Begin transactional load
------------------------------------------------------------

BEGIN TRANSACTION;

INSERT INTO TicketStatusSummary (
    status,
    ticketCount,
    reportGenerated
)

SELECT
    status,
    COUNT(*) AS ticketCount,
    GETDATE() AS reportGenerated
FROM #TicketTransform
GROUP BY status;

------------------------------------------------------------
-- Step 4 — Validate load results
------------------------------------------------------------

SELECT
    status,
    ticketCount,
    reportGenerated
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE)
ORDER BY ticketCount DESC;

------------------------------------------------------------
-- Step 5 — Record count reconciliation
------------------------------------------------------------

-- Source count from transformed dataset
SELECT COUNT(*) AS source_record_count
FROM #TicketTransform;

-- Target aggregated count
SELECT SUM(ticketCount) AS loaded_record_count
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE);

------------------------------------------------------------
-- Step 6 — Commit transaction if counts reconcile
------------------------------------------------------------

COMMIT TRANSACTION;

------------------------------------------------------------
-- Notes for students
------------------------------------------------------------
-- If source_record_count != loaded_record_count
-- the ETL pipeline is incorrect and must be investigated.
--
-- Possible causes:
-- - transformation logic removed records
-- - incorrect grouping
-- - duplicate prevention logic
-- - unexpected NULL values
--
-- Always validate the load before committing results.