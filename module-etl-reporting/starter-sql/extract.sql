-- extract.sql
-- ETL Implementation & Reporting Practice
-- Phase 1: Extract
--
-- Purpose:
-- Extract ticket records from the operational source system
-- for the reporting window of the last 30 days.
--
-- Notes:
-- - This script only extracts data.
-- - Do not apply transformation logic here.
-- - Use this script to inspect source data and confirm record counts.
-- - Source cleanliness must be validated, not assumed.

-- ========================================
-- Step 1: Preview source data
-- ========================================

SELECT TOP 50
    ticketId,
    customerId,
    status,
    createdDate,
    updatedDate,
    priority
FROM Tickets
ORDER BY createdDate DESC;

-- ========================================
-- Step 2: Extract reporting-window records
-- ========================================

SELECT
    ticketId,
    customerId,
    status,
    createdDate,
    updatedDate,
    priority
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE());

-- ========================================
-- Step 3: Record count validation
-- ========================================

SELECT
    COUNT(*) AS extract_record_count
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE());

-- ========================================
-- Step 4: Source validation checks
-- ========================================

-- Check for NULL status values
SELECT
    COUNT(*) AS null_status_count
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE())
  AND status IS NULL;

-- Check for duplicate ticket IDs in extract window
SELECT
    ticketId,
    COUNT(*) AS duplicate_count
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE())
GROUP BY ticketId
HAVING COUNT(*) > 1;

-- Check for unexpected blank status values
SELECT
    COUNT(*) AS blank_status_count
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE())
  AND LTRIM(RTRIM(COALESCE(status, ''))) = '';

-- Check distinct raw status values in source
SELECT DISTINCT
    status
FROM Tickets
WHERE createdDate >= DATEADD(DAY, -30, GETDATE())
ORDER BY status;

-- ========================================
-- Step 5: Extract summary for documentation
-- ========================================

-- Use the results of this script to document:
-- 1. Extract query used
-- 2. Record count result
-- 3. Source validation notes
-- 4. Any discovered anomalies