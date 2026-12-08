@real @backlog @requires_implementation
Feature: Regression test cases awaiting authorized real Telehealings implementation
  Traceability scenarios only; NOT evidence of executed application tests.

  @TH-REG-001
  Scenario: Verify existing registration flow after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-001"
    Then I must verify the expected result "Registration continues to work"

  @TH-REG-002
  Scenario: Verify document upload after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-002"
    Then I must verify the expected result "Supported documents upload correctly"

  @TH-REG-003
  Scenario: Verify profile updates after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-003"
    Then I must verify the expected result "Updated profile information is retained"

  @TH-REG-004
  Scenario: Verify availability and recurring breaks after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-004"
    Then I must verify the expected result "Availability is saved correctly"

  @TH-REG-005
  Scenario: Verify calendar navigation after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-005"
    Then I must verify the expected result "Calendar displays correct dates and sessions"

  @TH-REG-006
  Scenario: Verify booking and slot availability after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-006"
    Then I must verify the expected result "Booking flow works without conflicts"

  @TH-REG-007
  Scenario: Verify Join Session time-window logic after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-007"
    Then I must verify the expected result "Join button follows configured time window"

  @TH-REG-008
  Scenario: Verify message delivery after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-008"
    Then I must verify the expected result "Messages are delivered correctly"

  @TH-REG-009
  Scenario: Verify content upload after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-009"
    Then I must verify the expected result "Content is saved and accessible"

  @TH-REG-010
  Scenario: Verify client and therapist filters after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-010"
    Then I must verify the expected result "Filters return correct records"

  @TH-REG-011
  Scenario: Verify OTP verification after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-011"
    Then I must verify the expected result "Valid OTP works and invalid OTP is rejected"

  @TH-REG-012
  Scenario: Verify profile image and navigation after changes
    Given the authorized real Telehealings environment is configured
    When I perform documented test case "TH-REG-012"
    Then I must verify the expected result "App loads profile and navigates without crashing"
