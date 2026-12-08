@real @smoke @ui @readonly
Feature: Read-only Telehealings therapist sign-in page smoke
  This scenario opens the real public sign-in URL only after explicit opt-in.
  It does not enter credentials, submit forms, or verify authenticated login.

  Scenario: Therapist sign-in page is reachable and renders text
    Given I open the authorized Telehealings therapist sign-in page
    Then the therapist sign-in route should load
    And the sign-in page should contain visible text
