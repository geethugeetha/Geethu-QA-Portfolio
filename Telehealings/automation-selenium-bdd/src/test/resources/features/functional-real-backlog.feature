@real @backlog @requires_implementation
Feature: Functional test cases awaiting authorized real Telehealings implementation
  Traceability scenarios only; NOT evidence of executed application tests.

  @TH-FN-001
  Scenario: Verify therapist registration with valid details
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-001"
    Then I must verify the expected result "Account registration succeeds"

  @TH-FN-002
  Scenario: Verify mandatory field validation
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-002"
    Then I must verify the expected result "Required field messages appear"

  @TH-FN-003
  Scenario: Verify email format validation
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-003"
    Then I must verify the expected result "Invalid email message appears"

  @TH-FN-004
  Scenario: Verify duplicate email registration
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-004"
    Then I must verify the expected result "Duplicate email is rejected"

  @TH-FN-005
  Scenario: Verify therapist can upload valid government ID
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-005"
    Then I must verify the expected result "Document uploads successfully"

  @TH-FN-006
  Scenario: Verify therapist cannot register below 18 years
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-006"
    Then I must verify the expected result "Age validation message appears"

  @TH-FN-007
  Scenario: Verify therapist can update profile details
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-007"
    Then I must verify the expected result "Updated details are displayed"

  @TH-FN-008
  Scenario: Verify therapist can add availability slots
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-008"
    Then I must verify the expected result "Slot is saved successfully"

  @TH-FN-009
  Scenario: Verify availability is displayed in 24-hour format
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-009"
    Then I must verify the expected result "Time is displayed consistently in 24-hour format"

  @TH-FN-010
  Scenario: Verify therapist can add vacation dates
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-010"
    Then I must verify the expected result "Vacation is saved and reflected in availability"

  @TH-FN-011
  Scenario: Verify therapist can view scheduled sessions
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-011"
    Then I must verify the expected result "Scheduled sessions appear on correct dates"

  @TH-FN-012
  Scenario: Verify therapist can block available time
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-012"
    Then I must verify the expected result "Selected time becomes unavailable"

  @TH-FN-013
  Scenario: Verify client can book an available session
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-013"
    Then I must verify the expected result "Booking is created successfully"

  @TH-FN-014
  Scenario: Verify booking date selection is limited to 14 days
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-014"
    Then I must verify the expected result "Only permitted dates can be selected"

  @TH-FN-015
  Scenario: Verify therapist can view upcoming sessions
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-015"
    Then I must verify the expected result "Upcoming session details are displayed"

  @TH-FN-016
  Scenario: Verify Join Session button is available within permitted window
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-016"
    Then I must verify the expected result "Join Session button is enabled"

  @TH-FN-017
  Scenario: Verify therapist can send a message to a client
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-017"
    Then I must verify the expected result "Message is delivered and displayed"

  @TH-FN-018
  Scenario: Verify therapist can attach a supported file
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-018"
    Then I must verify the expected result "Attachment is uploaded successfully"

  @TH-FN-019
  Scenario: Verify therapist can create content
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-019"
    Then I must verify the expected result "Content is created successfully"

  @TH-FN-020
  Scenario: Verify valid coupon code is applied
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-020"
    Then I must verify the expected result "Applicable discount is calculated"

  @TH-FN-021
  Scenario: Verify admin can filter clients by active status
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-021"
    Then I must verify the expected result "Only active clients are displayed"

  @TH-FN-022
  Scenario: Verify therapist filter works correctly
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-022"
    Then I must verify the expected result "Matching clients are displayed"

  @TH-FN-023
  Scenario: Verify admin can view therapist records
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-FN-023"
    Then I must verify the expected result "Therapist records are displayed"
