# ISOP — Sample Bug Reports (Portfolio Demonstration)

**Status: Illustrative / Not executed.** These eight reports are **hypothetical defects derived from existing ISOP test cases**. They do not represent actual observed product defects, Jira issues, production incidents, or verified vulnerabilities. Use fictional test records only and confirm current product acceptance criteria before execution.

## Summary register

| Sample ID | Linked test case | Module | Hypothetical defect | Proposed severity | Priority |
|---|---|---|---|---|---|
| ISOP-SAMPLE-001 | ISOP-003 | Request Revision | Revision request can be submitted without required dates | Major | High |
| ISOP-SAMPLE-002 | ISOP-007 | Send via Portal | Invalid recipient address is accepted when sending approval email | Major | High |
| ISOP-SAMPLE-003 | ISOP-008 | Send via Portal | Approval email submission succeeds without required budget attachments | Major | High |
| ISOP-SAMPLE-004 | ISOP-010 | External Email Tracking | Future date accepted for an externally sent approval email | Moderate | Medium |
| ISOP-SAMPLE-005 | ISOP-013 | Approved Projects | Department tab displays projects belonging to a different department | Major | High |
| ISOP-SAMPLE-006 | ISOP-023 | Project Meetings | Meeting can be scheduled with end time earlier than start time | Major | High |
| ISOP-SAMPLE-007 | ISOP-026 | Roles & Permissions | Permission changes persist without selecting Save Changes | Major | High |
| ISOP-SAMPLE-008 | ISOP-028 | User Management | Deactivated test user retains access through an existing session | Critical (if reproducible) | High |

## Detailed reproduction templates

### ISOP-SAMPLE-001 — Revision request can be submitted without required dates

- **Module:** Request Revision
- **Linked test case:** ISOP-003
- **Severity (proposed):** Major
- **Priority (proposed):** High
- **Execution status:** Not executed — illustrative sample
- **Environment / build:** Not supplied
- **Evidence / screenshot:** Not available; attach only if later genuinely reproduced in an authorized environment.

**Preconditions:** Authorized QA/staging environment, required test permissions and synthetic project/user records.

**Steps to reproduce:**
1. Open a planning cycle eligible for revision.
2. Choose Request Revision.
3. Leave required date fields blank while filling any other permitted fields.
4. Select Confirm or Submit.

**Expected result:** Submission is blocked, required date validation appears, and the current plan status remains unchanged.

**Actual result (hypothetical failure):** Hypothetical defect: request is submitted and/or status changes without dates.

**Follow-up:** Reproduce in an approved test environment, record actual behavior, build/device and sanitized screenshot before creating a real tracker defect.

---

### ISOP-SAMPLE-002 — Invalid recipient address is accepted when sending approval email

- **Module:** Send via Portal
- **Linked test case:** ISOP-007
- **Severity (proposed):** Major
- **Priority (proposed):** High
- **Execution status:** Not executed — illustrative sample
- **Environment / build:** Not supplied
- **Evidence / screenshot:** Not available; attach only if later genuinely reproduced in an authorized environment.

**Preconditions:** Authorized QA/staging environment, required test permissions and synthetic project/user records.

**Steps to reproduce:**
1. Open Send for Approval and choose Send Now.
2. Enter an invalid email such as qa-invalid-address in the recipient field.
3. Complete other required fields with safe sample data.
4. Click Send.

**Expected result:** Recipient validation prevents sending the email.

**Actual result (hypothetical failure):** Hypothetical defect: the application accepts an invalid recipient and proceeds.

**Follow-up:** Reproduce in an approved test environment, record actual behavior, build/device and sanitized screenshot before creating a real tracker defect.

---

### ISOP-SAMPLE-003 — Approval email submission succeeds without required budget attachments

- **Module:** Send via Portal
- **Linked test case:** ISOP-008
- **Severity (proposed):** Major
- **Priority (proposed):** High
- **Execution status:** Not executed — illustrative sample
- **Environment / build:** Not supplied
- **Evidence / screenshot:** Not available; attach only if later genuinely reproduced in an authorized environment.

**Preconditions:** Authorized QA/staging environment, required test permissions and synthetic project/user records.

**Steps to reproduce:**
1. Open an eligible CAPEX/OPEX plan.
2. Choose Send for Approval > Send Now.
3. Enter valid sample recipients, subject and message.
4. Omit the required CAPEX/OPEX attachments.
5. Click Send.

**Expected result:** Submission is blocked and missing required attachment errors are shown.

**Actual result (hypothetical failure):** Hypothetical defect: submission proceeds without mandatory attachments.

**Follow-up:** Reproduce in an approved test environment, record actual behavior, build/device and sanitized screenshot before creating a real tracker defect.

---

### ISOP-SAMPLE-004 — Future date accepted for an externally sent approval email

- **Module:** External Email Tracking
- **Linked test case:** ISOP-010
- **Severity (proposed):** Moderate
- **Priority (proposed):** Medium
- **Execution status:** Not executed — illustrative sample
- **Environment / build:** Not supplied
- **Evidence / screenshot:** Not available; attach only if later genuinely reproduced in an authorized environment.

