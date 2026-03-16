# ETL Implementation & Reporting Practice

## Overview

This activity introduces the fundamentals of **ETL (Extract → Transform → Load)** in a structured engineering environment.

Up to this point, SQL has been used primarily to **retrieve information**.  
In this activity, SQL is used to **move, clean, and validate data between systems**.

Students will implement a small but realistic **data pipeline** that:

- Extracts operational data
- Transforms and standardizes the dataset
- Loads validated results into a reporting system
- Produces accurate reporting output

The focus of this exercise is **data integrity, documentation, and testing discipline**.

---

# Learning Objectives

By completing this activity, students will be able to:

- Implement a structured **ETL workflow**
- Apply **data cleaning and transformation techniques**
- Validate data movement using **record count reconciliation**
- Apply **Test-Driven Development (TDD)** principles to SQL
- Use documentation and runbooks to navigate an unfamiliar system
- Produce validated reporting outputs

---

# Provided Resources

The following materials are included in this activity:

| File | Purpose |
|-----|-----|
| `schema.sql` | Defines the source system table structure |
| `seed-data.sql` | Provides sample operational data |
| `target-schema.sql` | Defines the reporting table |
| `runbook.md` | Operational guide for implementing the ETL workflow |
| `data-dictionary.md` | Describes tables, columns, and business rules |

Students should review the **runbook and data dictionary** before writing SQL.

---

# Activity Workflow

Students must follow a structured process:

Extract → Transform → Load → Validate → Report


Each phase must be implemented and documented.

---

# ETL Phases

## 1. Extract

Retrieve the required records from the operational system.

Students must:

- Identify source tables
- Apply filtering rules
- Confirm record counts
- Validate assumptions about the dataset

Example objective:

> Extract tickets created within the last 30 days.

---

## 2. Transform

Prepare extracted data for reporting.

Students must implement transformations such as:

- Normalizing status values
- Handling null values
- Trimming whitespace
- Enforcing business rules

The transformation phase ensures the dataset is **clean and standardized** before loading.

---

## 3. Load

Insert the transformed data into the reporting system.

Load operations must:

- Avoid duplicate inserts
- Maintain data integrity
- Use transaction control where appropriate

Students must validate that the target dataset **reconciles with the source data**.

---

# Test-Driven Development (TDD)

Before executing ETL scripts, students must define validation tests.

Example tests:

- Record counts match expectations
- No NULL values exist in required columns
- No duplicate identifiers exist
- Status values fall within allowed values

Testing must occur **before and after ETL execution**.

---

# Reporting

After the ETL pipeline completes, students must generate a final report.

Example report:

## Ticket Status Summary

```bash
OPEN 543
CLOSED 412
PENDING 241
UNKNOWN 51
```


Students must confirm that aggregated values match the source dataset.

---

# Deliverables

Each team must submit:

### Extract Phase
- Extract query
- Record count validation
- Source validation notes

### Transform Phase
- Transformation script
- Explanation of transformation rules
- Edge cases handled

### Load Phase
- Load script
- Transaction logic (if used)
- Record count reconciliation

### TDD Validation
- Defined test cases
- Validation queries
- Before/after test results

### Reporting
- Final reporting query
- Sample report output
- Explanation of metrics

---

# Validation Requirements

The activity is incomplete unless:

- ETL steps are clearly separated
- Transform logic is documented
- Record counts reconcile between source and target
- Tests were defined and executed
- Reporting outputs match source truth

If the data integrity is uncertain, the pipeline must be revised.

---

# Engineering Mindset

In professional environments:

- Queries answer questions.
- ETL pipelines move data between systems.

Data pipelines require:

- **discipline**
- **documentation**
- **validation**
- **testing**

Your responsibility is not just to write SQL.

Your responsibility is to **protect the integrity of the data system**.