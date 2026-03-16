# Integration, CRM Customization & Deployment

## Overview

This repository simulates a real-world data engineering and integration workflow.  
Students will move from isolated SQL development to operating within a controlled enterprise system.

The activity represents the final stage of a structured development lifecycle:

Design → AI Generation → ETL → Integration → Deployment

Students must prove that their work:

- integrates with a CRM-style system
- preserves existing reporting
- aligns with API and schema constraints
- can be safely deployed
- can be rolled back if necessary

This repository provides the simulated environment required to complete that work.

---

# Learning Objectives

By completing this activity, students will learn to:

- integrate SQL solutions into an existing system
- validate compatibility with CRM entities
- protect existing reporting outputs
- document integration decisions
- simulate deployment using GitHub workflow discipline
- design rollback strategies
- think like systems engineers rather than query writers

---

# Repository Structure

```bash
integration-crm-deployment
│
├── .github
│ ├── ISSUE_TEMPLATE.md
│ └── pull_request_template.md
│
├── baseline
│ ├── existing-report.sql
│ └── expected-output.md
│
├── docs
│ ├── api-contract-notes.md
│ ├── backward-compatibility.md
│ ├── crm-alignment-validation.md
│ ├── crm-customization-rules.md
│ ├── crm-data-dictionary.md
│ ├── deployment-summary.md
│ ├── integrity-review.md
│ ├── risk-assessment.md
│ └── rollback-plan.md
│
├── sql
│ ├── crm-schema.sql
│ ├── crm-seed-data.sql
│ ├── extract.sql
│ ├── load.sql
│ ├── report.sql
│ ├── reset.sql
│ ├── schema.sql
│ ├── seed-data.sql
│ ├── transform.sql
│ └── validation.sql
│
├── CHANGELOG.md
├── instructor-guide.md
└── README.md
```


---

# System Components

## Source System

The operational ticket system is represented by:

```bash
sql/schema.sql
sql/seed-data.sql
```


These scripts create and populate the primary data source used in the ETL pipeline.

---

## ETL Pipeline

The ETL workflow moves data through three controlled stages.

### Extract

```bash
sql/extract.sql
```


Responsibilities:

- identify relevant source records  
- validate record counts  
- confirm schema assumptions  

---

### Transform

```bash
sql/transform.sql
```


Responsibilities:

- normalize status values  
- clean input data  
- apply business logic  
- handle null values  

---

### Load

```bash
sql/load.sql
```


Responsibilities:

- insert transformed records into target structures  
- avoid duplicate records  
- maintain referential integrity  

---

### Validation

```bash
sql/validation.sql
```


Responsibilities:

- confirm record counts  
- detect duplicate keys  
- verify data quality  

---

### Reporting

```bash
sql/report.sql
```


Produces the final reporting output.

Students must confirm that reporting results remain consistent with the baseline.

---

# CRM Integration Environment

This repository simulates a simplified Dynamics 365 style CRM system.

CRM tables are created using:

```bash
sql/crm-schema.sql
sql/crm-seed-data.sql
```


Example CRM entities:

- `crm_customer`
- `crm_case`
- `crm_case_status_summary`

Students must ensure their ETL output aligns with CRM constraints and does not break existing system behavior.

---

# Documentation

The `docs/` folder simulates enterprise documentation required for safe system integration.

Key documents include:

| Document | Purpose |
|--------|--------|
| `crm-data-dictionary.md` | defines CRM entities and fields |
| `crm-customization-rules.md` | CRM naming and schema rules |
| `api-contract-notes.md` | integration safety requirements |
| `backward-compatibility.md` | protects existing reporting |
| `risk-assessment.md` | evaluates system impact |
| `rollback-plan.md` | defines recovery procedures |
| `deployment-summary.md` | documents release actions |

Students must consult these documents when validating their solution.

---

# Baseline Reporting

The baseline reporting system is provided in:

```bash
baseline/existing-report.sql
baseline/expected-output.md
```


Students must verify that:

- reporting outputs remain accurate
- existing metrics are not broken
- historical data remains valid

---

# Deployment Simulation

Students simulate a controlled cloud deployment using GitHub workflow discipline.

Required steps:

1. Create a feature branch  
2. Commit SQL and documentation changes  
3. Open a Pull Request  
4. Perform peer review  
5. Merge into the protected main branch  
6. Record deployment notes  

Pull request templates are provided in:

```bash
.github/
```

---

# Rollback Strategy

Students must produce a rollback plan before deployment.

The rollback strategy must define:

- failure triggers  
- rollback procedures  
- affected artifacts  
- validation after rollback  

Template provided:

```bash
docs/rollback-plan.md
```

---

# Running the Environment

Recommended setup order:

1. Create source schema

```bash
sql/schema.sql
```

2. Insert source data

```bash
sql/seed-data.sql
```

3. Create CRM schema

```bash
sql/crm-schema.sql
```

4. Seed CRM data

```bash
sql/crm-seed-data.sql
```

5. Execute ETL pipeline

```bash
extract.sql
transform.sql
load.sql
validation.sql
```

6. Run reporting

```bash
report.sql
```

7. Compare results with baseline outputs.

---

# Student Deliverables

Students must produce:

- CRM alignment validation document
- system integrity review
- regression validation results
- risk assessment
- rollback strategy
- deployment summary
- pull request
- professional retrospective

---

# Core Principle

Writing SQL is only part of the job.

Professional engineers must also:

- protect system stability  
- validate integration constraints  
- preserve historical behavior  
- document their decisions  
- deploy changes safely  

This activity reinforces those engineering responsibilities.
