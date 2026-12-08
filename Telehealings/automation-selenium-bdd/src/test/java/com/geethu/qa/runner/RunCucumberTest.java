package com.geethu.qa.runner;

import io.cucumber.testng.AbstractTestNGCucumberTests;
import io.cucumber.testng.CucumberOptions;

@CucumberOptions(
    features = "src/test/resources/features",
    glue = {"com.geethu.qa.steps", "com.geethu.qa.hooks"},
    plugin = {
        "pretty",
        "html:target/cucumber-report.html",
        "json:target/cucumber.json"
    },
    monochrome = true
)
public class RunCucumberTest extends AbstractTestNGCucumberTests {
    // TestNG runs each Cucumber scenario via the inherited test method.
}
