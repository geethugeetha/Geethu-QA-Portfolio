package com.geethu.qa.steps;

import com.geethu.qa.core.TestEnvironment;
import com.geethu.qa.pages.RealTherapistSignInPage;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import org.testng.Assert;

/** Opt-in smoke checks only: no sign-in, test accounts or data changes. */
public class RealSignInSmokeSteps {
    private RealTherapistSignInPage page;

    @Given("I open the authorized Telehealings therapist sign-in page")
    public void openSignIn() {
        page = new RealTherapistSignInPage();
        page.open(TestEnvironment.requiredTestBaseUrl());
    }

    @Then("the therapist sign-in route should load")
    public void verifyRoute() {
        Assert.assertTrue(page.isSignInRouteLoaded(),
            "Expected therapist sign-in URL; got another route or redirect.");
    }

    @Then("the sign-in page should contain visible text")
    public void verifyContent() {
        Assert.assertTrue(page.hasVisiblePageContent(),
            "Page body contains no visible text; inspect rendering and access restrictions.");
    }
}
