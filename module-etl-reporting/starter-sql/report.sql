-- report.sql
-- ETL Implementation & Reporting Practice
-- Final Reporting Query
--
-- Purpose:
-- Generate the final reporting output from the reporting table
-- after the ETL pipeline has completed successfully.
--
-- Reporting Requirements:
-- - Show ticket counts by standardized status
-- - Show when the report was generated
-- - Order results from highest to lowest count
-- - Support validation against source totals

------------------------------------------------------------
-- Step 1 — Final report output
------------------------------------------------------------

SELECT
    status,
    ticketCount,
    reportGenerated
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE)
ORDER BY ticketCount DESC, status ASC;

------------------------------------------------------------
-- Step 2 — Reporting total validation
------------------------------------------------------------

SELECT
    SUM(ticketCount) AS total_reported_tickets
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE);

------------------------------------------------------------
-- Step 3 — Optional metric checks
------------------------------------------------------------

-- Count number of status categories in the report
SELECT
    COUNT(*) AS total_status_categories
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE);

-- Show highest ticket count status
SELECT TOP 1
    status,
    ticketCount
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE)
ORDER BY ticketCount DESC, status ASC;

------------------------------------------------------------
-- Step 4 — Reporting notes
------------------------------------------------------------

-- Use this script to produce:
-- 1. Final reporting query output
-- 2. Summary metrics
-- 3. Validation of report totals
--
-- The report is only valid if:
-- - ticket counts reconcile with the transformed source data
-- - status values are standardized
-- - the report reflects the current ETL run