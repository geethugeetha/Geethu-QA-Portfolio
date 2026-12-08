package com.geethu.qa.pages;

import com.geethu.qa.core.DriverFactory;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import java.net.URL;
import java.time.Duration;
import java.util.Objects;

public class RegistrationPage {
    private final WebDriver driver = DriverFactory.getDriver();
    private final WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(10));

    // These selectors apply ONLY to the included DEMO fixture.
    // Replace them with inspected locators in an authorized Telehealings test environment.
    private final By name = By.id("name");
    private final By email = By.id("email");
    private final By birthDate = By.id("dob");
    private final By submit = By.id("register");
    private final By feedback = By.id("feedback");

    public void openDemo() {
        URL file = Objects.requireNonNull(
            getClass().getResource("/demo/registration.html"),
            "Missing demo/registration.html test fixture");
        driver.get(file.toExternalForm());
    }

    public void enter(String fullName, String emailAddress, String dob) {
        driver.findElement(name).clear();
        driver.findElement(name).sendKeys(fullName);
        driver.findElement(email).clear();
        driver.findElement(email).sendKeys(emailAddress);
        driver.findElement(birthDate).clear();
        if (!dob.isBlank()) driver.findElement(birthDate).sendKeys(dob);
    }

    public void submit() { driver.findElement(submit).click(); }
    public String message() {
        return wait.until(ExpectedConditions.visibilityOfElementLocated(feedback)).getText();
    }
}
