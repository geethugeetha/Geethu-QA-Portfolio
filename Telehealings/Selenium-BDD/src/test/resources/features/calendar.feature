@smoke @calendar
Feature: Therapist calendar

  Background:
    Given I open "calendar" as a signed-in therapist

  Scenario: Return to the current week after navigating
    When I advance the calendar one week
    Then the displayed week changes
    When I return the calendar to today
    Then the original week is displayed

  Scenario: Switch from week view to month view
    When I switch to the month view
    Then the calendar shows the month grid
