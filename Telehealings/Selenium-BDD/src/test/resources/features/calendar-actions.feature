@regression @calendar
Feature: Calendar actions

  Scenario: The blocked-time drawer opens and dismisses
    Given I open "calendar" as a signed-in therapist
    When I activate portal control "calBlockBtn"
    Then the portal shows the control "calBlockedDrawer"
    And the portal shows the control "calBlockedEmpty"
    When I activate portal control "calBlockedClose"
    Then the portal hides the control "calBlockedDrawer"

  Scenario: An empty calendar links to availability settings
    Given I open "calendar" as a signed-in therapist
    When I activate portal control "calUpdateAvailability"
    Then the portal redirects to "profile"
    And the schedule shows all seven days

  @blocked-time
  Scenario: A blocked time can be saved and removed
    Given I open "calendar" as a signed-in therapist
    When I activate portal control "calBlockBtn"
    And I activate portal control "calAddBlock"
    And I set the next working day as the blocked date
    And I enter "10:00" in the field "[data-testid='calBlockFrom']"
    And I enter "11:00" in the field "[data-testid='calBlockTo']"
    And I activate portal control "calBlockSave"
    Then the portal shows the control "calBlockedItem"
    When I activate portal control "calDeleteBlock"
    Then the portal hides the control "calBlockedItem"
