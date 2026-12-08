@smoke @profile
Feature: Therapist profile

  Scenario: A therapist can view their personal details and schedule
    Given I open "profile?tab=personal" as a signed-in therapist
    Then I see the therapist name and biography
    When I open the availability profile tab
    Then the schedule shows all seven days
