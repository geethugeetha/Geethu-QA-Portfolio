# Geethu – Software QA Portfolio

Software QA portfolio demonstrating manual testing, test design, defect documentation and requirements traceability.

## Projects
- [Telehealings](Telehealings/README.md) – therapist portal registration, login, verification, profile updates, phone-number change and therapist discovery.
- [ISOP](ISOP/README.md) – planning lifecycle, approvals, project management, tasks, documents, meetings, roles and permissions.
- [Emircom](Emircom/README.md) – HRMS and employee workflows represented in the supplied Emircom 1 test-case workbook.

## QA skills demonstrated
- Requirement and acceptance-criteria analysis
- Positive, negative, boundary and end-to-end test design
- Functional, UI, responsive and cross-browser testing
- Defect reporting, regression testing and RTM preparation

## Portfolio accuracy
Test scenarios are not represented as executed unless a source execution result supports that claim. Actual screenshots should be sanitized before adding to evidence folders. No confidential credentials, OTPs or real user personal data should be committed.

## Selenium Java + Cucumber BDD automation starter
- [Telehealings Selenium BDD automation framework](Telehealings/automation-selenium-bdd/README.md) — Java, Selenium, TestNG, Cucumber, POM, Maven and GitHub Actions.
- [Registration feature scenarios](Telehealings/automation-selenium-bdd/src/test/resources/features/registration-demo.feature) — five demo-only test scenarios linked to manual test IDs.
- [CI workflow](.github/workflows/telehealings-bdd-demo.yml) — runs local fixture tests, not the real healthcare application.

**Automation accuracy:** Demo scenarios exercise a local fictional registration page. Real Telehealings automation is pending approved staging access, actual selectors and test accounts; no real-system automation success is claimed.
