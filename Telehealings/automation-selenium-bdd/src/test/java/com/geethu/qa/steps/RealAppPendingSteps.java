package com.geethu.qa.steps;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;
import io.cucumber.java.PendingException;

public class RealAppPendingSteps {
    @Given("the real Telehealings registration page is open")
    public void openRealApp() {
        throw new PendingException("Configure approved TEST_BASE_URL, approved test user, and real locators first.");
    }

    @When("I submit registration without required details on the real application")
    public void submitBlank() {
        throw new PendingException("Implement against the real page after locator inspection.");
    }

    @Then("the actual application should show mandatory field validation")
    public void checkValidation() {
        throw new PendingException("Record verified assertion from current acceptance criteria.");
    }
}
