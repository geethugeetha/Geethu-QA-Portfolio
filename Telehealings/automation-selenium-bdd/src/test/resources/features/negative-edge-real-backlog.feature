@real @backlog @requires_implementation
Feature: Negative and Edge test cases awaiting authorized real Telehealings implementation
  Traceability scenarios only; NOT evidence of executed application tests.

  @TH-ED-001
  Scenario: Verify registration with empty mandatory fields
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-001"
    Then I must verify the expected result "Validation messages appear"

  @TH-ED-002
  Scenario: Verify registration with invalid email characters
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-002"
    Then I must verify the expected result "Registration is rejected"

  @TH-ED-003
  Scenario: Verify upload of unsupported file format
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-003"
    Then I must verify the expected result "File is rejected with clear message"

  @TH-ED-004
  Scenario: Verify upload exceeding 5 MB
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-004"
    Then I must verify the expected result "File is rejected"

  @TH-ED-005
  Scenario: Verify upload at exactly 5 MB
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-005"
    Then I must verify the expected result "File is accepted if the limit is inclusive"

  @TH-ED-006
  Scenario: Verify overlapping availability slots
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-006"
    Then I must verify the expected result "System prevents or clearly handles overlap"

  @TH-ED-007
  Scenario: Verify availability with end time before start time
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-007"
    Then I must verify the expected result "Validation prevents saving"

  @TH-ED-008
  Scenario: Verify vacation overlapping a booked session
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-008"
    Then I must verify the expected result "Conflict is identified and handled"

  @TH-ED-009
  Scenario: Verify blocking an already booked session
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-009"
    Then I must verify the expected result "System prevents conflicting action"

  @TH-ED-010
  Scenario: Verify undo block-time action
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-010"
    Then I must verify the expected result "Original availability is restored"

  @TH-ED-011
  Scenario: Verify booking an unavailable slot
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-011"
    Then I must verify the expected result "Booking is prevented"

  @TH-ED-012
  Scenario: Verify two clients booking the same slot
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-012"
    Then I must verify the expected result "Only one valid booking is confirmed"

  @TH-ED-013
  Scenario: Verify booking after hold timer expires
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-013"
    Then I must verify the expected result "Expired hold is released"

  @TH-ED-014
  Scenario: Verify Join Session before permitted window
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-014"
    Then I must verify the expected result "Join action remains unavailable"

  @TH-ED-015
  Scenario: Verify Join Session after permitted window
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-015"
    Then I must verify the expected result "Join action is unavailable"

  @TH-ED-016
  Scenario: Verify repeated Join Session clicks
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-016"
    Then I must verify the expected result "Duplicate sessions or calls are not created"

  @TH-ED-017
  Scenario: Verify session behavior after network disconnection
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-017"
    Then I must verify the expected result "User receives appropriate recovery or error handling"

  @TH-ED-018
  Scenario: Verify sending an empty message
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-018"
    Then I must verify the expected result "Empty message is prevented"

  @TH-ED-019
  Scenario: Verify unsupported attachment upload
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-019"
    Then I must verify the expected result "File is rejected"

  @TH-ED-020
  Scenario: Verify content upload above size limit
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-020"
    Then I must verify the expected result "Upload is rejected with a clear message"

  @TH-ED-021
  Scenario: Verify applying an expired coupon
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-021"
    Then I must verify the expected result "Coupon is rejected"

  @TH-ED-022
  Scenario: Verify filter with no matching records
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-022"
    Then I must verify the expected result "Appropriate empty-state message appears"

  @TH-ED-023
  Scenario: Verify multiple filters together
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-023"
    Then I must verify the expected result "Only records matching both filters appear"

  @TH-ED-024
  Scenario: Verify OTP submission with incorrect code
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-024"
    Then I must verify the expected result "Verification fails with appropriate message"

  @TH-ED-025
  Scenario: Verify expired OTP submission
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-025"
    Then I must verify the expected result "Expired OTP is rejected"

  @TH-ED-026
  Scenario: Verify repeated incorrect OTP attempts
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-026"
    Then I must verify the expected result "Appropriate attempt limit or security handling is applied"

  @TH-ED-027
  Scenario: Verify profile image loading when network is unavailable
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-ED-027"
    Then I must verify the expected result "App handles failure without crashing"
