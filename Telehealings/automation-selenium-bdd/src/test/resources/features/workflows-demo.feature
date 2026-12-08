@demo @ui @workflows
Feature: Telehealings-inspired end-to-end workflows on local QA practice fixture
  These deterministic demo tests DO NOT run on the real Telehealings application.

  Background:
    Given the fictional workflow practice page is open

  @TH-FN-008
  Scenario: Therapist adds availability
    When I add an availability slot from "09:00" to "10:00"
    Then the practice workflow feedback should be "Availability saved"

  @TH-ED-006
  Scenario: Therapist cannot add overlapping availability
    When I add an availability slot from "09:00" to "10:00"
    And I add an availability slot from "09:30" to "10:30"
    Then the practice workflow feedback should be "Overlapping slots are not allowed"

  @TH-ED-007
  Scenario: End time cannot precede start time
    When I add an availability slot from "12:00" to "11:00"
    Then the practice workflow feedback should be "Invalid time range"

  @TH-FN-012
  Scenario: Calendar supports blocking time
    When I block calendar time
    Then the practice workflow feedback should be "Time blocked"

  @TH-ED-010
  Scenario: Calendar undo restores availability
    When I block calendar time
    And I undo the calendar block
    Then the practice workflow feedback should be "Availability restored"

  @TH-FN-013
  Scenario: Available slot can be booked
    When I add an availability slot from "09:00" to "10:00"
    And I book the slot "09:30"
    Then the practice workflow feedback should be "Booking confirmed"

  @TH-ED-011
  Scenario: Unavailable slot cannot be booked
    When I book the slot "11:30"
    Then the practice workflow feedback should be "Slot unavailable"

  @TH-ED-014
  Scenario: Join is disabled more than ten minutes before session starts
    When I check joining at minute "-11" relative to session start
    Then the practice workflow feedback should be "Join Session disabled"

  @TH-FN-016
  Scenario: Join is enabled during configured allowed interval
    When I check joining at minute "-9" relative to session start
    Then the practice workflow feedback should be "Join Session enabled"

  @TH-FN-017
  Scenario: Therapist sends a message
    When I send the message "Hello test client"
    Then the practice workflow feedback should be "Message sent"

  @TH-ED-018
  Scenario: Empty message is rejected
    When I send the message ""
    Then the practice workflow feedback should be "Empty message cannot be sent"

  @TH-FN-020
  Scenario: Active coupon can be applied
    When I apply coupon "ACTIVE10"
    Then the practice workflow feedback should be "Coupon applied"

  @TH-ED-021
  Scenario: Expired coupon is rejected
    When I apply coupon "EXPIRED10"
    Then the practice workflow feedback should be "Invalid or expired coupon"
