# Telehealings QA — Selenium Java + TestNG + Cucumber BDD (Portfolio Starter)

**Status: Demo-framework implementation only.** This project uses an intentionally fictional, local registration HTML fixture. It does **not** automate, access, or establish passing tests on the real Telehealings system. All real-app steps are deliberately marked pending. The `PASS` statuses in the separate manual test-case CSV come from user-supplied documentation, **not** these automation runs.

## Project technologies

Java 17, Selenium WebDriver 4.54.0, TestNG 7.12.0, Cucumber JVM 8.0.3, Maven Surefire 3.5.3, Chrome/Chromium, Page Object Model, screenshot-on-failure, Cucumber HTML/JSON reports and GitHub Actions.

## Run locally (Windows / macOS / Linux)

1. Install JDK 17+ and Maven 3.9+, plus Google Chrome or Chromium. Verify `java -version` and `mvn -version`.
2. Clone: `git clone https://github.com/geethugeetha/Geethu-QA-Portfolio.git`
3. Enter: `cd Geethu-QA-Portfolio/Telehealings/automation-selenium-bdd`
4. Run demo: `mvn clean test`
5. Open report: `target/cucumber-report.html` in your browser.

Headed local execution: `mvn clean test -Dheadless=false`.

The default Maven profile selects **@demo** scenarios only. To run real-app scenarios *after implementing them*: `mvn test -Dtags=@real`. **Do not run @real yet**; these scenarios throw `PendingException` intentionally. Headless mode is recommended for GitHub Actions.

## What is automated (demo only)

| Manual test ID | Automated demo behavior |
|---|---|
| TH-FN-001 | Valid registration accepted |
| TH-FN-002 | Required-field errors |
| TH-FN-003 | Invalid email rejected |
| TH-FN-004 | Duplicate email rejected |
| TH-FN-006 | Underage registration rejected |

The demo is only a coding and design demonstration: it cannot serve as validation of the real system.

## How to convert to real Telehealings testing

1. Get explicit permission to use a QA/staging environment, along with sanitized test accounts and safe test data. Never use real patient data.
2. Confirm the current user stories and registration page route.
3. Replace the **demo-only** selectors in `RegistrationPage.java` with actual stable locators, ideally `data-testid` attributes, or make a separate `RealRegistrationPage`.
4. Change the `@real` feature and `RealAppPendingSteps` to open the approved `TEST_BASE_URL` and exercise the real application. Put URLs and secrets in environment variables, not Git.
5. Assert actual expected messages based on requirements. Include cleanup of created test accounts, and never test real payments or messages.
6. Once real scenarios are implemented, run them in an approved isolated environment, store actual reports in secure storage and publish only redacted summaries.

## Structure

```
src/test/java/com/geethu/qa/
  core/DriverFactory.java
  pages/RegistrationPage.java
  hooks/Hooks.java
  steps/RegistrationSteps.java
  steps/RealAppPendingSteps.java
  runner/RunCucumberTest.java
src/test/resources/
  features/registration-demo.feature
  features/real-app-pending.feature
  demo/registration.html
```

## Reporting & CI

Run demo in GitHub Actions via the repository-level workflow. It uploads HTML and JSON reports as workflow artifacts, even on failure. Failed Selenium scenarios attach a screenshot to the Cucumber report. Do not publish screenshots containing private client/patient information.

### Interview explanation

> "I designed a Java Selenium BDD framework using Cucumber feature files, TestNG runner, POM, explicit waits, screenshots on failures, Maven and CI. The repository includes five runnable scenarios on a local practice fixture mapped to my Telehealings QA scenarios. Actual application integration remains pending staging access and verified locators."

## Safety and provenance

No proprietary app source, credentials, patient records, or internal URLs are included. The demo intentionally uses `example.test` email addresses.


## Expanded workflow practice suite

The second local fixture (`src/test/resources/demo/workflows.html`) adds **13 extra BDD scenarios** covering availability, overlapping slots, invalid time ranges, calendar block/undo, booking, session join-window logic, messaging and coupons. Along with the original five registration cases, there are **18 runnable demo scenarios** mapped to manual test case IDs. These are **fictional practice workflows only**, not live Telehealings validation.

The practice join-window example assumes a 60-minute session and models availability from 10 minutes before start until 10 minutes after end. Confirm actual duration and current business rules before any real-app automation.

### Configuring a real QA/staging environment

`TestEnvironment.java` reads `TEST_BASE_URL`, `ALLOW_REAL_APP_TESTS=true`, `TEST_QA_USER` and `TEST_QA_PASSWORD` from environment variables. This class does **not** connect to the real system on its own. Real-app steps are intentionally pending until valid selectors, authorized credentials, acceptance criteria and safe cleanup rules are supplied. Never commit real user credentials, internal service URLs or patient data.

### Next implementation order

1. Authorized staging registration and login with stable locators
2. Therapist verification and upload validation
3. Availability, vacation, calendar blocking
4. Client booking and session window
5. Messaging, content, coupons and admin filtering
6. Regression features and sanitized evidence collection



## Live therapist sign-in URL — read-only smoke testing

Provided page: `https://therapist.telehealings.com/en/therapist/signIn`.

A **separate read-only smoke scenario** is available in `src/test/resources/features/real-signin-smoke.feature`, with `RealTherapistSignInPage` and `RealSignInSmokeSteps`. This only opens the public sign-in screen and verifies route/content; it **does not authenticate**, inspect private data, or submit requests other than visiting the page.

**Important:** This appears to be a live production URL. Run Selenium against it only with permission from the application owner. Prefer a separate authorized staging/QA environment. The public sign-in page could not be inspected in the working environment, so actual email/password/button locators are **not known**, and authenticated scenarios remain unimplemented.

Once permission is confirmed, on PowerShell use:

```powershell
$env:TEST_BASE_URL = "https://therapist.telehealings.com/en/therapist/signIn"
$env:ALLOW_REAL_APP_TESTS = "true"
mvn clean test "-Dtags=@readonly" "-Dheadless=false"
```

That command runs only the read-only smoke feature, not the deliberately pending `@real @pending` feature. Do not commit secrets; unset environment variables after use. For an authorized staging application, replace `TEST_BASE_URL` with its approved sign-in URL.

Before implementing real login/registration, collect a *sanitized screenshot or element attributes* (stable `data-testid`/id/name for username, password, submit, and error areas) plus current acceptance criteria and approved test account; never share a real password or OTP in chat.

