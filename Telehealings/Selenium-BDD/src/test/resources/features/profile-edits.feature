@regression @profile
Feature: Therapist profile editing

  Scenario: A saved biography survives a reload
    Given I open "profile?tab=personal" as a signed-in therapist
    When I activate portal control "profile-edit"
    And I enter "Updated QA biography" in the field "[data-testid='profile-bio']"
    And I activate portal control "profile-save"
    Then the portal shows the control "profile-edit"
    When I refresh the portal page
    Then the portal displays "Updated QA biography"

  Scenario: A cancelled biography edit is discarded
    Given I open "profile?tab=personal" as a signed-in therapist
    When I activate portal control "profile-edit"
    And I enter "Unsaved QA biography" in the field "[data-testid='profile-bio']"
    And I activate portal control "profile-cancel"
    And I activate portal control "profile-leave-save"
    Then the portal displays "QA therapist biography"

  Scenario: Session preferences display the rate and reset action
    Given I open "profile?tab=preferences" as a signed-in therapist
    Then the portal shows the control "profile-settings-defaults"

  @availability
  Scenario: A saved weekly schedule survives a reload
    Given I open "profile?tab=availability" as a signed-in therapist
    When I turn off Monday in the schedule
    And I activate portal control "profile-schedule-save"
    Then the portal hides the control "profile-schedule-save"
    When I refresh the portal page
    Then portal control "profile-day-toggle-1" has "aria-checked" set to "false"

  @availability
  Scenario: Vacation submission requires a date
    Given I open "profile?tab=availability" as a signed-in therapist
    When I activate portal control "profile-vacAddTriggerBtn"
    And I activate portal control "profile-vacation-manual"
    And I activate portal control "profile-vacSaveBtn"
    Then the portal shows the control "profile-vacation-error-start"
    And the portal shows the control "profile-vacation-error-end"

  @availability @vacation-save
  Scenario: A therapist can save and remove a vacation
    Given I open "profile?tab=availability" as a signed-in therapist
    When I request a two-day vacation starting tomorrow
    Then the portal shows the control "profile-vacation-qa-vacation-1"
    When I refresh the portal page
    Then the portal displays "QA vacation"
    When I activate portal control "profile-vacation-delete-qa-vacation-1"
    Then the portal hides the control "profile-vacation-qa-vacation-1"
