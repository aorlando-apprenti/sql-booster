-- schema.sql
-- ETL Implementation & Reporting Practice
-- Database Schema Definition
--
-- Purpose:
-- Create the operational source table used in the ETL activity.
--
-- This table simulates a simplified support ticket system.

------------------------------------------------------------
-- Step 1 — Drop existing table if it exists
------------------------------------------------------------

IF OBJECT_ID('Tickets', 'U') IS NOT NULL
    DROP TABLE Tickets;

------------------------------------------------------------
-- Step 2 — Create Tickets table
------------------------------------------------------------

CREATE TABLE Tickets (
    ticketId UNIQUEIDENTIFIER PRIMARY KEY,
    customerId UNIQUEIDENTIFIER NOT NULL,
    status VARCHAR(20) NULL,
    createdDate DATETIME NOT NULL,
    updatedDate DATETIME NULL,
    priority VARCHAR(20) NULL
);

------------------------------------------------------------
-- Step 3 — Optional indexes for performance
------------------------------------------------------------

CREATE INDEX idx_tickets_createdDate
ON Tickets(createdDate);

CREATE INDEX idx_tickets_status
ON Tickets(status);

------------------------------------------------------------
-- Step 4 — Schema verification
------------------------------------------------------------

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Tickets';

------------------------------------------------------------
-- Notes
------------------------------------------------------------

-- Table: Tickets
-- Purpose: Operational source system for support tickets
--
-- Columns:
-- ticketId     → unique identifier for each ticket
-- customerId   → associated customer identifier
-- status       → workflow state of the ticket
-- createdDate  → ticket creation timestamp
-- updatedDate  → last modification timestamp
-- priority     → urgency level of the ticket
--
-- This table serves as the **source system** for the ETL pipeline.