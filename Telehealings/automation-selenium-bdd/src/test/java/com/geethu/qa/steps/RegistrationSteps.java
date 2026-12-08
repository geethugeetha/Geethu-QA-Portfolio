package com.geethu.qa.steps;

import com.geethu.qa.pages.RegistrationPage;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;
import org.testng.Assert;

public class RegistrationSteps {
    private RegistrationPage page;

    @Given("the local registration practice page is open")
    public void openRegistration() {
        page = new RegistrationPage();
        page.openDemo();
    }

    @When("I register with name {string}, email {string}, and date of birth {string}")
    public void enterDetails(String name, String email, String dob) {
        page.enter(name, email, dob);
        page.submit();
    }

    @Then("the registration feedback should be {string}")
    public void verifyMessage(String expected) {
        Assert.assertEquals(page.message(), expected);
    }
}
