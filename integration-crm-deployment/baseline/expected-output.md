# Expected Reporting Output

This document provides reference results for the baseline reporting queries in `baseline/existing-report.sql`.

Students must compare their query results against these values to confirm that system behavior has not changed.

If reporting results differ from these expectations, the ETL pipeline or integration logic must be reviewed.

---

# Report 1 — Ticket Status Summary (Last 30 Days)

Expected output format:

| status | totalTickets |
|------|------|
| OPEN | 7 |
| PENDING | 4 |
| CLOSED | 3 |

Notes:

- Status counts should reflect the most recent 30 days of ticket activity.
- Status values should remain consistent with the source system.
- If status normalization occurs in ETL, it must not affect the legacy reporting logic.

---

# Report 2 — Tickets by Priority

Expected output format:

| priority | totalTickets |
|------|------|
| HIGH | 8 |
| MEDIUM | 4 |
| LOW | 2 |

Notes:

- Priority values must remain unchanged during ETL processing.
- Missing priority values should not cause record loss.

---

# Report 3 — Open vs Closed Tickets

Expected output format:

| ticketCategory | totalTickets |
|------|------|
| ACTIVE | 11 |
| RESOLVED | 3 |

Category rules:

ACTIVE includes:

- OPEN
- PENDING

RESOLVED includes:

- CLOSED

Notes:

- Status mapping logic must remain consistent.
- Changes to status codes must be validated against this classification logic.

---

# Report 4 — Tickets Created by Day

Expected output format (example):

| createdDay | totalTickets |
|------|------|
| 2026-03-01 | 2 |
| 2026-02-28 | 1 |
| 2026-02-27 | 3 |
| 2026-02-26 | 2 |

Notes:

- Results depend on seeded data.
- Students should confirm that record counts remain stable after ETL execution.

---

# Validation Guidance

Students must verify:

- Record counts remain consistent
- Status categories remain unchanged
- Priority grouping remains accurate
- Date aggregation remains correct

If any results differ from the expected output:

1. Re-run validation queries
2. Inspect transformation logic
3. Confirm that load scripts did not alter source data
4. Verify that CRM integration did not modify reporting tables

---

# Important

These reports represent a **legacy reporting system**.

Your integration work must **not break these outputs**.

If these results change unexpectedly, deployment should not proceed until the issue is resolved.