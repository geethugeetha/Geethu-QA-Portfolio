@regression @access
Feature: Therapist portal access and navigation

  Scenario Outline: Private portal areas require sign-in
    Given I open the public portal route "<area>"
    Then the portal redirects to "signIn"
    And the portal shows the control "signin-form"

    Examples:
      | area          |
      | calendar      |
      | clients       |
      | sessions      |
      | communications|
      | payments      |
      | profile       |

  Scenario: A signed-in therapist can sign out
    Given I open "home" as a signed-in therapist
    When I activate portal control "profile-menu-item"
    And I activate portal control "logout-menu-item"
    Then the portal redirects to "signIn"
    When I open the public portal route "home"
    Then the portal redirects to "signIn"
