# CRM Data Dictionary
## Simulated Dynamics 365-Style Entities

This document describes the CRM-side entities used in the integration activity.

---

## Entity: `crm_customer`

### Description
Represents a customer record in the CRM system.

### Primary Key
`customer_id`

### Columns

- `customer_id` — unique CRM customer identifier
- `customer_number` — human-readable customer reference
- `full_name` — customer full name
- `email_address` — customer email
- `state_code` — record status such as ACTIVE or INACTIVE
- `created_on` — record creation timestamp

---

## Entity: `crm_case`

### Description
Represents a CRM support case aligned to a customer.

### Primary Key
`case_id`

### Foreign Key
`customer_id` → `crm_customer.customer_id`

### Columns

- `case_id` — unique CRM case identifier
- `customer_id` — associated customer
- `case_number` — human-readable case reference
- `case_title` — case summary title
- `status_code` — primary workflow status field
- `priority_code` — urgency or severity
- `created_on` — case creation date
- `modified_on` — last modified timestamp
- `new_statusnormalized` — custom normalized reporting field

### Notes
`status_code` is the system-of-record workflow field.  
`new_statusnormalized` is a safe custom extension field for reporting support.

---

## Entity: `crm_case_status_summary`

### Description
Stores aggregated reporting totals by status for a given date.

### Primary Key
`summary_id`

### Columns

- `summary_id` — unique summary row identifier
- `summary_date` — date associated with the summary snapshot
- `status_code` — normalized status value
- `total_cases` — count of cases in that status
- `source_system` — identifies origin of data
- `created_on` — summary row creation timestamp

### Notes
This table is intended for reporting and dashboard use.  
It should not replace operational `crm_case` records.

---

## Integration Guidance

Students must validate:

- `crm_case` remains backward compatible
- custom fields follow naming conventions
- reporting tables do not break API contracts
- foreign key integrity is preserved