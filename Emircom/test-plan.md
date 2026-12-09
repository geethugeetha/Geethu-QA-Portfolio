# Emircom — Portfolio QA Test Plan

> **Portfolio test-design evidence.** This document describes a proposed execution approach for the curated test cases in `test-cases.csv`. It is **not** evidence that a release has been tested, that scenarios passed, or that all business requirements are covered.

## Objective and scope
Validate selected HRMS and employee services flows against their documented acceptance criteria: notifications, approval workflows, employee administration, expenses, overtime, travel requests, and the Email Signature Builder (including validation, company/office selection, MDM sync, preview and signature generation). See the curated CSV and RTM for exact represented modules.

## Types of testing
Functional, UI, negative and boundary validation, smoke/sanity, integration where applicable, regression, role-based access, and responsive/mobile checks only where the source cases support them.

## Environment and entry criteria
Use an authorized QA/staging build with documented version, approved test credentials, synthetic employee and organization data, compatible browsers/devices, and current requirements. Verify that test accounts and required services are accessible before executing.

## Test execution workflow
1. Review each test case, including proposed or drafted steps and expected results, against current acceptance criteria.
2. Prepare synthetic sample data; record the browser/device, role, test environment, build and test date.
3. Execute each in-scope case, record actual results and the real execution status.
4. Capture redacted evidence only where authorized. Log confirmed defects with reproducible steps, actual/expected results, severity and affected build.
5. Retest fixes and execute relevant regression scenarios, then document a test summary.

## Traceability and documents
- [Curated Test Cases](test-cases.csv)
- [Browsable Test Cases](test-cases.html)
- [Requirement Traceability Matrix](rtm.csv)
- [Defect Evidence Register](bug-report-register.csv)

## Exit criteria (for a future test cycle)
All agreed in-scope cases completed or dispositioned; serious defects resolved or formally accepted; regression and final testing decisions documented.

## Limitations
The public suite is curated from supplied documents. Execution statuses are not independently verified. Some steps/priorities are portfolio drafts and must be confirmed before execution. Confidential company details, personal employee data, private URLs, and credentials should never be published.
