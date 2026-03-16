-- validation.sql
-- ETL Implementation & Reporting Practice
-- Validation and TDD Checks
--
-- Purpose:
-- Validate the ETL pipeline before and after load.
-- This script supports test-driven development by defining
-- expected checks for extract, transform, load, and reporting.
--
-- Assumptions:
-- - #TicketTransform exists from transform.sql
-- - TicketStatusSummary has been populated by load.sql
-- - Source table is Tickets

------------------------------------------------------------
-- Section 1 — Extract Validation
------------------------------------------------------------

-- Test 1: Extract record count should be greater than zero
SELECT
    COUNT(*) AS extract_record_count
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE());

-- Test 2: Count NULL status values in extract window
SELECT
    COUNT(*) AS extract_null_status_count
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE())
  AND status IS NULL;

-- Test 3: Count blank status values in extract window
SELECT
    COUNT(*) AS extract_blank_status_count
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE())
  AND LTRIM(RTRIM(COALESCE(status, ''))) = '';

-- Test 4: Detect duplicate ticket IDs in extract window
SELECT
    ticketId,
    COUNT(*) AS duplicate_count
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE())
GROUP BY ticketId
HAVING COUNT(*) > 1;

------------------------------------------------------------
-- Section 2 — Transform Validation
------------------------------------------------------------

-- Test 5: Transform record count should match extract count
SELECT
    (SELECT COUNT(*)
     FROM Tickets
     WHERE createdDate >= DATEADD(DAY, -30, GETDATE())) AS extract_record_count,
    (SELECT COUNT(*)
     FROM #TicketTransform) AS transform_record_count;

-- Test 6: No NULL status values should remain after transform
SELECT
    COUNT(*) AS transform_null_status_count
FROM #TicketTransform
WHERE status IS NULL;

-- Test 7: No blank status values should remain after transform
SELECT
    COUNT(*) AS transform_blank_status_count
FROM #TicketTransform
WHERE LTRIM(RTRIM(COALESCE(status, ''))) = '';

-- Test 8: Review distinct transformed status values
SELECT DISTINCT
    status
FROM #TicketTransform
ORDER BY status;

-- Test 9: Detect duplicate ticket IDs after transform
SELECT
    ticketId,
    COUNT(*) AS duplicate_count
FROM #TicketTransform
GROUP BY ticketId
HAVING COUNT(*) > 1;

-- Test 10: Confirm no future-dated records exist in transform
SELECT
    COUNT(*) AS transform_future_created_date_count
FROM #TicketTransform
WHERE createdDate > GETDATE();

------------------------------------------------------------
-- Section 3 — Load Validation
------------------------------------------------------------

-- Test 11: Validate report rows were created for today's run
SELECT
    COUNT(*) AS today_report_row_count
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE);

-- Test 12: Validate loaded aggregate count matches transform count
SELECT
    (SELECT COUNT(*)
     FROM #TicketTransform) AS transform_record_count,
    (SELECT COALESCE(SUM(ticketCount), 0)
     FROM TicketStatusSummary
     WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE)) AS loaded_record_count;

-- Test 13: No NULL status values should exist in reporting table for today's run
SELECT
    COUNT(*) AS report_null_status_count
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE)
  AND status IS NULL;

-- Test 14: No duplicate status rows should exist for today's run
SELECT
    status,
    COUNT(*) AS duplicate_status_row_count
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE)
GROUP BY status
HAVING COUNT(*) > 1;

------------------------------------------------------------
-- Section 4 — Reporting Validation
------------------------------------------------------------

-- Test 15: Final reporting output
SELECT
    status,
    ticketCount,
    reportGenerated
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE)
ORDER BY ticketCount DESC, status ASC;

-- Test 16: Total reported tickets must reconcile with source extract count
SELECT
    (SELECT COUNT(*)
     FROM Tickets
     WHERE createdDate >= DATEADD(DAY, -30, GETDATE())) AS source_extract_count,
    (SELECT COALESCE(SUM(ticketCount), 0)
     FROM TicketStatusSummary
     WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE)) AS total_reported_tickets;

-- Test 17: Count total number of status categories reported
SELECT
    COUNT(*) AS total_status_categories
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE);

-- Test 18: Highest-volume status category
SELECT TOP 1
    status,
    ticketCount
FROM TicketStatusSummary
WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE)
ORDER BY ticketCount DESC, status ASC;

------------------------------------------------------------
-- Section 5 — Pass / Fail Summary Checks
------------------------------------------------------------

-- Summary Check 1: Transform count should equal extract count
SELECT
    CASE
        WHEN
            (SELECT COUNT(*)
             FROM Tickets
             WHERE createdDate >= DATEADD(DAY, -30, GETDATE()))
            =
            (SELECT COUNT(*)
             FROM #TicketTransform)
        THEN 'PASS'
        ELSE 'FAIL'
    END AS extract_to_transform_count_check;

-- Summary Check 2: Loaded count should equal transform count
SELECT
    CASE
        WHEN
            (SELECT COUNT(*)
             FROM #TicketTransform)
            =
            (SELECT COALESCE(SUM(ticketCount), 0)
             FROM TicketStatusSummary
             WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE))
        THEN 'PASS'
        ELSE 'FAIL'
    END AS transform_to_load_count_check;

-- Summary Check 3: No NULL statuses should remain in transform
SELECT
    CASE
        WHEN
            (SELECT COUNT(*)
             FROM #TicketTransform
             WHERE status IS NULL) = 0
        THEN 'PASS'
        ELSE 'FAIL'
    END AS transform_null_check;

-- Summary Check 4: No NULL statuses should exist in report
SELECT
    CASE
        WHEN
            (SELECT COUNT(*)
             FROM TicketStatusSummary
             WHERE CAST(reportGenerated AS DATE) = CAST(GETDATE() AS DATE)
               AND status IS NULL) = 0
        THEN 'PASS'
        ELSE 'FAIL'
    END AS report_null_check;

------------------------------------------------------------
-- Notes for students
------------------------------------------------------------

-- Use this script to document:
-- 1. Defined test cases
-- 2. Validation query results
-- 3. Before/after comparisons
-- 4. Any bug fixes or pipeline revisions made
--
-- If any count fails to reconcile, or any integrity check fails,
-- the ETL pipeline is incomplete and must be corrected.