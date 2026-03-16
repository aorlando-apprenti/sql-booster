# Student Requirements
## Activity: Integration, CRM Customization & Deployment

To complete this activity successfully, students need access to a structured simulation environment that includes code, data, documentation, and deployment workflow materials.

This activity is not just about writing SQL.
It is about proving that a change can survive inside a larger system.

---

# 1. Source Code and SQL Files

Students should be provided with the full set of prior pipeline files so they are not starting from nothing.

## Required Files
- `schema.sql`
- `seed-data.sql`
- `extract.sql`
- `transform.sql`
- `load.sql`
- `validation.sql`
- `report.sql`
- `reset.sql`

These files provide the working ETL and reporting baseline that students will now integrate into a CRM-style environment.

---

# 2. CRM Context Documentation

Students need documentation that simulates a Dynamics 365-style system.

## Required CRM Reference Materials
- CRM entity list
- field naming conventions
- data type expectations
- entity relationship notes
- API contract summary
- customization rules

## Example Documentation
- `crm-data-dictionary.md`
- `crm-customization-rules.md`
- `api-contract-notes.md`

Without this, students cannot realistically answer:
- what entity is impacted
- what API might break
- what field naming rules apply
- what downstream systems depend on the change

---

# 3. Simulated CRM Schema

Students should have a CRM-facing schema that connects to the ETL work.

## Example Tables / Entities
- `crm_case`
- `crm_customer`
- `crm_case_status_summary`
- `crm_reporting_snapshot`

This helps students think in terms of:
- source system
- CRM entity alignment
- reporting system dependency

If this is a simplified simulation, even one or two extra CRM tables is enough.

---

# 4. Naming Convention Guide

Students need explicit field naming expectations.

## Example Rules
- custom fields must begin with `new_`
- no renaming of existing production columns
- no destructive schema changes without migration documentation
- new reporting objects must not overwrite source entities

Example:
- `new_statusnormalized`
- `new_reportingdate`

This gives them something concrete to validate against.

---

# 5. Backward Compatibility Expectations

Students need a document that defines what “safe integration” means.

## This should include:
- existing reports that must still work
- fields that cannot be changed
- deprecated fields, if any
- legacy assumptions in reporting
- required historical compatibility rules

Example file:
- `backward-compatibility.md`

Without this, “regression validation” becomes vague.

---

# 6. Existing Reporting Baseline

Students should receive the current reporting outputs so they can compare before and after integration.

## Required Reporting Assets
- baseline reporting query
- sample expected output
- summary metric definitions

Example files:
- `existing-report.sql`
- `report-baseline-output.md`

Students need this to answer:
- what existing report was tested
- whether summary outputs changed
- whether their integration introduced reporting drift

---

# 7. Runbooks

Students need runbooks for both operations and integration.

## Required Runbooks
- `runbook.md`
- `deployment-runbook.md`
- `rollback-runbook.md`

These should explain:
- what to validate before deployment
- what to do if deployment fails
- how to verify rollback
- what artifacts must be captured

---

# 8. GitHub Repository Setup

Students need a repo structure that supports a professional workflow.

## Recommended Repo Contents
- SQL scripts
- documentation folder
- pull request template
- issue template
- release notes template

## Suggested Structure

``
integration-crm-deployment/
├── README.md
├── docs/
│   ├── crm-data-dictionary.md
│   ├── crm-customization-rules.md
│   ├── backward-compatibility.md
│   ├── risk-assessment.md
│   ├── rollback-plan.md
│   └── deployment-summary.md
├── sql/
│   ├── schema.sql
│   ├── seed-data.sql
│   ├── extract.sql
│   ├── transform.sql
│   ├── load.sql
│   ├── validation.sql
│   ├── report.sql
│   └── reset.sql
├── .github/
│   ├── pull_request_template.md
│   └── ISSUE_TEMPLATE.md
└── baseline/
    ├── existing-report.sql
    └── expected-output.md
``

---

# 9. Pull Request Workflow Materials

Students should be required to simulate deployment through GitHub.

## They need:
- branch naming convention
- commit message examples
- PR template
- peer review checklist
- release tag convention

## Example Commit Format
- `feat: add crm-safe status normalization`
- `fix: preserve reporting compatibility for legacy status mapping`
- `docs: add rollback strategy for crm deployment`

## Example Branch Format
- `feature/crm-status-summary-fix`
- `bugfix/report-regression-check`

---

# 10. Rollback Expectations

Students need a model rollback strategy.

## They should be taught to produce:
- rollback trigger conditions
- rollback steps
- affected artifacts
- data recovery considerations
- validation after rollback

Example file:
- `rollback-plan.md`

This is essential because the activity explicitly asks:
- what triggers rollback
- what happens if deployment partially fails
- what protects production stability

---

# 11. Risk Assessment Template

Students need a structured way to document risk.

## Example categories
- schema risk
- API risk
- reporting risk
- historical data risk
- deployment risk
- rollback risk

Example file:
- `risk-assessment-template.md`

---

# 12. Reflection Template

Because this activity ends with a professional retrospective, students should get a reflection scaffold.

## Example prompts
- One technical insight gained
- One risk underestimated
- One improvement for future stability
- One lesson about AI dependency

Example file:
- `retrospective.md`

---

# Minimum Starter Pack

At minimum, students need:

- prior ETL SQL files
- CRM schema reference
- CRM naming rules
- reporting baseline
- GitHub repo structure
- PR template
- rollback template
- reflection template

---

# Best Practice Version

The strongest version of this activity would give students:

## SQL / Data
- full ETL starter pack
- CRM-facing entity schema
- baseline reports
- sample data

## Documentation
- runbook
- CRM data dictionary
- compatibility rules
- API notes
- deployment guide
- rollback guide

## GitHub Workflow
- repo
- branch rules
- PR template
- commit expectations
- protected main workflow

## Deliverable Templates
- CRM alignment validation doc
- integrity review doc
- deployment summary note
- rollback strategy doc
- retrospective form

---

# What Students Produce

Students should create:
- CRM alignment validation document
- impacted entity list
- backward compatibility check
- regression validation queries
- before/after report comparison
- pull request
- deployment summary
- rollback plan
- retrospective reflection

---

# Core Recommendation

For this activity, students should not be given only an assignment prompt.

They should be given a **simulated enterprise package** that includes:
- working SQL assets
- CRM documentation
- reporting baseline
- deployment workflow scaffolds
- rollback and reflection templates

That makes the exercise feel like **professional systems engineering**, which is exactly what this module is trying to reinforce.