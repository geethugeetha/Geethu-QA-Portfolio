@smoke @contents
Feature: Therapist content library

  Scenario: Search for a post by title without regard to case
    Given I open "contents" as a signed-in therapist
    And the content library has loaded
    When I search the content library for "BREATHING"
    Then only the breathing exercise is displayed
