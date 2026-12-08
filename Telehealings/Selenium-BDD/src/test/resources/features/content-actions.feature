@regression @contents
Feature: Content browsing and creation

  Scenario: A published article can be previewed
    Given I open "contents" as a signed-in therapist
    And the content library has loaded
    When I open the platform sleep guide
    Then the portal shows the control "contents-preview-dialog"
    And the portal displays "Sleep guide"

  Scenario: A therapist can open the article editor
    Given I open "contents" as a signed-in therapist
    When I activate portal control "contents-page-newPost"
    And I activate portal control "contents-type-article"
    Then the portal shows the control "contents-form-dialog"
    And the portal shows the control "contents-article-editor"

  Scenario: Clearing a search restores matching posts
    Given I open "contents" as a signed-in therapist
    And the content library has loaded
    When I search the content library for "no-such-qa-post"
    And I activate portal control "contents-page-empty-clearFilters"
    Then the content library has loaded

  Scenario: A saved draft can be edited, published, and deleted
    Given I open "contents" as a signed-in therapist
    When I activate portal control "contents-page-newPost"
    And I activate portal control "contents-type-article"
    And I enter "QA grounding techniques" in the field "[data-testid='contents-title']"
    And I enter "Notice your breathing and name five things you can see around you." in the field "[data-testid='contents-article-editor'][contenteditable='true']"
    And I activate portal control "contents-form-topic-stress"
    And I activate portal control "contents-form-form-saveDraft"
    Then the portal hides the control "contents-form-dialog"
    When I refresh the portal page
    And I activate portal control "contents-tabs-draft"
    Then the portal displays "QA grounding techniques"
    When I use the "contents-page-card-edit" action on the new article
    And I enter "QA revised grounding article" in the field "[data-testid='contents-title']"
    And I activate portal control "contents-form-form-saveDraft"
    Then the portal hides the control "contents-form-dialog"
    And the portal displays "QA revised grounding article"
    When I use the "contents-page-card-publish" action on the new article
    Then the portal hides the control "contents-card-qa-created-1"
    When I activate portal control "contents-tabs-mine"
    Then the portal displays "QA revised grounding article"
    When I use the "contents-page-ct-menu" action on the new article
    And I activate portal control "contents-menu-delete"
    And I activate portal control "confirm-dialog-confirm"
    Then the portal hides the control "contents-card-qa-created-1"
