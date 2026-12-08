# Emircom – QA Portfolio

This folder is based on the supplied **Emircom 1 Test Cases.xlsx** workbook. The source workbook contains 48 worksheets and 3,321 non-empty data rows extracted for portfolio organization.

## Coverage
All 48 source worksheets are represented in the source workbook. Areas include HRMS, employee self-service requests, expense claims, leave, travel, training, assets, user roles, tasks, announcements, home/mobile views and reporting, as named in the source.

## Files
- test-cases.csv – extracted test scenarios with source worksheet and recorded values
- source-worksheet-summary.csv – coverage summary by source worksheet
- rtm.csv – worksheet-to-test-case traceability
- bug-report-register.csv – captured failed results and/or bug tracker references from source
- test-plan.md – test approach based on the workbook

The workbook is the source of truth. Missing expected results or detailed defect descriptions are not inferred.

## Curated QA portfolio test cases

- [Browse 78 representative test cases across 26 Emircom modules](test-cases.html)
- [Download portfolio test case CSV](test-cases.csv)

These cases were curated and anonymized from the user-supplied multi-sheet Emircom test workbook, rather than publishing the full employer workbook. They cover HRMS activity notifications, employee management, bulk approvals, attendance, OT, expense claims, travel and more. Some expected results were supplied in the source; others are portfolio interpretations and are labeled for requirement confirmation. **No test execution or personal authorship claim is made for individual rows**, and original tracker identifiers and assignee names have been omitted.
