# Emircom – QA Test Plan (Portfolio Edition)

## Purpose
Demonstrate requirement-based test design and traceability for the Emircom HRMS / employee service workflows. This is a **portfolio test plan**, not an attestation of an executed release.

## Source and scope
- **Main source:** the supplied *Emircom 1 Test Cases* workbook, from which a curated 78-case cross-module set was originally prepared.
- **Updated Email Signature source:** the separately supplied *Emircom 1 Test Cases (Email Signature).csv*.
- **Current curated case register:** `test-cases.csv`, comprising **162 cases across 43 module groups**, including **87 Email Signature cases** and **75 other Emircom cases**. The original three Email Signature examples were replaced by the more detailed 87-case selection rather than retained as duplicates.
- The separately browsable `email-signature-test-cases.csv` and `.html` remain available as focused evidence.

## Functional scope
The current test case set covers HRMS and employee services such as approvals, notifications, attendance, expenses, overtime, travel and other modules listed in the RTM. Email Signature scope includes:
- Quick Links navigation, access and General/Social tabs;
- personal and contact fields, validation, formatting and boundaries;
- designation, company and office/location selection;
- synchronization from MDM and handling updated values;
- signature generation, preview and field-to-preview consistency;
- social links, usability and responsiveness.

## Test types
Functional, UI, positive, negative, boundary, validation, role/permission, responsive and regression-oriented checks, **where represented in the source**.

## Test environment and entry criteria
Authorized non-production Emircom build and accounts; confirmed user stories/acceptance criteria; agreed browsers/devices, role permissions and anonymized test records; known build number and safe cleanup plan.

## Execution approach
1. Review each case's test ID, module and source; confirm any drafted steps or expected outcomes with the actual requirements.
2. Prepare role-specific sample users and boundary data without uploading personal or confidential information.
3. Execute eligible test cases on the authorized environment; record date, build, tester, actual result and supporting redacted evidence.
4. If actual differs from expected, create a defect with steps, environment, expected/actual behavior and sanitized evidence.
5. Re-test corrected defects and run affected regression scenarios.
6. Maintain mappings in `rtm.csv` as requirements evolve.

## Traceability
`rtm.csv` maps **each of the 162 current portfolio case IDs once** to one of **43 feature/module groups**. This is catalogue mapping completeness, not proof that every requirement from the original product specification was tested.

## Defect management
`bug-report-register.csv` is a **defect evidence register**. The supplied Email Signature CSV did not contain populated test results, severity, bug IDs or evidence, so **no new confirmed Email Signature defect is asserted**. Only add a real defect once its occurrence and source are verified. Leave unknown outcomes as *Not recorded*.

## Exit criteria (for a future actual test cycle)
All agreed in-scope scenarios executed or appropriately dispositioned; critical/high issues resolved or accepted by stakeholders; retesting and regression documented; release decision recorded.

## Limitations and confidentiality
This public portfolio deliberately omits user identities, internal project URLs, actual patient/employee data and tracker references. It preserves supplied scenario intent and expected results; **proposed priorities and draft test steps require confirmation**. No pass/fail claim should be inferred from portfolio inclusion.
