-- load.sql
-- ETL Stage: Load
--
-- Purpose:
-- Load transformed ticket data into the reporting table.
--
-- This stage is responsible for:
-- - inserting clean, validated data
-- - preventing duplicate daily summary rows
-- - preserving transactional safety
-- - supporting reconciliation checks

------------------------------------------------------------
-- Create Target Table (if it does not exist)
------------------------------------------------------------

IF OBJECT_ID('crm_case_status_summary', 'U') IS NULL
BEGIN
    CREATE TABLE crm_case_status_summary (
        summary_id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
        summary_date DATE NOT NULL,
        status_code VARCHAR(20) NOT NULL,
        total_cases INT NOT NULL,
        source_system VARCHAR(50) NOT NULL DEFAULT 'ETL',
        created_on DATETIME NOT NULL DEFAULT GETDATE()
    );
END

------------------------------------------------------------
-- Begin Transaction
------------------------------------------------------------

BEGIN TRANSACTION;

------------------------------------------------------------
-- Remove Existing Summary Rows for Today
------------------------------------------------------------

DELETE FROM crm_case_status_summary
WHERE summary_date = CAST(GETDATE() AS DATE)
  AND source_system = 'ETL';

------------------------------------------------------------
-- Load Aggregated Data from Transform Table
------------------------------------------------------------

INSERT INTO crm_case_status_summary (
    summary_date,
    status_code,
    total_cases,
    source_system,
    created_on
)
SELECT
    CAST(GETDATE() AS DATE) AS summary_date,
    status_normalized AS status_code,
    COUNT(*) AS total_cases,
    'ETL' AS source_system,
    GETDATE() AS created_on
FROM
    trn_tickets
GROUP BY
    status_normalized;

------------------------------------------------------------
-- Reconciliation Check
------------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM trn_tickets) AS transformed_record_count,
    (SELECT COALESCE(SUM(total_cases), 0)
     FROM crm_case_status_summary
     WHERE summary_date = CAST(GETDATE() AS DATE)
       AND source_system = 'ETL') AS loaded_record_count;

------------------------------------------------------------
-- Preview Loaded Data
------------------------------------------------------------

SELECT
    summary_id,
    summary_date,
    status_code,
    total_cases,
    source_system,
    created_on
FROM
    crm_case_status_summary
WHERE
    summary_date = CAST(GETDATE() AS DATE)
    AND source_system = 'ETL'
ORDER BY
    total_cases DESC,
    status_code ASC;

------------------------------------------------------------
-- Commit Transaction
------------------------------------------------------------

COMMIT TRANSACTION;

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- This stage assumes trn_tickets already exists from transform.sql.
-- If transformed_record_count and loaded_record_count do not align,
-- the pipeline must be investigated before deployment.
-- This load is designed to be repeatable for the current day by
-- replacing the existing ETL summary snapshot.