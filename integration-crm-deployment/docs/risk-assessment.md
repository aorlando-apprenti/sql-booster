# Risk Assessment

## Overview

This document evaluates potential risks introduced by system changes.

Before deployment, engineers must identify and analyze risks that could affect:

- system stability
- data integrity
- CRM integration
- reporting accuracy
- deployment reliability

The purpose of this assessment is to ensure that all changes are understood, validated, and safely deployed.

---

# Change Summary

Briefly describe the change being evaluated.

Example:

- Added normalized status field to CRM case table
- Implemented ETL transformation for status mapping
- Inserted summary reporting records into CRM reporting table

Change Description:

---

# Risk Categories

Risks should be evaluated across multiple areas of the system.

| Risk Category | Description |
|------|------|
| Schema Risk | Risk of breaking database structure |
| Data Integrity Risk | Risk of corrupting or losing data |
| Reporting Risk | Risk of altering reporting results |
| API Integration Risk | Risk of breaking external integrations |
| Deployment Risk | Risk introduced during release |
| Rollback Risk | Risk of failing to recover from deployment errors |

---

# Risk Evaluation

Assess each potential risk.

| Risk Area | Risk Level | Description | Mitigation Strategy |
|------|------|------|------|
| Schema Risk | Low / Medium / High | | |
| Data Integrity Risk | Low / Medium / High | | |
| Reporting Risk | Low / Medium / High | | |
| API Integration Risk | Low / Medium / High | | |
| Deployment Risk | Low / Medium / High | | |
| Rollback Risk | Low / Medium / High | | |

---

# Data Integrity Risks

Evaluate risks related to data movement and transformation.

Potential risks include:

- duplicate record insertion
- incorrect transformation logic
- null values introduced into required fields
- foreign key violations
- partial ETL execution

Mitigation actions:

- validation queries
- transaction safety
- record count reconciliation

---

# Reporting Risks

Evaluate potential impact on existing reports.

Risks may include:

- altered status classifications
- incorrect aggregation logic
- changed record counts
- inconsistent date grouping

Reporting validation should compare results with:

```bash
baseline/existing-report.sql
baseline/expected-output.md
```


---

# CRM Integration Risks

Changes must respect CRM constraints.

Potential risks include:

- violating naming conventions
- modifying existing CRM fields
- breaking foreign key relationships
- conflicting with API expectations

Students must verify compliance with:

```bash
docs/crm-customization-rules.md
docs/api-contract-notes.md
```


---

# Deployment Risks

Deployment may introduce operational risks.

Examples:

- incomplete ETL execution
- schema mismatch between environments
- data inconsistencies
- unexpected system dependencies

Mitigation includes:

- pre-deployment validation
- controlled deployment workflow
- pull request review

---

# Rollback Risks

Rollback procedures must be reliable.

Potential risks:

- inability to revert schema changes
- partial data updates
- corrupted reporting tables

Rollback procedures should follow:

```bash
docs/rollback-plan.md
```


---

# Overall Risk Rating

Provide an overall assessment of deployment risk.

| Risk Level | Description |
|------|------|
| Low | Changes are isolated and well validated |
| Medium | Some system dependencies exist |
| High | Changes affect critical system components |

Overall Risk Rating:

---

# Risk Mitigation Summary

Describe the actions taken to reduce risk.

Examples:

- executed full ETL validation
- confirmed reporting regression checks
- verified CRM schema alignment
- documented rollback strategy

Mitigation Summary:

---

# Approval

| Reviewer | Role | Approval |
|------|------|------|
| | Engineer | |
| | Instructor | |

Comments:

---

# Core Principle

Professional engineering requires anticipating failure before it occurs.

A proper risk assessment helps ensure that system changes:

- protect data integrity
- maintain reporting accuracy
- respect integration boundaries
- remain recoverable if issues arise