# Pull Request

## Summary of Changes

Provide a clear description of the changes introduced in this pull request.

Examples:
- Updated transformation logic for status normalization
- Added CRM-safe custom field
- Fixed duplicate record insertion during load
- Updated reporting query to maintain baseline compatibility

---

## Type of Change

Select all that apply.

- Bug fix
- ETL logic improvement
- CRM schema alignment
- Reporting correction
- Documentation update
- Deployment preparation
- Other

---

## Related Issue

If this pull request addresses an issue, reference it here.

Example:

Fixes #12

---

## Affected Components

Identify which parts of the system were modified.

- Extract (`extract.sql`)
- Transform (`transform.sql`)
- Load (`load.sql`)
- Validation (`validation.sql`)
- Reporting (`report.sql`)
- CRM Schema (`crm-schema.sql`)
- Documentation (`docs/`)
- Deployment workflow
- Other

---

## CRM Alignment Verification

Confirm that this change respects CRM integration constraints.

- Field names follow CRM naming rules
- Custom fields use `new_` prefix where applicable
- Existing CRM entities were not modified destructively
- API contract assumptions remain valid
- Referential integrity remains intact

If any CRM entity was impacted, describe the impact:

---

## Regression Validation

Confirm that regression testing was completed.

- Existing report was executed
- Output matches baseline results
- No change to historical data behavior
- Validation queries were executed successfully

Reference files used:

- `baseline/existing-report.sql`
- `baseline/expected-output.md`

---

## Testing Performed

Describe the validation performed.

Examples:

- Executed ETL pipeline end-to-end
- Verified record counts between source and target
- Confirmed no duplicate keys
- Confirmed status normalization rules
- Validated CRM schema compatibility

---

## Risk Assessment

Describe any potential risks introduced by this change.

Examples:

- possible reporting drift if status mapping changes
- increased ETL processing time
- CRM schema dependency risk

---

## Rollback Plan

Describe how this change would be reverted if deployment fails.

Examples:

- revert commit
- run `reset.sql`
- restore previous reporting logic
- remove newly added custom field

---

## Deployment Notes

Summarize any deployment considerations.

Examples:

- execute ETL pipeline in controlled order
- confirm validation checks before reporting refresh
- verify CRM summary table integrity

---

## Reviewer Checklist

Reviewer should verify:

- code follows repository structure
- ETL logic is clear and documented
- CRM alignment requirements are satisfied
- regression testing completed
- rollback strategy exists
- documentation updated where necessary

---

## Additional Notes

Provide any additional context relevant to reviewers.