@real @pending
Feature: Real Telehealings registration automation (requires authorization and actual locators)
  The local demo coverage above is not equivalent to this real application coverage.

  @TH-FN-002
  Scenario: Real application shows mandatory registration errors
    Given the real Telehealings registration page is open
    When I submit registration without required details on the real application
    Then the actual application should show mandatory field validation
