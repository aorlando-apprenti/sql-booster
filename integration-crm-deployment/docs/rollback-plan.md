# Rollback Plan

## Overview

This document defines the procedure for reverting system changes if a deployment introduces issues.

Rollback planning ensures that system stability can be restored quickly if unexpected behavior occurs.

Potential failure scenarios include:

- data corruption
- reporting discrepancies
- CRM integration errors
- ETL pipeline failure
- schema incompatibility

A rollback plan must exist before deployment begins.

---

# Deployment Reference

| Field | Value |
|------|------|
| Deployment Version | |
| Deployment Date | |
| Pull Request | |
| Deployment Engineer | |

---

# Rollback Triggers

Rollback should occur if any of the following conditions are detected:

- reporting outputs do not match baseline expectations
- ETL pipeline produces incorrect record counts
- CRM schema alignment fails
- foreign key relationships are violated
- duplicate primary keys are detected
- system errors occur during deployment

If any of these conditions occur, deployment must stop and rollback procedures should begin immediately.

---

# Rollback Strategy

The rollback process restores the system to the last known stable state.

Rollback should be executed in the following order:

1. Stop any ongoing ETL execution
2. Revert code changes
3. Restore database state if necessary
4. re-run validation checks
5. confirm reporting results match baseline

---

# Step-by-Step Rollback Procedure

## Step 1 — Revert Code Changes

If deployment changes were merged through GitHub:

- revert the pull request
- restore the previous commit state
- confirm repository returns to the last stable version

Example:

```bash
git revert <commit-id>
```

---

## Step 2 — Reset Database Environment

If data structures or data loads were affected, execute the reset script:

```bash
sql/reset.sql
```

This script should:

- clear reporting tables
- remove temporary data
- restore baseline schema conditions

---

## Step 3 — Restore Source Data

Repopulate the original dataset.

Run:

```bash
sql/schema.sql
sql/seed-data.sql
```

This restores the source system.

---

## Step 4 — Restore CRM Schema

Rebuild the CRM environment if necessary.

Run:
 
```bash
sql/crm-schema.sql
sql/crm-seed-data.sql
```

This restores the CRM simulation environment.

---

## Step 5 — Validate System Integrity

After rollback, verify that the system is stable.

Execute:

```bash
sql/validation.sql
baseline/existing-report.sql
```

Compare results against:

```bash
baseline/expected-output.md
```


All results must match expected baseline behavior.

---

# Post-Rollback Validation Checklist

| Validation Step | Result |
|------|------|
| Source schema restored | PASS / FAIL |
| CRM schema restored | PASS / FAIL |
| ETL pipeline reset | PASS / FAIL |
| Record counts verified | PASS / FAIL |
| Reporting baseline restored | PASS / FAIL |

Deployment should not resume until all checks pass.

---

# Root Cause Investigation

After rollback, the issue must be investigated.

Possible investigation steps:

- review transformation logic
- inspect ETL record counts
- verify CRM schema alignment
- review pull request changes
- inspect risk assessment documentation

Corrective actions should be documented before attempting redeployment.

---

# Rollback Approval

| Reviewer | Role | Approval |
|------|------|------|
| | Engineer | |
| | Instructor | |

Comments:

---

# Core Principle

Deployment without rollback capability is unsafe.

Professional engineers must ensure that system changes can be reversed quickly to protect:

- data integrity
- reporting accuracy
- operational stability
