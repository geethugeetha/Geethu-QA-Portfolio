@regression @sessions
Feature: Unavailable sessions

  Scenario Outline: An unavailable session returns the therapist to the sessions list
    Given I open "sessions/missing-session/<stage>" as a signed-in therapist
    Then the portal redirects to "sessions"

    Examples:
      | stage   |
      | prepare |
      | call    |
      | summary |
