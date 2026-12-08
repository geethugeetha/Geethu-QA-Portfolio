@regression @populated
Feature: Therapist workspace with client activity

  @sessions
  Scenario: Review preparation notes in a scheduled session lobby
    Given I open "sessions/32111111-1111-4111-8111-111111111111/prepare" as a signed-in therapist
    Then the portal displays "Session lobby"
    And the portal displays "Jordan Fixture"
    And the portal displays "Bring the completed grounding worksheet."

  @sessions
  Scenario: Save a completed session's clinical note as a draft
    Given I open "sessions/32111111-1111-4111-8111-222222222222/summary" as a signed-in therapist
    When I enter "Fixture clinical note for the completed session." in the field "div[data-placeholder][contenteditable='true']"
    And I choose "Save Draft"
    Then the portal redirects to "sessions"
    When I open "sessions/32111111-1111-4111-8111-222222222222/summary" as a signed-in therapist
    Then the portal displays "Fixture clinical note for the completed session."
    And the portal displays "Draft saved"

  @messages
  Scenario: Send a message to an existing client
    Given I open "communications" as a signed-in therapist
    When I open Jordan's conversation
    And I enter "Here is your fixture follow-up message." in the field "textarea"
    And I send the conversation message
    Then the portal displays "Here is your fixture follow-up message."
    When I refresh the portal page
    And I open Jordan's conversation
    Then the portal displays "Here is your fixture follow-up message."

  @clients @client-history
  Scenario: Search and open a client's profile
    Given I open "clients" as a signed-in therapist
    When I enter "Jordan" in the field "input[aria-label='Search clients']"
    Then the portal displays "Jordan Fixture"
    When I open the matching client profile
    Then the portal redirects to "clients/42"
    And the portal displays "Jordan Fixture"
    When I choose "Session History"
    Then the portal displays "No session history recorded yet."
    When I choose "Clinical Notes"
    Then the portal displays "No clinical notes yet."

  @clients
  Scenario: Searching for an unknown client shows a no-match message
    Given I open "clients" as a signed-in therapist
    When I enter "Missing QA Client" in the field "input[aria-label='Search clients']"
    Then the portal displays "No clients match your search."

  @notifications
  Scenario: Mark notifications as read
    Given I open "notifications" as a signed-in therapist
    Then the portal displays "Fixture appointment reminder"
    When I choose "Mark all as read"
    And I choose "Unread"
    Then the portal displays "You're all caught up."
    When I refresh the portal page
    And I choose "Unread"
    Then the portal displays "You're all caught up."

  @feedback
  Scenario: Reply to client feedback
    Given I open "feedback" as a signed-in therapist
    Then the portal displays "I felt heard during the appointment."
    When I choose "Reply"
    And I enter "Thank you for taking the time to share your feedback." in the field "textarea"
    And I choose "Save reply"
    Then the portal displays "Thank you for taking the time to share your feedback."
    When I refresh the portal page
    Then the portal displays "Thank you for taking the time to share your feedback."
