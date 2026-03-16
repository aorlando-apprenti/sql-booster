# Activity Runbook
## Engineering Execution Guide

## Purpose
This runbook provides a **structured operational procedure** for completing activities during the module.

In professional engineering environments, work is not executed casually. Teams follow **documented processes** to ensure clarity, repeatability, accountability, and system stability.

This runbook ensures that apprentices:
- Work systematically
- Communicate clearly
- Document their decisions
- Validate their work before submission

The goal is not simply to produce code or queries.  
The goal is to demonstrate **professional engineering discipline**.

---

# Activity Workflow

## Step 1 — Understand the Problem

Before writing code, the team must fully understand the problem being solved.

### Required Actions
1. Read the activity instructions completely.
2. Identify:
   - Inputs
   - Expected outputs
   - Constraints
   - Edge cases
3. Review any provided:
   - Database schema
   - Data samples
   - System diagrams
   - Ticket descriptions

### Team Discussion Questions
- What is the actual problem?
- What assumptions are we making?
- What information is missing?
- What could break?

### Deliverable
A short **problem summary written by the team** that includes:
- Description of the issue
- Expected outcome
- Known constraints

---

# Step 2 — Plan the Approach

Engineering work should always begin with planning.

### Required Actions
1. Identify the system components involved.
2. Determine the logical steps required to solve the problem.
3. Identify potential risks.

### Planning Artifacts
Teams should produce one of the following:
- Query outline
- Pseudocode
- Data flow sketch
- System diagram

### Deliverable
A **solution plan** describing:
- What will be built
- How it will work
- How it will be tested

---

# Step 3 — AI Prompt Design (If AI Is Used)

AI must be treated as a **tool, not a decision maker**.

Before generating any code, teams must write a **structured prompt**.

### Required Prompt Elements
The prompt must include:

- System context
- Data schema
- Output requirements
- Performance expectations
- Edge-case handling
- SQL dialect or programming language

### Example Structured Prompt

Generate a SQL Server query that returns ticket status counts grouped by status.

Tables:  
`Tickets(ticketId UNIQUEIDENTIFIER, status VARCHAR(20), createdDate DATETIME)`

Requirements:
- Only include records from the last 30 days
- Output columns: `status`, `totalCount`
- Ensure index usage where possible

### Deliverable
Teams must submit their **AI prompt** alongside generated code.

---

# Step 4 — Implementation

Only after planning and prompt design should implementation begin.

### Engineering Standards
All work must follow these standards:

- Clear naming conventions
- Readable formatting
- Minimal redundancy
- Comments explaining logic

### Expected Behaviors
Engineers must:
- Verify outputs
- Avoid blind copy/paste
- Confirm assumptions

### Deliverable
Working solution that:
- Compiles or executes
- Produces correct output
- Handles expected edge cases

---

# Step 5 — Testing & Validation

Engineering work is not complete until it is validated.

### Validation Checklist

Confirm the solution:

- Produces correct results
- Handles empty datasets
- Handles unexpected input
- Does not break existing functionality
- Performs efficiently

### Example Validation Questions
- What happens if the dataset is empty?
- What happens if a field is `NULL`?
- What happens with duplicate records?

### Deliverable
A short **validation summary** describing how the solution was tested.

---

# Step 6 — Peer Review

Before final submission, another team member must review the work.

### Review Questions

- Is the logic correct?
- Is the code readable?
- Are edge cases handled?
- Are assumptions documented?

### Deliverable
A brief **peer review note** confirming the review occurred.

---

# Step 7 — Submission

Each team must submit the following:

### Required Deliverables
1. Problem Summary
2. Solution Plan
3. AI Prompt (if used)
4. Implementation
5. Validation Summary
6. Peer Review Note

---

# Professional Reflection

Each apprentice must write a short reflection answering:

1. What was the hardest part of the problem?
2. What assumptions did we make?
3. Where did ambiguity exist?
4. What would we do differently next time?
5. How did structured thinking affect the outcome?

---

# Instructor Observation Guide

During the activity, instructors should observe:

### Team Behavior
- Are teams discussing before coding?
- Are assumptions being questioned?
- Are apprentices documenting their reasoning?

### Technical Behavior
- Are apprentices testing their work?
- Are they validating AI output?
- Are they explaining their logic?

The instructor’s role is to **guide thinking**, not provide answers.

---

# Engineering Principle Reinforcement

This activity reinforces:

- Clarity before implementation
- Planning before execution
- Validation before deployment
- Communication before coding

Engineering is not just writing code.

Engineering is **structured problem solving**.
