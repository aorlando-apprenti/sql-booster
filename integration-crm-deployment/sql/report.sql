-- report.sql
-- Reporting Output
--
-- Purpose:
-- Produce the reporting queries used to validate ETL results
-- and support CRM-aligned summary reporting.
--
-- This file reads from the reporting summary table and provides
-- stable outputs for review, regression comparison, and deployment validation.

------------------------------------------------------------
-- Report 1: Current ETL Status Summary
------------------------------------------------------------

SELECT
    summary_date,
    status_code,
    total_cases,
    source_system,
    created_on
FROM
    crm_case_status_summary
WHERE
    summary_date = CAST(GETDATE() AS DATE)
ORDER BY
    total_cases DESC,
    status_code ASC;

------------------------------------------------------------
-- Report 2: Total Cases Loaded for Current Day
------------------------------------------------------------

SELECT
    summary_date,
    SUM(total_cases) AS total_loaded_cases
FROM
    crm_case_status_summary
WHERE
    summary_date = CAST(GETDATE() AS DATE)
GROUP BY
    summary_date;

------------------------------------------------------------
-- Report 3: Status Category Count
------------------------------------------------------------

SELECT
    COUNT(*) AS total_status_categories
FROM
    crm_case_status_summary
WHERE
    summary_date = CAST(GETDATE() AS DATE);

------------------------------------------------------------
-- Report 4: Highest Volume Status
------------------------------------------------------------

SELECT TOP 1
    status_code,
    total_cases
FROM
    crm_case_status_summary
WHERE
    summary_date = CAST(GETDATE() AS DATE)
ORDER BY
    total_cases DESC,
    status_code ASC;

------------------------------------------------------------
-- Report 5: Historical Summary Trend
------------------------------------------------------------

SELECT
    summary_date,
    status_code,
    total_cases
FROM
    crm_case_status_summary
ORDER BY
    summary_date DESC,
    status_code ASC;

------------------------------------------------------------
-- Report 6: ETL vs CRM Source Comparison
------------------------------------------------------------

SELECT
    source_system,
    status_code,
    SUM(total_cases) AS total_cases
FROM
    crm_case_status_summary
GROUP BY
    source_system,
    status_code
ORDER BY
    source_system,
    total_cases DESC;

------------------------------------------------------------
-- Validation Query: Current Day Reconciliation
------------------------------------------------------------

SELECT
    (SELECT COUNT(*) FROM trn_tickets) AS transformed_record_count,
    (SELECT COALESCE(SUM(total_cases), 0)
     FROM crm_case_status_summary
     WHERE summary_date = CAST(GETDATE() AS DATE)
       AND source_system = 'ETL') AS reported_record_count;

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- This file is used to:
-- 1. review current reporting output
-- 2. validate ETL load results
-- 3. compare reporting totals to transformed data
-- 4. support regression testing and deployment review
--
-- If reported_record_count does not match transformed_record_count,
-- the ETL process is incomplete and must be investigated.