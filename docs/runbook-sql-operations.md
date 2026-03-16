# SQL Operations Runbook
## Course Execution Guide

## Purpose

This runbook provides a **structured operational guide for working with SQL during the course**.  
The goal is to ensure that all database work is performed using **professional engineering discipline**.

SQL is not simply about writing queries. In production environments, engineers must:

- Understand the data model
- Write predictable and readable queries
- Validate outputs
- Protect system stability
- Document assumptions

This runbook ensures students approach SQL work **systematically and safely**.

---

# Core SQL Workflow

All SQL work in this course should follow this workflow:

1. Understand the dataset
2. Write and structure the query
3. Execute safely
4. Validate results
5. Document findings

Skipping steps often leads to incorrect conclusions and unstable systems.

---

# Step 1 — Understand the Data

Before writing a query, engineers must understand the structure of the database.

## Required Actions

1. Identify the relevant tables
2. Review table structure
3. Understand relationships between tables
4. Identify primary keys and foreign keys
5. Review column data types

## Commands to Use

### View Tables
```sql
SHOW TABLES;

View Table Structure
DESCRIBE table_name;

or

SELECT *
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'table_name';
```
## Questions to Ask

- What tables contain the needed data?
- What fields represent unique identifiers?
- How are tables connected?
- Are there nullable fields?

---

## Deliverable

Write a short **data understanding summary** that describes:

- Tables involved
- Key columns
- Table relationships

---

## Step 2 — Define the Query Objective

Every SQL query should begin with a **clear objective**.

### Examples

Instead of writing:

> "Get some ticket data"

Define the objective clearly:

- Count tickets by status
- Identify open incidents
- List restaurants open on a specific day
- Show customers with multiple orders

---

## Step 2 — Define the Query Objective

Every SQL query should begin with a clear objective.

### Examples

Instead of writing:

"Get some ticket data"

Define the objective clearly:
- Count tickets by status
- Identify open incidents
- List restaurants open on a specific day
- Show customers with multiple orders

### Required Documentation

Write a short statement:

```bash
Query Objective:
Return the number of tickets grouped by status for the last 30 days.
```

---

## Step 3 — Draft the Query

Queries should be written incrementally, starting simple and adding complexity.

### Recommended Development Process

1. Start with a simple SELECT
2. Add filtering
3. Add joins
4. Add grouping
5. Add ordering

Example progression:

#### Step 1

```sql
SELECT *
FROM Tickets;
```

#### Step 2

```sql
SELECT ticketId, status
FROM Tickets;
```

#### Step 3

```sql
SELECT ticketId, status
FROM Tickets
WHERE createdDate >= DATEADD(day, -30, GETDATE());
```

#### Step 4
```sql
SELECT status, COUNT(*) AS totalTickets
FROM Tickets
WHERE createdDate >= DATEADD(day, -30, GETDATE())
GROUP BY status;
```

This approach reduces debugging complexity.

---

## Step 4 — Execute Safely

Never run queries blindly.

### Best Practices

Always:

- Start with SELECT queries
- Limit large datasets
- Avoid destructive commands until validated

Example safe execution:

```sql
SELECT TOP 50 *
FROM Tickets;
```

Avoid using:

```sql
DELETE
UPDATE
DROP
```

until the query logic is verified.

---

## Step 5 — Validate the Output

A query that runs successfully is not necessarily correct.

Engineers must validate results.

### Validation Questions

Does the output match the objective?

- Are the counts reasonable?
- Are duplicates appearing unexpectedly?
- Are NULL values handled correctly?

### Example Validation Check

```sql
SELECT COUNT(*)
FROM Tickets;
```

Compare this with grouped totals to confirm accuracy.

---

## Step 6 — Handle Edge Cases

Professional SQL work must anticipate unusual scenarios.

### Common Edge Cases

- Empty datasets
- NULL values
- Duplicate records
- Unexpected status values
- Incorrect date ranges

Example:

```sql
SELECT status, COUNT(*)
FROM Tickets
WHERE status IS NOT NULL
GROUP BY status;
```

---

## Step 7 — Optimize Query Performance

Even small queries should be written with performance in mind.

### Key Concepts

- Avoid unnecessary columns
- Use indexed columns when filtering
- Avoid excessive subqueries
- Use appropriate joins

Example improvement:

Instead of:

```sql
SELECT *
FROM Tickets;
```

Use:

```sql
SELECT ticketId, status
FROM Tickets;
```

This reduces data transfer and improves performance.

---

## Step 8 — Document the Query

All queries should include documentation explaining what the query does.

Example:

-- Returns ticket counts grouped by status
-- Filters to tickets created in the last 30 days
-- Used for support dashboard metrics

```sql
SELECT status, COUNT(*) AS totalTickets
FROM Tickets
WHERE createdDate >= DATEADD(day, -30, GETDATE())
GROUP BY status;
```

---

## Step 9 — Save and Organize SQL Work

All SQL files should be organized clearly.

Recommended structure:

```bash
sql/
├── schema.sql
├── seed-data.sql
├── activity-01.sql
├── activity-02.sql
└── validation-checks.sql
```

Consistent naming helps maintain clarity across projects.

---

## Step 10 — Reflection

After completing SQL work, students should reflect on the process.

### Reflection Questions

1. What problem did the query solve?
1. What tables were required?
1. What assumptions were made?
1. How did you validate your results?
1. What improvements could be made?

Reflection reinforces structured thinking and engineering discipline.

## Common SQL Mistakes to Avoid

### Selecting All Columns

Avoid:

```sql
SELECT *
```

Instead specify needed fields.

### Missing WHERE Clauses

Running unrestricted queries on large datasets can cause performance issues.

### Ignoring NULL Values

NULL values can produce unexpected results.

Example:

```sql
WHERE column IS NOT NULL
```

### Incorrect Joins

Always confirm join conditions.

Example:

```sql
SELECT *
FROM Orders o
JOIN Customers c
ON o.customerId = c.customerId;
```

### Professional Principles Reinforced

This course emphasizes the following principles:

- Structure before speed
- Clarity before complexity
- Validation before assumption
Documentation before submission

SQL is not just about retrieving data.

SQL is about understanding systems and communicating with data responsibly.
