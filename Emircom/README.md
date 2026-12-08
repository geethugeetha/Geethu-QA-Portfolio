# Emircom – QA Portfolio

This folder is based on the supplied **Emircom 1 Test Cases.xlsx** workbook. The source workbook contains 48 worksheets and 3,321 non-empty data rows extracted for portfolio organization.

## Coverage
All 48 source worksheets are represented in the source workbook. Areas include HRMS, employee self-service requests, expense claims, leave, travel, training, assets, user roles, tasks, announcements, home/mobile views and reporting, as named in the source.

## Files
- test-cases.csv – current curated register: 162 cases (75 cross-module + 87 Email Signature)
- source-worksheet-summary.csv – coverage summary by source worksheet
- rtm.csv – 43 feature/module groups mapped to all 162 current test-case IDs
- bug-report-register.csv – evidence status register; no unverified defect details asserted
- test-plan.md – updated scope, execution approach, traceability, entry/exit criteria

The workbook is the source of truth. Missing expected results or detailed defect descriptions are not inferred.

## Curated QA portfolio test cases

- [Browse 162 curated test cases across 43 module groups](test-cases.html)
- [Download portfolio test case CSV](test-cases.csv)

The current register combines 75 curated non–Email Signature cases from the multi-sheet workbook with 87 Email Signature cases from the separately supplied CSV; three older Email Signature examples were replaced to avoid duplication. They cover HRMS activity notifications, employee management, bulk approvals, attendance, OT, expense claims, travel and more. Some expected results were supplied in the source; others are portfolio interpretations and are labeled for requirement confirmation. **No test execution or personal authorship claim is made for individual rows**, and original tracker identifiers and assignee names have been omitted.

## Email Signature Builder — focused QA test case evidence

- [View 87 curated Email Signature test cases](email-signature-test-cases.html)
- [Download the Email Signature test case CSV](email-signature-test-cases.csv)

The source Email Signature workbook supplied 405 test-case rows; this portfolio subset selects 87 scenarios across navigation, General/Social tabs, personal and contact fields, company/office details, MDM synchronization, signature generation and live preview. Original source scenarios and expected results are preserved for the selected cases, while the steps and proposed priorities are explicitly labeled as portfolio drafts. **No execution results were recorded in the uploaded source**, so the portfolio does not claim these cases passed.

## Current artifact synchronization

The main test-case CSV and browsable HTML both display **162 current cases**. The RTM maps those 162 IDs to **43 module/feature groups**. The updated test plan distinguishes portfolio design evidence from actual execution, and the bug-report register contains **no invented Email Signature defects**. Outcomes in the Email Signature source were not recorded, so none is presented as Passed or Failed.
