@smoke @login
Feature: Therapist login

  Scenario: A registered therapist signs in
    Given I open the therapist login page
    When I submit therapist credentials "qa.therapist@example.test" and "Therapy1!"
    Then I land on the therapist home page

  Scenario Outline: Invalid credentials display an error
    Given I open the therapist login page
    When I submit therapist credentials "<email>" and "<password>"
    Then login shows "<message>" in "<field>"

    Examples:
      | email                     | password  | message                   | field        |
      | plainaddress              | Therapy1! | valid email               | email-error  |
      | qa.therapist@example.test | Wrong123! | Invalid email or password | signin-error |

  Scenario: A new therapist can open registration
    Given I open the therapist login page
    When I open registration from login
    Then the registration form is displayed
