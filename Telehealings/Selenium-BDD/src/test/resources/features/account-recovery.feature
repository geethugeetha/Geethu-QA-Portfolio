@regression @account
Feature: Therapist account recovery

  Scenario: Request a password reset link
    Given I open the public portal route "forgot-password"
    When I enter "qa.therapist@example.test" in the field "input[name='email']"
    And I choose "Send Reset Link"
    Then the portal displays "Reset link has been sent to your email"

  Scenario: Submit a new password from a reset link
    Given I open the public portal route "password-change?hash=qa-reset-link"
    When I enter "NewTherapy2!" in the field "input[name='password']"
    And I enter "NewTherapy2!" in the field "input[name='passwordConfirmation']"
    And I choose "Set new password"
    Then the portal redirects to "signIn"

  Scenario: An incomplete email confirmation link returns to sign-in
    Given I open the public portal route "confirm-email"
    Then the portal redirects to "signIn"
    And the portal shows the control "signin-verify-banner"

  Scenario: Confirm a newly registered email address
    Given I open the public portal route "confirm-email?hash=qa-email-confirmation"
    Then the portal redirects to "signIn"
    And the portal shows the control "signin-confirmed-banner"

  Scenario: Confirm a changed email address while signed out
    Given I open the public portal route "confirm-new-email?hash=qa-new-email-confirmation"
    Then the portal redirects to "signIn"

  Scenario: Privacy information is accessible while signed out
    Given I open the public portal route "privacy-policy"
    Then the portal displays "Privacy Policy"
