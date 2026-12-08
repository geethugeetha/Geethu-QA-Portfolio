@smoke @availability
Feature: Therapist availability

  Scenario: Cancelling a schedule edit restores Monday
    Given I open "profile?tab=availability" as a signed-in therapist
    When I turn off Monday in the schedule
    And I cancel my schedule changes
    Then Monday is still enabled
