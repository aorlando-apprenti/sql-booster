-- crm-seed-data.sql
-- Seed data for simulated CRM schema

------------------------------------------------------------
-- Clear existing data
------------------------------------------------------------

DELETE FROM crm_case_status_summary;
DELETE FROM crm_case;
DELETE FROM crm_customer;

------------------------------------------------------------
-- Seed customers
------------------------------------------------------------

INSERT INTO crm_customer (
    customer_id,
    customer_number,
    full_name,
    email_address,
    state_code,
    created_on
)
VALUES
('90000000-0000-0000-0000-000000000001', 'CUST-1001', 'Jordan Lee', 'jordan@example.com', 'ACTIVE', DATEADD(DAY, -120, GETDATE())),
('90000000-0000-0000-0000-000000000002', 'CUST-1002', 'Taylor Smith', 'taylor@example.com', 'ACTIVE', DATEADD(DAY, -110, GETDATE())),
('90000000-0000-0000-0000-000000000003', 'CUST-1003', 'Morgan Patel', 'morgan@example.com', 'ACTIVE', DATEADD(DAY, -90, GETDATE())),
('90000000-0000-0000-0000-000000000004', 'CUST-1004', 'Casey Johnson', 'casey@example.com', 'INACTIVE', DATEADD(DAY, -60, GETDATE()));

------------------------------------------------------------
-- Seed cases
------------------------------------------------------------

INSERT INTO crm_case (
    case_id,
    customer_id,
    case_number,
    case_title,
    status_code,
    priority_code,
    created_on,
    modified_on,
    new_statusnormalized
)
VALUES
('80000000-0000-0000-0000-000000000001', '90000000-0000-0000-0000-000000000001', 'CASE-2001', 'Login access issue', 'OPEN', 'HIGH', DATEADD(DAY, -10, GETDATE()), DATEADD(DAY, -9, GETDATE()), 'OPEN'),
('80000000-0000-0000-0000-000000000002', '90000000-0000-0000-0000-000000000002', 'CASE-2002', 'Billing mismatch', 'CLOSED', 'MEDIUM', DATEADD(DAY, -20, GETDATE()), DATEADD(DAY, -15, GETDATE()), 'CLOSED'),
('80000000-0000-0000-0000-000000000003', '90000000-0000-0000-0000-000000000003', 'CASE-2003', 'Pending verification', 'PENDING', 'LOW', DATEADD(DAY, -5, GETDATE()), DATEADD(DAY, -2, GETDATE()), 'PENDING'),
('80000000-0000-0000-0000-000000000004', '90000000-0000-0000-0000-000000000001', 'CASE-2004', 'Legacy unresolved item', 'OPEN', 'HIGH', DATEADD(DAY, -35, GETDATE()), DATEADD(DAY, -34, GETDATE()), 'OPEN');