# Changelog

All notable changes to this training repository will be documented in this file.

The format is based on a simple versioned release history for instructional use.

---

## [1.0.0] - Initial ETL Foundation

### Added
- Initial source system schema in `sql/schema.sql`
- Initial source seed data in `sql/seed-data.sql`
- Extract stage script in `sql/extract.sql`
- Transform stage script in `sql/transform.sql`
- Load stage script in `sql/load.sql`
- Validation checks in `sql/validation.sql`
- Reporting query in `sql/report.sql`
- Environment reset script in `sql/reset.sql`

### Notes
- Established the baseline ETL workflow:
  Extract → Transform → Load → Validate → Report
- Introduced reporting and record reconciliation expectations

---

## [1.1.0] - CRM Integration Simulation

### Added
- Simulated CRM schema in `sql/crm-schema.sql`
- Simulated CRM seed data in `sql/crm-seed-data.sql`
- CRM data dictionary in `docs/crm-data-dictionary.md`
- CRM customization rules in `docs/crm-customization-rules.md`
- API contract notes in `docs/api-contract-notes.md`
- CRM alignment validation template in `docs/crm-alignment-validation.md`

### Notes
- Added a Dynamics 365–style integration layer
- Introduced entity alignment, API contract awareness, and CRM-safe customization practices

---

## [1.2.0] - System Integrity, Deployment, and Rollback

### Added
- Backward compatibility guidance in `docs/backward-compatibility.md`
- Integrity review template in `docs/integrity-review.md`
- Risk assessment template in `docs/risk-assessment.md`
- Rollback plan template in `docs/rollback-plan.md`
- Deployment summary template in `docs/deployment-summary.md`
- GitHub issue template in `.github/ISSUE_TEMPLATE.md`
- Pull request template in `.github/pull_request_template.md`

### Notes
- Added regression validation and deployment simulation workflow
- Added rollback planning and release documentation expectations
- Extended the repo from SQL practice to systems engineering simulation

---

## [1.3.0] - Repository Readiness and Instructional Packaging

### Added
- Repository overview in `README.md`
- Instructor facilitation guide in `instructor-guide.md`
- Baseline reporting artifacts in `baseline/existing-report.sql`
- Expected reporting reference in `baseline/expected-output.md`
- Repository ignore rules in `.gitignore`

### Notes
- Finalized the repository as a complete training environment
- Added instructor support and baseline comparison materials
- Prepared the repo for classroom delivery and guided deployment simulation