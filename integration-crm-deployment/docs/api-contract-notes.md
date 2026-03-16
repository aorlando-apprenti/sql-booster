# API Contract Notes
## Simulated CRM Integration Rules

This document defines the API-facing assumptions for the simulated CRM environment.

API consumers expect the following:

## CRM Entity: `crm_case`

Required fields:
- `case_id`
- `customer_id`
- `case_number`
- `case_title`
- `status_code`
- `created_on`

Optional/custom field:
- `new_statusnormalized`

## Contract Rules

1. Existing fields must not be renamed.
2. Existing field data types must not change.
3. New custom fields must begin with `new_`.
4. `status_code` remains the primary API-facing workflow field.
5. `new_statusnormalized` may be populated for reporting support, but it must not replace `status_code`.
6. Foreign key relationship to `crm_customer.customer_id` must remain valid.
7. Downstream reporting may read from summary tables, but operational APIs depend on `crm_case`.

## Breaking Change Examples

The following would be considered breaking changes:

- renaming `status_code`
- changing `customer_id` data type
- removing `case_number`
- replacing `status_code` with a custom field
- inserting rows that violate customer foreign keys

## Safe Change Examples

The following are considered safe changes if documented:

- adding `new_` custom fields
- adding reporting tables
- adding non-breaking indexes
- populating derived reporting fields