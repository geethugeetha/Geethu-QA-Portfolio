# Telehealings — Major Bug Report Portfolio

> **Evidence classification:** 11 previously reported QA observations, compiled from the supplied `Telehealings_Major_Bug_Reports.xlsx`. **Not independently reproduced or verified on a current build.** Severity/priority are proposed; test environment, Jira IDs, screenshot files and fix/retest outcomes were not provided. Do not interpret these as 11 currently open or confirmed defects.

## Defect register

| ID | Application / module | Reported issue | Proposed severity | Priority | Evidence status |
|---|---|---|---|---|---|
| TH-PORT-001 | Therapist Portal / Client Notes | Add Note button does not respond | Major | High | Screenshot/video to attach |
| TH-PORT-002 | Admin Portal / Client List | Active filter produces unexpected results when removed or changed | Major | High | Before/after evidence to attach |
| TH-PORT-003 | Admin Portal / Client List | Therapist filter does not correctly filter client records | Major | High | Screenshot to attach |
| TH-IOS-001 | iOS / Therapist Profile | Profile image fails to load; app crash reported | Major (verify scope) | High | iOS/device and crash log needed |
| TH-CAL-001 | Therapist Portal / Calendar | Undo does not reverse Block Time correctly | Major | High | Before/after evidence needed |
| TH-SES-001 | Therapist Portal / Sessions | Session status inconsistent between views | Major | High | Cross-view comparison needed |
| TH-AVL-001 | Therapist Portal / Availability | 12-hour/24-hour time formatting inconsistent | Major (verify impact) | Medium (review) | Screenshot comparison needed |
| TH-ADM-001 | Admin Portal / Therapist List | Unexpected list behavior; action details incomplete | Major (verify impact) | High (review) | Exact steps needed |
| TH-OTP-001 | Registration / OTP | OTP display or validation issue; details incomplete | Major (verify impact) | High (review) | Exact validation state needed |
| TH-CAL-002 | Therapist Portal / Calendar | Month sidebar displays or behaves unexpectedly | Major (verify impact) | Medium (review) | Sidebar/calendar evidence needed |
| TH-SES-002 | Therapist Portal / Join Session | Button reported enabled outside permitted join window | Major | High | Timing reproduction needed |

## Reproduction scenarios and expected results

### TH-PORT-001 — Add Note button
**Preconditions:** Authorized therapist account; client details with Notes section.

**Steps:** Log in → Clients → open a test client → Notes → click **Add Note**.

**Expected:** Note-entry interface or documented add-note workflow starts.

**Reported actual:** Click produced no action.

### TH-PORT-002 — Active filter
**Preconditions:** Authorized admin; Client List available.

**Steps:** Open Admin Portal → Client List → inspect default filter → remove/change **Active** filter → review resulting records.

**Expected:** List reflects currently selected filters.

**Reported actual:** Unexpected behavior after changing/removing filter; exact affected records require reconfirmation.

### TH-PORT-003 — Therapist filter
**Steps:** Admin Portal → Client List → select a therapist → apply filter → inspect clients.

**Expected:** Only records associated with selected therapist appear, according to product rules.

**Reported actual:** Therapist filter did not return expected records; precise mismatch needs reproduction.

### TH-IOS-001 — Profile image and stability
**Steps:** Open relevant iOS build → sign in → Therapist Profile → inspect image → repeat navigation.

**Expected:** Profile image or defined placeholder renders and app remains stable.

**Reported actual:** Image loading failure and an app crash were reported. Device, iOS/build, crash logs and frequency are unrecorded.

### TH-CAL-001 — Block Time Undo
**Steps:** Therapist Calendar → create or modify a Block Time entry → **Undo** → inspect calendar.

**Expected:** Undo restores previous supported calendar state.

**Reported actual:** Undo failed to correctly reverse operation; precise behavior requires reconfirmation.

### TH-SES-001 — Session status mismatch
**Steps:** Open Sessions → note a test session status → open its detail screen → compare → refresh.

**Expected:** Consistent lifecycle status across views.

**Reported actual:** Inconsistent status was reported; affected labels/screens need confirmation.

### TH-AVL-001 — Time format inconsistency
**Steps:** Therapist Profile → Availability → compare the same time block in availability and calendar screens → revisit saved setting.

**Expected:** Consistent time representation in product-defined format.

**Reported actual:** 12-hour and 24-hour formats differed.

### TH-ADM-001 — Therapist List
**Steps:** Admin Portal → Therapist List → reproduce original action and record UI state.

**Expected:** Correct records and controls according to role permissions.

**Reported actual:** An issue was reported but exact failing action was not retained. **Incomplete reproduction: do not present as verified.**

### TH-OTP-001 — OTP screen
**Steps:** Approved test registration → OTP screen → test valid/invalid/empty inputs according to approved test rules.

**Expected:** Correct field state, validation and feedback for valid, invalid, empty or expired OTP.

**Reported actual:** UI/validation issue noted, but precise message/state was not retained. **Incomplete reproduction.**

### TH-CAL-002 — Month sidebar
**Steps:** Therapist Calendar → month sidebar → navigate months → compare sidebar to main calendar.

**Expected:** Correct synchronized months.

**Reported actual:** Sidebar mismatch reported; exact functional/visual difference needs reproduction.

### TH-SES-002 — Join Session availability
**Steps:** Use a test session → check **Join Session** before, inside, and after permitted join window.

**Expected:** Based on previously supplied rule, availability begins 10 minutes before session start and ends 10 minutes after session end; confirm against current acceptance criteria.

**Reported actual:** Button was reported enabled outside permitted window. Any specific time-of-day example in discussion was **illustrative**, not confirmed evidence.

## What is not included

The workbook contains a further entry, **TH-PORT-003X — DOB update not retained after save**, expressly labeled **illustrative only**. It is **excluded from the 11 reported observations** and is not presented as a real observed defect.

## Evidence and publication notes

- **Execution/retest:** Not recorded in the source workbook; do not assign Pass, Fail, Fixed or Closed.
- **Screenshots:** No screenshot evidence is embedded here. Attach only sanitized, permission-cleared screenshots to `Evidence/Screenshots/`.
- **Privacy:** Never publish client/patient details, credentials, OTPs, internal domains, or confidential project information.
- **To substantiate each item:** Record test environment/build/date, current reproducible steps, actual vs expected screenshots or video, actual tracker ID (if shareable), and retest outcome.

*Portfolio summary of source observations; not an official defect tracker export or proof of present product behavior.*