**Preconditions:** Authorized QA/staging environment, required test permissions and synthetic project/user records.

**Steps to reproduce:**
1. Open Send for Approval and select external email tracking.
2. Set the external email date to tomorrow.
3. Complete other required fields with synthetic data.
4. Save the record.

**Expected result:** A future date is rejected and the record is not saved.

**Actual result (hypothetical failure):** Hypothetical defect: future-dated record is saved.

**Follow-up:** Reproduce in an approved test environment, record actual behavior, build/device and sanitized screenshot before creating a real tracker defect.

---

### ISOP-SAMPLE-005 — Department tab displays projects belonging to a different department

- **Module:** Approved Projects
- **Linked test case:** ISOP-013
- **Severity (proposed):** Major
- **Priority (proposed):** High
- **Execution status:** Not executed — illustrative sample
- **Environment / build:** Not supplied
- **Evidence / screenshot:** Not available; attach only if later genuinely reproduced in an authorized environment.

**Preconditions:** Authorized QA/staging environment, required test permissions and synthetic project/user records.

**Steps to reproduce:**
1. Open Approved Projects with synthetic projects in at least two departments.
2. Select the SSE department tab.
3. Review project department values.
4. Switch to SIC and repeat.

**Expected result:** Only projects belonging to the selected department are displayed.

**Actual result (hypothetical failure):** Hypothetical defect: unrelated department projects remain in the filtered list.

**Follow-up:** Reproduce in an approved test environment, record actual behavior, build/device and sanitized screenshot before creating a real tracker defect.

---

### ISOP-SAMPLE-006 — Meeting can be scheduled with end time earlier than start time

- **Module:** Project Meetings
- **Linked test case:** ISOP-023
- **Severity (proposed):** Major
- **Priority (proposed):** High
- **Execution status:** Not executed — illustrative sample
- **Environment / build:** Not supplied
- **Evidence / screenshot:** Not available; attach only if later genuinely reproduced in an authorized environment.

**Preconditions:** Authorized QA/staging environment, required test permissions and synthetic project/user records.

**Steps to reproduce:**
1. Open Project Meetings and choose Schedule Meeting.
2. Enter an appropriate meeting title, attendees and date.
3. Set start time to 15:00 and end time to 14:00.
4. Click Save.

**Expected result:** Validation blocks the meeting and identifies the invalid time order.

**Actual result (hypothetical failure):** Hypothetical defect: meeting with an invalid time range is created.

**Follow-up:** Reproduce in an approved test environment, record actual behavior, build/device and sanitized screenshot before creating a real tracker defect.

---

### ISOP-SAMPLE-007 — Permission changes persist without selecting Save Changes

- **Module:** Roles & Permissions
- **Linked test case:** ISOP-026
- **Severity (proposed):** Major
- **Priority (proposed):** High
- **Execution status:** Not executed — illustrative sample
- **Environment / build:** Not supplied
- **Evidence / screenshot:** Not available; attach only if later genuinely reproduced in an authorized environment.

**Preconditions:** Authorized QA/staging environment, required test permissions and synthetic project/user records.

**Steps to reproduce:**
1. Open Roles & Permissions with an authorized test administrator account.
2. Change one non-sensitive permission on a test role.
3. Navigate away without clicking Save Changes.
4. Return to the same role and inspect its permissions.

**Expected result:** Unsaved changes are not applied.

**Actual result (hypothetical failure):** Hypothetical defect: permission change persists despite never being saved.

**Follow-up:** Reproduce in an approved test environment, record actual behavior, build/device and sanitized screenshot before creating a real tracker defect.

---

### ISOP-SAMPLE-008 — Deactivated test user retains access through an existing session

- **Module:** User Management
- **Linked test case:** ISOP-028
- **Severity (proposed):** Critical (if reproducible)
- **Priority (proposed):** High
- **Execution status:** Not executed — illustrative sample
- **Environment / build:** Not supplied
- **Evidence / screenshot:** Not available; attach only if later genuinely reproduced in an authorized environment.

**Preconditions:** Authorized QA/staging environment, required test permissions and synthetic project/user records.

**Steps to reproduce:**
1. Sign in as a synthetic test user in one browser.
2. In an authorized administrator session, deactivate that test user and confirm.
3. Return to the existing user session.
4. Attempt a permitted non-destructive authenticated navigation.

**Expected result:** User becomes Inactive, cannot sign in again, and active sessions are terminated.

**Actual result (hypothetical failure):** Hypothetical defect: the existing session continues to access authenticated application pages.

**Follow-up:** Reproduce in an approved test environment, record actual behavior, build/device and sanitized screenshot before creating a real tracker defect.

---

## Portfolio integrity note

These are useful examples of defect-writing structure (title, preconditions, steps, expected versus actual, severity and priority). **None of them has been verified as an actual ISOP failure.** Do not change execution status to Failed or Closed without genuine test evidence.