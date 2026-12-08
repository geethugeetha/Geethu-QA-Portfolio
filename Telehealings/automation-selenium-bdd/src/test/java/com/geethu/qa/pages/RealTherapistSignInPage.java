package com.geethu.qa.pages;

import com.geethu.qa.core.DriverFactory;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import java.time.Duration;

/**
 * READ-ONLY public sign-in page smoke object.
 * We could not inspect the production DOM; no guessed form locators or login interactions.
 */
public final class RealTherapistSignInPage {
    private final WebDriver driver = DriverFactory.getDriver();
    private final WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(20));

    public void open(String authorizedSignInUrl) {
        driver.get(authorizedSignInUrl);
        wait.until(ExpectedConditions.presenceOfElementLocated(By.tagName("body")));
    }

    public boolean isSignInRouteLoaded() {
        String url = driver.getCurrentUrl();
        return url != null && url.contains("/therapist/signIn");
    }

    public boolean hasVisiblePageContent() {
        return !driver.findElement(By.tagName("body")).getText().trim().isEmpty();
    }
}
