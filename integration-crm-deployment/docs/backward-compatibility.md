# Backward Compatibility Requirements

## Overview

Backward compatibility ensures that system changes do not break existing functionality.

In this activity, students are integrating ETL workflows and CRM-aligned structures into an existing environment. Any modifications must preserve the behavior of legacy reports, existing data structures, and operational workflows.

If backward compatibility is not maintained, downstream systems may fail or produce incorrect results.

---

# Compatibility Rules

The following rules must be respected when modifying the system.

## 1. Existing Tables Must Not Be Renamed

Tables used by the existing system must remain unchanged.

Protected tables include:

- `Tickets`
- `crm_customer`
- `crm_case`

Renaming or removing these tables would break existing queries and integrations.

---

## 2. Existing Columns Must Not Be Removed

Columns used by legacy reports must remain available.

Protected columns include:

- `Tickets.ticketId`
- `Tickets.status`
- `Tickets.priority`
- `Tickets.createdDate`

Removing or renaming these columns will break existing reports.

---

## 3. Existing Data Types Must Not Change

Changing column data types may break:

- reporting queries
- integration logic
- API consumers

Examples of unsafe changes:

- changing `createdDate` from `DATETIME` to `VARCHAR`
- changing `status` from `VARCHAR` to numeric codes

Data types must remain stable.

---

## 4. Existing Reporting Must Continue to Work

Legacy reports must produce the same results before and after system changes.

Students must validate reporting using:
