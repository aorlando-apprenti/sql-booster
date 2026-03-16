-- reset.sql
-- ETL Implementation & Reporting Practice
-- Environment Reset Script
--
-- Purpose:
-- Reset the database environment so students can rerun the ETL pipeline
-- from a clean starting state.
--
-- This script:
-- 1. Removes reporting outputs
-- 2. Removes staging tables
-- 3. Leaves source data intact
--
-- Use this script when:
-- - re-running ETL pipelines
-- - debugging load failures
-- - testing multiple pipeline versions

------------------------------------------------------------
-- Step 1 — Remove reporting data
------------------------------------------------------------

DELETE FROM TicketStatusSummary;

-- Confirm reporting table cleared
SELECT COUNT(*) AS remaining_report_rows
FROM TicketStatusSummary;

------------------------------------------------------------
-- Step 2 — Drop staging tables if they exist
------------------------------------------------------------

IF OBJECT_ID('tempdb..#TicketTransform') IS NOT NULL
    DROP TABLE #TicketTransform;

-- Confirm staging table removed
SELECT
    CASE
        WHEN OBJECT_ID('tempdb..#TicketTransform') IS NULL
        THEN 'Staging table removed'
        ELSE 'Staging table still exists'
    END AS staging_table_status;

------------------------------------------------------------
-- Step 3 — Verify source data still exists
------------------------------------------------------------

SELECT COUNT(*) AS source_ticket_count
FROM Tickets;

------------------------------------------------------------
-- Step 4 — Optional: Reset seed data (if required)
------------------------------------------------------------

-- If you want to fully reset the environment,
-- uncomment the following lines and re-run seed-data.sql.

-- DELETE FROM Tickets;

-- Then reload seed data:
-- RUN seed-data.sql

------------------------------------------------------------
-- Environment status summary
------------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM Tickets) AS source_ticket_count,
    (SELECT COUNT(*) FROM TicketStatusSummary) AS reporting_table_count;

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- This script prepares the environment to rerun:
-- extract.sql
-- transform.sql
-- load.sql
-- report.sql
-- validation.sql
--
-- The ETL workflow should always start from a clean reporting state.