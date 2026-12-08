package com.geethu.qa.steps;

import com.geethu.qa.pages.WorkflowPracticePage;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.When;
import io.cucumber.java.en.Then;
import org.testng.Assert;

public class WorkflowPracticeSteps {
    private WorkflowPracticePage page;
    private String lastFeedback;
    @Given("the fictional workflow practice page is open")
    public void open() {page=new WorkflowPracticePage();page.open();}
    @When("I add an availability slot from {string} to {string}")
    public void add(String start,String end) {lastFeedback=page.addAvailability(start,end);}
    @When("I block calendar time")
    public void block(){lastFeedback=page.blockTime();}
    @When("I undo the calendar block")
    public void undo(){lastFeedback=page.undoBlock();}
    @When("I book the slot {string}")
    public void book(String slot){lastFeedback=page.book(slot);}
    @When("I check joining at minute {string} relative to session start")
    public void join(String minute){lastFeedback=page.joinAt(minute);}
    @When("I send the message {string}")
    public void send(String value){lastFeedback=page.send(value);}
    @When("I apply coupon {string}")
    public void coupon(String value){lastFeedback=page.applyCoupon(value);}
    @Then("the practice workflow feedback should be {string}")
    public void verify(String expected){Assert.assertEquals(lastFeedback,expected);}
}
