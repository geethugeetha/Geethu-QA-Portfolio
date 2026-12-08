@demo @ui @registration
Feature: Telehealings-inspired registration validation on a local DEMO page
  This fixture demonstrates a test framework; it does NOT test the real Telehealings system.

  Background:
    Given the local registration practice page is open

  @TH-FN-001
  Scenario: Valid therapist registration
    When I register with name "Demo Therapist", email "new@example.test", and date of birth "1995-05-10"
    Then the registration feedback should be "Registration successful"

  @TH-FN-002
  Scenario: Mandatory field validation
    When I register with name "", email "", and date of birth ""
    Then the registration feedback should be "Name, email and date of birth are required"

  @TH-FN-003
  Scenario: Invalid email format
    When I register with name "Demo Therapist", email "invalid-email", and date of birth "1995-05-10"
    Then the registration feedback should be "Enter a valid email address"

  @TH-FN-004
  Scenario: Duplicate email validation
    When I register with name "Demo Therapist", email "existing@example.test", and date of birth "1995-05-10"
    Then the registration feedback should be "Email already registered"

  @TH-FN-006
  Scenario: Underage registration rejected
    When I register with name "Demo Therapist", email "minor@example.test", and date of birth "2012-05-10"
    Then the registration feedback should be "Therapist must be at least 18 years old"
