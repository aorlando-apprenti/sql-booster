# CRM Customization Rules

## Overview

This document defines the rules for customizing the CRM schema in this simulated environment.

The CRM system represents a simplified Dynamics 365–style platform. In real enterprise systems, schema stability is critical because many external systems depend on consistent field definitions.

Students must follow these rules when integrating ETL outputs or extending CRM entities.

Violating these rules may break:

- reporting systems
- API integrations
- CRM workflows
- downstream analytics pipelines

---

# Guiding Principle

CRM systems are **systems of record**.

Customization must **extend functionality without breaking existing behavior**.

Changes should be additive, controlled, and documented.

---

# Rule 1 — Do Not Rename Existing Fields

Existing CRM fields must never be renamed.

Examples of protected fields:

- `crm_case.case_id`
- `crm_case.case_number`
- `crm_case.status_code`
- `crm_case.customer_id`
- `crm_customer.customer_id`

Renaming these fields would break:

- API contracts
- reporting queries
- CRM workflows

---

# Rule 2 — Do Not Remove Existing Fields

Existing columns must remain available.

Removing fields can break:

- dashboards
- reporting queries
- application integrations
- workflow automation

If a field is no longer used, it should be **deprecated but not removed**.

---

# Rule 3 — Custom Fields Must Use the `new_` Prefix

All custom CRM fields must begin with the prefix:

```bash
new_
```


This reflects common Dynamics 365 customization patterns.

Examples:

Valid:

```bash
new_statusnormalized
new_reportingdate
new_casecategory
```

Invalid:

```bash
statusnormalized
report_date
casecategory
```

---

# Rule 4 — Do Not Change Existing Data Types

Existing field data types must remain stable.

Examples of unsafe changes:

- `status_code VARCHAR` → `INT`
- `created_on DATETIME` → `VARCHAR`

Changing data types can break:

- CRM integrations
- API consumers
- existing queries

---

# Rule 5 — Preserve Primary Keys

Primary keys must not be altered.

Protected examples:

```bash
crm_case.case_id
crm_customer.customer_id
```

Primary keys ensure entity identity across the system.

Changing them risks data corruption and broken relationships.

---

# Rule 6 — Preserve Foreign Key Relationships

Relationships between CRM entities must remain intact.

Example relationship:

```bash
crm_case.customer_id → crm_customer.customer_id
```

Students must ensure:

- no orphan records are created
- foreign keys remain valid
- ETL loads do not violate referential integrity

---

# Rule 7 — Do Not Overwrite Operational Fields

Operational fields represent system workflow state and must not be replaced.

Example:

```bash
crm_case.status_code
```

Students may create normalized reporting fields, such as:

```bash
new_statusnormalized
```

However, the original workflow field must remain unchanged.

---

# Rule 8 — Reporting Data Should Use Separate Structures

Aggregated or derived data should be stored in dedicated reporting tables.

Example:

```bash
crm_case_status_summary
```

Operational tables such as `crm_case` should not be overwritten with derived metrics.

---

# Rule 9 — Document All Schema Changes

Any customization must be documented in:

```bash
docs/crm-alignment-validation.md
```

Documentation must include:

- affected entities
- new fields
- integration impact
- compatibility validation

---

# Rule 10 — Validate Changes Before Deployment

Before deployment, students must verify:

- CRM naming conventions are respected
- schema changes are additive only
- no operational fields were modified
- foreign key relationships remain intact
- reporting baseline remains stable

Failure to validate these conditions means the change is **not safe for deployment**.

---

# Example Safe Customization

Example addition:

```sql
ALTER TABLE crm_case
ADD new_statusnormalized VARCHAR(20);
```

This extends reporting capability while preserving existing workflow behavior.

---

# Example Unsafe Customization

Example of a breaking change:

```sql
ALTER TABLE crm_case
DROP COLUMN status_code;
```

This would break:

- CRM workflows
- reporting queries
- API integrations

Such changes are prohibited.

---

# Core Message

CRM customization must prioritize stability.

Engineers extend systems carefully by:

- adding new fields
- preserving existing structures
- validating compatibility
- documenting their changes

This discipline protects the integrity of the entire system.