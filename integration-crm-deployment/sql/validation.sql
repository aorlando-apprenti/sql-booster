-- validation.sql
-- ETL Validation Script
--
-- Purpose:
-- Verify that the ETL pipeline executed correctly and that
-- data integrity has been preserved across each stage.
--
-- This script checks:
-- - record reconciliation
-- - duplicate detection
-- - null value violations
-- - CRM summary accuracy
-- - status normalization integrity

------------------------------------------------------------
-- Validation 1: Source vs Staging Record Count
------------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM Tickets) AS source_records,
    (SELECT COUNT(*) FROM stg_tickets) AS staging_records;

------------------------------------------------------------
-- Validation 2: Staging vs Transform Record Count
------------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM stg_tickets) AS staging_records,
    (SELECT COUNT(*) FROM trn_tickets) AS transformed_records;

------------------------------------------------------------
-- Validation 3: Transform vs Load Reconciliation
------------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM trn_tickets) AS transformed_records,
    (SELECT COALESCE(SUM(total_cases),0)
     FROM crm_case_status_summary
     WHERE summary_date = CAST(GETDATE() AS DATE)
     AND source_system = 'ETL') AS loaded_records;

------------------------------------------------------------
-- Validation 4: Duplicate Ticket Detection
------------------------------------------------------------

SELECT
    ticketId,
    COUNT(*) AS duplicate_count
FROM
    trn_tickets
GROUP BY
    ticketId
HAVING
    COUNT(*) > 1;

------------------------------------------------------------
-- Validation 5: Null Status Detection
------------------------------------------------------------

SELECT
    COUNT(*) AS null_status_records
FROM
    trn_tickets
WHERE
    status_normalized IS NULL;

------------------------------------------------------------
-- Validation 6: Unknown Status Count
------------------------------------------------------------

SELECT
    COUNT(*) AS unknown_status_records
FROM
    trn_tickets
WHERE
    status_normalized = 'UNKNOWN';

------------------------------------------------------------
-- Validation 7: Normalized Status Distribution
------------------------------------------------------------

SELECT
    status_normalized,
    COUNT(*) AS total
FROM
    trn_tickets
GROUP BY
    status_normalized
ORDER BY
    total DESC;

------------------------------------------------------------
-- Validation 8: CRM Summary Distribution
------------------------------------------------------------

SELECT
    status_code,
    total_cases
FROM
    crm_case_status_summary
WHERE
    summary_date = CAST(GETDATE() AS DATE)
ORDER BY
    total_cases DESC;

------------------------------------------------------------
-- Validation 9: Historical Reporting Check
------------------------------------------------------------

SELECT
    summary_date,
    SUM(total_cases) AS total_cases
FROM
    crm_case_status_summary
GROUP BY
    summary_date
ORDER BY
    summary_date DESC;

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- All validation checks should pass before deployment.

-- Key expectations:
-- 1. Source = Staging record counts
-- 2. Staging = Transform record counts
-- 3. Transform totals = Loaded totals
-- 4. No duplicate ticketId values
-- 5. No null status values
-- 6. CRM summary matches ETL transformation counts

-- If any validation fails, the ETL pipeline must be investigated
-- before proceeding to reporting or deployment.