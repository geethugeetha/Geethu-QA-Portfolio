@smoke @signup
Feature: Therapist registration

  Scenario: Registration terms require scrolling before acceptance
    Given I open the therapist registration page
    When I open the registration terms
    Then I must read the terms before accepting
    When I scroll through and accept the terms
    Then the terms checkbox is checked

  Scenario: A new therapist submits registration
    Given I open the therapist registration page
    When I complete and submit the therapist registration form
    Then I am prompted to check my email
