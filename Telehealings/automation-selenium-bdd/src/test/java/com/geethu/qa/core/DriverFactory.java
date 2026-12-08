package com.geethu.qa.core;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import java.time.Duration;

public final class DriverFactory {
    private static final ThreadLocal<WebDriver> DRIVER = new ThreadLocal<>();
    private DriverFactory() {}

    public static WebDriver getDriver() {
        WebDriver d = DRIVER.get();
        if (d == null) throw new IllegalStateException("WebDriver not initialized");
        return d;
    }

    public static void start() {
        if (DRIVER.get() != null) return;
        ChromeOptions options = new ChromeOptions();
        if (Boolean.parseBoolean(System.getProperty("headless", "true"))) {
            options.addArguments("--headless=new");
        }
        options.addArguments("--window-size=1440,900", "--disable-dev-shm-usage");
        WebDriver driver = new ChromeDriver(options); // Selenium Manager resolves ChromeDriver
        driver.manage().timeouts().implicitlyWait(Duration.ZERO);
        DRIVER.set(driver);
    }

    public static void stop() {
        WebDriver driver = DRIVER.get();
        try {
            if (driver != null) driver.quit();
        } finally {
            DRIVER.remove();
        }
    }
}
