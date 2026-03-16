-- existing-report.sql
-- Baseline Reporting Query
--
-- Purpose:
-- This query represents an existing production report.
-- Students must ensure that their ETL changes do NOT break
-- the results produced by this report.

------------------------------------------------------------
-- Report: Ticket Status Summary (Last 30 Days)
------------------------------------------------------------

SELECT
    status,
    COUNT(*) AS totalTickets
FROM
    Tickets
WHERE
    createdDate >= DATEADD(DAY, -30, GETDATE())
GROUP BY
    status
ORDER BY
    totalTickets DESC;

------------------------------------------------------------
-- Report: Tickets by Priority
------------------------------------------------------------

SELECT
    priority,
    COUNT(*) AS totalTickets
FROM
    Tickets
GROUP BY
    priority
ORDER BY
    totalTickets DESC;

------------------------------------------------------------
-- Report: Open vs Closed Tickets
------------------------------------------------------------

SELECT
    CASE
        WHEN status IN ('OPEN', 'PENDING') THEN 'ACTIVE'
        WHEN status = 'CLOSED' THEN 'RESOLVED'
        ELSE 'UNKNOWN'
    END AS ticketCategory,
    COUNT(*) AS totalTickets
FROM
    Tickets
GROUP BY
    CASE
        WHEN status IN ('OPEN', 'PENDING') THEN 'ACTIVE'
        WHEN status = 'CLOSED' THEN 'RESOLVED'
        ELSE 'UNKNOWN'
    END
ORDER BY
    totalTickets DESC;

------------------------------------------------------------
-- Report: Tickets Created by Day
------------------------------------------------------------

SELECT
    CAST(createdDate AS DATE) AS createdDay,
    COUNT(*) AS totalTickets
FROM
    Tickets
GROUP BY
    CAST(createdDate AS DATE)
ORDER BY
    createdDay DESC;

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- This report represents a legacy reporting system.
-- Students must confirm that their ETL changes do not alter
-- the meaning or accuracy of these metrics.

-- If report outputs change unexpectedly, regression testing
-- must identify and correct the issue before deployment.