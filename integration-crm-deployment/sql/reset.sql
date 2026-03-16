-- reset.sql
-- Environment Reset Script
--
-- Purpose:
-- Return the repository database environment to a clean state
-- so students can rerun the ETL, CRM integration, and reporting workflow.
--
-- This script:
-- - clears staging and transformed data
-- - clears ETL-generated reporting summaries
-- - preserves source schema definitions
-- - preserves CRM schema definitions
-- - leaves the environment ready for reseeding if needed

------------------------------------------------------------
-- Clear ETL Reporting Output
------------------------------------------------------------

IF OBJECT_ID('crm_case_status_summary', 'U') IS NOT NULL
BEGIN
    DELETE FROM crm_case_status_summary
    WHERE source_system = 'ETL';
END

------------------------------------------------------------
-- Clear Transform Table
------------------------------------------------------------

IF OBJECT_ID('trn_tickets', 'U') IS NOT NULL
BEGIN
    DROP TABLE trn_tickets;
END

------------------------------------------------------------
-- Clear Staging Table
------------------------------------------------------------

IF OBJECT_ID('stg_tickets', 'U') IS NOT NULL
BEGIN
    DROP TABLE stg_tickets;
END

------------------------------------------------------------
-- Optional: Clear Source and CRM Data
-- Uncomment if a full environment reset is required
------------------------------------------------------------

-- IF OBJECT_ID('crm_case', 'U') IS NOT NULL
-- BEGIN
--     DELETE FROM crm_case;
-- END

-- IF OBJECT_ID('crm_customer', 'U') IS NOT NULL
-- BEGIN
--     DELETE FROM crm_customer;
-- END

-- IF OBJECT_ID('Tickets', 'U') IS NOT NULL
-- BEGIN
--     DELETE FROM Tickets;
-- END

------------------------------------------------------------
-- Validation: Confirm Reset State
------------------------------------------------------------

SELECT
    CASE
        WHEN OBJECT_ID('stg_tickets', 'U') IS NULL THEN 'REMOVED'
        ELSE 'STILL EXISTS'
    END AS staging_table_status,
    CASE
        WHEN OBJECT_ID('trn_tickets', 'U') IS NULL THEN 'REMOVED'
        ELSE 'STILL EXISTS'
    END AS transform_table_status;

SELECT
    COUNT(*) AS remaining_etl_summary_rows
FROM
    crm_case_status_summary
WHERE
    source_system = 'ETL';

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- After running this script, the recommended execution order is:
-- 1. schema.sql
-- 2. seed-data.sql
-- 3. crm-schema.sql
-- 4. crm-seed-data.sql
-- 5. extract.sql
-- 6. transform.sql
-- 7. load.sql
-- 8. validation.sql
-- 9. report.sql
--
-- Use this reset script before rerunning the pipeline
-- to avoid stale staging or transformed data.