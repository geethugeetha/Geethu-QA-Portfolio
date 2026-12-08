package com.telehealings.e2e;

import java.net.URI;
import java.time.Duration;
import java.util.regex.Pattern;

import org.openqa.selenium.By;
import org.openqa.selenium.Cookie;
import org.openqa.selenium.ElementClickInterceptedException;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

final class PortalPage {
    private final WebDriver driver;
    private final WebDriverWait wait;
    private final URI baseUrl;
    private boolean fixtureSessionStarted;

    PortalPage(WebDriver driver, URI baseUrl) {
        this.driver = driver;
        this.baseUrl = baseUrl;
        wait = new WebDriverWait(driver, Duration.ofSeconds(45));
    }

    void open(String path) {
        driver.get(baseUrl.resolve("/en/therapist/" + path).toString());
    }

    void openAsTherapist(String path) {
        if (!fixtureSessionStarted) {
            open("signIn");
            String token = """
                    {"token":"qa-token","refreshToken":"qa-refresh","tokenExpires":%d}
                    """.formatted(System.currentTimeMillis() + 3_600_000).strip();
            // Encode the value as the browser's js-cookie client does.
            String encoded = (String) ((JavascriptExecutor) driver)
                    .executeScript("return encodeURIComponent(arguments[0]);", token);
            driver.manage().addCookie(new Cookie.Builder("auth-token-data", encoded).path("/").build());
            fixtureSessionStarted = true;
        }
        open(path);
    }

    WebElement visible(String id) {
        return wait.until(ExpectedConditions.visibilityOfElementLocated(testId(id)));
    }

    void hidden(String id) {
        wait.until(ExpectedConditions.invisibilityOfElementLocated(testId(id)));
    }

    void click(String id) {
        click(testId(id));
    }

    void type(String id, String value) {
        WebElement input = wait.until(ExpectedConditions.elementToBeClickable(testId(id)));
        input.sendKeys(value, Keys.TAB);
    }

    void fill(By selector, String value) {
        WebElement input = wait.until(ExpectedConditions.elementToBeClickable(selector));
        input.sendKeys(Keys.chord(Keys.CONTROL, "a"), value, Keys.TAB);
    }

    void click(By selector) {
        wait.until(driver -> {
            try {
                var candidate = driver.findElements(selector).stream()
                        .filter(element -> element.isDisplayed() && element.isEnabled())
                        .findFirst();
                if (candidate.isEmpty()) return false;
                candidate.get().click();
                return true;
            } catch (StaleElementReferenceException | ElementClickInterceptedException error) {
                return false;
            }
        });
    }

    void see(By selector) {
        wait.until(ExpectedConditions.visibilityOfElementLocated(selector));
    }

    boolean displayed(By selector) {
        return driver.findElements(selector).stream().anyMatch(WebElement::isDisplayed);
    }

    void seeText(String text) {
        wait.until(ExpectedConditions.textToBePresentInElementLocated(By.tagName("body"), text));
    }

    void refresh() {
        driver.navigate().refresh();
    }

    void scrollToBottom(String id) {
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].scrollTop = arguments[0].scrollHeight;", visible(id));
    }

    void pathIs(String path) {
        wait.until(ExpectedConditions.urlMatches(
                "^" + Pattern.quote(baseUrl.resolve(path).toString()) + "(?:[?#].*)?$"));
    }

    void textContains(String id, String text) {
        wait.until(ExpectedConditions.textToBePresentInElementLocated(testId(id), text));
    }

    void periodChanged(String original) {
        wait.until(driver -> !original.equals(driver.findElement(testId("calWeekLabel")).getText()));
    }

    void attributeIs(String id, String name, String value) {
        wait.until(ExpectedConditions.attributeToBe(testId(id), name, value));
    }

    private static By testId(String id) {
        return By.cssSelector("[data-testid=\"" + id + "\"]");
    }
}
