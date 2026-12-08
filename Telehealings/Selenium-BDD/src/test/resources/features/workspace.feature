@regression
Feature: Therapist workspace

  @home
  Scenario: Home shows the upcoming sessions summary
    Given I open "home" as a signed-in therapist
    Then the portal displays "Upcoming Sessions"
    And the portal displays "No upcoming sessions."

  @clients
  Scenario: A new therapist sees the empty client list
    Given I open "clients" as a signed-in therapist
    Then the portal displays "No clients yet."

  @clients
  Scenario: An unavailable client profile shows an explanatory state
    Given I open "clients/missing-client" as a signed-in therapist
    Then the portal displays "Client not found."

  @sessions
  Scenario Outline: Session lists show the appropriate empty state
    Given I open "sessions?tab=<tab>" as a signed-in therapist
    Then the portal displays "<message>"

    Examples:
      | tab       | message               |
      | upcoming  | No upcoming sessions  |
      | completed | No completed sessions |

  @messages
  Scenario: Messages explain how the conversation list is populated
    Given I open "communications" as a signed-in therapist
    Then the portal displays "No conversations found"
    And the portal displays "No clients booked yet."

  @notifications
  Scenario: The unread filter shows a caught-up state
    Given I open "notifications" as a signed-in therapist
    Then the portal displays "No notifications yet."
    When I choose "Unread"
    Then the portal displays "You're all caught up."

  @tools
  Scenario: Search filters the tool library
    Given I open "tools" as a signed-in therapist
    When I enter "no-such-qa-tool" in the field "input[aria-label='Search tools']"
    Then the portal displays "No tools match"

  @payments
  Scenario: An approved therapist can review the earnings and transaction sections
    Given I open "payments" as a signed-in therapist
    Then the portal displays "Earnings Overview"
    And the portal displays "Recent Transactions"

  @payments @downloads
  Scenario: Export payment activity as a CSV
    Given I open "payments" as a signed-in therapist
    When I choose "Export CSV"
    Then the browser downloads the payments CSV

  @feedback
  Scenario: An empty feedback history is explained
    Given I open "feedback" as a signed-in therapist
    Then the portal displays "No feedback yet."

  @verification @unverified
  Scenario: A therapist can open the verification hub
    Given I open "verification" as a signed-in therapist
    Then the portal displays "Verify your profile"
    And the portal displays "Your progress"

  @verification @unverified
  Scenario: Sessions stay locked until the therapist is verified
    Given I open "sessions" as a signed-in therapist
    Then the portal displays "Get verified to unlock this page"
    When I choose "Start verification"
    Then the portal redirects to "verification"
    And the portal displays "Verify your profile"
