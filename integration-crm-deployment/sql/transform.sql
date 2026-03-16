-- transform.sql
-- ETL Stage: Transform
--
-- Purpose:
-- Clean and standardize extracted ticket data before loading it
-- into CRM-aligned reporting structures.
--
-- This stage is responsible for:
-- - handling null and blank status values
-- - trimming whitespace
-- - normalizing status values to uppercase
-- - standardizing priority values
-- - preserving record-level integrity for later reconciliation

------------------------------------------------------------
-- Drop Existing Transform Table
------------------------------------------------------------

IF OBJECT_ID('trn_tickets', 'U') IS NOT NULL
BEGIN
    DROP TABLE trn_tickets;
END

------------------------------------------------------------
-- Create Transformed Table from Staging Data
------------------------------------------------------------

SELECT
    ticketId,
    CASE
        WHEN status IS NULL THEN 'UNKNOWN'
        WHEN LTRIM(RTRIM(status)) = '' THEN 'UNKNOWN'
        ELSE UPPER(LTRIM(RTRIM(status)))
    END AS status_normalized,
    CASE
        WHEN priority IS NULL THEN 'UNSPECIFIED'
        WHEN LTRIM(RTRIM(priority)) = '' THEN 'UNSPECIFIED'
        ELSE UPPER(LTRIM(RTRIM(priority)))
    END AS priority_normalized,
    createdDate
INTO
    trn_tickets
FROM
    stg_tickets;

------------------------------------------------------------
-- Validation: Record Count
------------------------------------------------------------

SELECT
    COUNT(*) AS transformed_records
FROM
    trn_tickets;

------------------------------------------------------------
-- Validation: Distinct Normalized Status Values
------------------------------------------------------------

SELECT DISTINCT
    status_normalized
FROM
    trn_tickets
ORDER BY
    status_normalized;

------------------------------------------------------------
-- Validation: Distinct Normalized Priority Values
------------------------------------------------------------

SELECT DISTINCT
    priority_normalized
FROM
    trn_tickets
ORDER BY
    priority_normalized;

------------------------------------------------------------
-- Validation: Unknown Status Count
------------------------------------------------------------

SELECT
    COUNT(*) AS unknown_status_count
FROM
    trn_tickets
WHERE
    status_normalized = 'UNKNOWN';

------------------------------------------------------------
-- Validation: Status Distribution After Transformation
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
-- Validation: Priority Distribution After Transformation
------------------------------------------------------------

SELECT
    priority_normalized,
    COUNT(*) AS total
FROM
    trn_tickets
GROUP BY
    priority_normalized
ORDER BY
    total DESC;

------------------------------------------------------------
-- Sample Before / After Comparison
------------------------------------------------------------

SELECT TOP 20
    s.ticketId,
    s.status AS source_status,
    t.status_normalized,
    s.priority AS source_priority,
    t.priority_normalized,
    s.createdDate
FROM
    stg_tickets s
JOIN
    trn_tickets t
    ON s.ticketId = t.ticketId
ORDER BY
    s.createdDate DESC;

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- This stage standardizes source data for safe loading.
-- It does not aggregate records.
-- Record counts should match the staging table count exactly.
-- If counts differ, investigate before proceeding to load.sql.