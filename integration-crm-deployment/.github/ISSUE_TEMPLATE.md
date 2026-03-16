# Issue Report

## Issue Summary

Provide a clear and concise description of the issue.

Example:
- Reporting totals do not match baseline output.
- ETL load stage inserts duplicate records.
- CRM schema alignment issue with `crm_case.status_code`.

---

## Issue Type

Select the category that best describes the issue.

- Bug
- Data Integrity Issue
- Schema Issue
- CRM Integration Issue
- Reporting Discrepancy
- Documentation Issue
- Deployment Issue
- Other

---

## Affected Component

Identify the part of the system where the issue occurs.

Examples:

- Extract Stage (`extract.sql`)
- Transform Stage (`transform.sql`)
- Load Stage (`load.sql`)
- Validation Checks (`validation.sql`)
- Reporting Query (`report.sql`)
- CRM Schema (`crm-schema.sql`)
- CRM Data Alignment
- Deployment Process
- Documentation

---

## Environment

Describe the environment where the issue occurred.

Example:

- SQL Server
- Local development environment
- Classroom simulation environment
- CRM integration simulation

---

## Steps to Reproduce

List the steps required to reproduce the issue.

Example:

1. Run `schema.sql`
2. Run `seed-data.sql`
3. Execute `extract.sql`
4. Execute `transform.sql`
5. Execute `load.sql`
6. Run `report.sql`
7. Compare output to `baseline/existing-report.sql`

---

## Expected Behavior

Describe what should have happened.

Example:
- Reporting totals should match baseline results.
- Load stage should insert only unique records.
- CRM schema should remain backward compatible.

---

## Actual Behavior

Describe what actually happened.

Example:
- Duplicate rows were inserted into the reporting table.
- Status values were not normalized correctly.
- Reporting counts do not reconcile with baseline output.

---

## Evidence / Output

Include any relevant evidence.

Examples:

- SQL query results
- error messages
- screenshots
- validation query output

---

## Risk Assessment

Describe the potential impact if this issue remains unresolved.

Examples:

- reporting metrics may become inaccurate
- CRM integration could break API consumers
- deployment may introduce data corruption

---

## Proposed Resolution (Optional)

If possible, propose a solution.

Examples:

- update transformation logic to normalize status values
- add validation constraint
- update load logic to prevent duplicates
- correct CRM field mapping

---

## Additional Notes

Add any additional context that may help resolve the issue.

Examples:

- related pull request
- related documentation
- regression discovered during validation