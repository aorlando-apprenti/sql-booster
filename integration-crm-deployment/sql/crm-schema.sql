-- crm-schema.sql
-- Simulated Dynamics 365-style CRM schema
-- Purpose:
-- Provide a CRM-facing environment that students must align to
-- during integration, customization, and deployment work.

------------------------------------------------------------
-- Drop existing CRM tables if they exist
------------------------------------------------------------

IF OBJECT_ID('crm_case_status_summary', 'U') IS NOT NULL
    DROP TABLE crm_case_status_summary;

IF OBJECT_ID('crm_case', 'U') IS NOT NULL
    DROP TABLE crm_case;

IF OBJECT_ID('crm_customer', 'U') IS NOT NULL
    DROP TABLE crm_customer;

------------------------------------------------------------
-- Create crm_customer
------------------------------------------------------------

CREATE TABLE crm_customer (
    customer_id UNIQUEIDENTIFIER PRIMARY KEY,
    customer_number VARCHAR(20) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(100) NULL,
    state_code VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    created_on DATETIME NOT NULL DEFAULT GETDATE()
);

------------------------------------------------------------
-- Create crm_case
------------------------------------------------------------

CREATE TABLE crm_case (
    case_id UNIQUEIDENTIFIER PRIMARY KEY,
    customer_id UNIQUEIDENTIFIER NOT NULL,
    case_number VARCHAR(20) NOT NULL,
    case_title VARCHAR(150) NOT NULL,
    status_code VARCHAR(20) NOT NULL,
    priority_code VARCHAR(20) NULL,
    created_on DATETIME NOT NULL,
    modified_on DATETIME NULL,
    new_statusnormalized VARCHAR(20) NULL,
    CONSTRAINT FK_crm_case_customer
        FOREIGN KEY (customer_id) REFERENCES crm_customer(customer_id)
);

------------------------------------------------------------
-- Create crm_case_status_summary
------------------------------------------------------------

CREATE TABLE crm_case_status_summary (
    summary_id UNIQUEIDENTIFIER PRIMARY KEY DEFAULT NEWID(),
    summary_date DATE NOT NULL,
    status_code VARCHAR(20) NOT NULL,
    total_cases INT NOT NULL,
    source_system VARCHAR(50) NOT NULL DEFAULT 'CRM',
    created_on DATETIME NOT NULL DEFAULT GETDATE()
);

------------------------------------------------------------
-- Helpful indexes
------------------------------------------------------------

CREATE INDEX idx_crm_case_created_on
ON crm_case(created_on);

CREATE INDEX idx_crm_case_status_code
ON crm_case(status_code);

CREATE INDEX idx_crm_case_customer_id
ON crm_case(customer_id);

CREATE INDEX idx_crm_case_status_summary_date
ON crm_case_status_summary(summary_date);