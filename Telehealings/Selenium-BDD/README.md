# Telehealings Selenium BDD

This Java test framework exercises therapist portal workflows in Chrome. Selenium WebDriver drives the browser, Cucumber maps Gherkin steps to Java, and JUnit Platform runs the suite through Maven. Each scenario starts with a fresh browser and a reset fixture dataset. Failed scenarios attach a browser screenshot to the Cucumber report.

Coverage includes sign-in, registration and account recovery, calendar and availability, therapist profiles, client and session workflows, messages, notifications, content, payments, feedback, and verification.

## Prerequisites

- JDK 17 or newer
- Google Chrome for browser execution
- Node.js 24 for the local mock API
- Network access on first setup for Maven dependencies and Selenium Manager's ChromeDriver download

## Project structure

| Path | Purpose |
| --- | --- |
| `src/test/resources/features/` | Gherkin scenarios and tags |
| `src/test/java/com/telehealings/e2e/AcceptanceTest.java` | JUnit Platform suite entry point |
| `src/test/java/com/telehealings/e2e/TherapistSteps.java` | Step definitions, browser lifecycle, and fixture reset |
| `src/test/java/com/telehealings/e2e/PortalPage.java` | Selenium page object and shared browser interactions |
| `fixture-server.mjs`, `workspace-fixtures.mjs` | Local mock API and fictional test data |
| `pom.xml`, `.mvn/`, `mvnw`, `mvnw.cmd` | Maven build and wrappers |

## Validate the framework

Run commands from `Telehealings/Selenium-BDD`. The Cucumber dry run compiles the Java tests and checks scenario bindings without starting Chrome or requiring a portal.

PowerShell:

```powershell
.\mvnw.cmd test "-Dcucumber.execution.dry-run=true"
```

macOS or Linux:

```sh
./mvnw test "-Dcucumber.execution.dry-run=true"
```

## Run the browser scenarios

Full browser execution requires a separately provisioned, authorized therapist QA frontend running locally and configured to use the fixture API at `http://127.0.0.1:4317/api`. The Java suite defaults to `http://127.0.0.1:3000` and accepts a loopback HTTP address through `-DbaseUrl`. The fixture API uses fictional records and placeholder authentication values for local testing.

Start the fixture API in one terminal:

```sh
node fixture-server.mjs
```

With the frontend available, run the suite in a second terminal:

```powershell
.\mvnw.cmd test
.\mvnw.cmd test "-Dcucumber.filter.tags=@login" "-Dheadless=false"
```

On macOS or Linux, use `./mvnw`. The optional `node run-tests.mjs` launcher also runs the full Maven suite. Run one suite at a time per fixture API because scenarios reset shared test state.

Cucumber writes reports to `target/cucumber.html` and `target/cucumber.json`. Maven writes test results to `target/surefire-reports/`.
