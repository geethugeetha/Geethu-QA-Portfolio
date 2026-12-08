package com.geethu.qa.pages;

import com.geethu.qa.core.DriverFactory;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import java.net.URL;
import java.time.Duration;
import java.util.Objects;

/** Page object for the included local fictional practice page only. */
public final class WorkflowPracticePage {
    private final WebDriver driver=DriverFactory.getDriver();
    private final WebDriverWait wait=new WebDriverWait(driver,Duration.ofSeconds(10));
    public void open() {
        URL file=Objects.requireNonNull(getClass().getResource("/demo/workflows.html"));
        driver.get(file.toExternalForm());
    }
    private void type(String id,String value) {
        driver.findElement(By.id(id)).clear();
        driver.findElement(By.id(id)).sendKeys(value);
    }
    private void click(String id) {driver.findElement(By.id(id)).click();}
    private String feedback(String id) {
        return wait.until(ExpectedConditions.visibilityOfElementLocated(By.id(id))).getText();
    }
    public String addAvailability(String start,String end) {
        type("slot-start",start);type("slot-end",end);click("add-slot");
        return feedback("availability-result");
    }
    public String blockTime(){click("block-slot");return feedback("calendar-result");}
    public String undoBlock(){click("undo-block");return feedback("calendar-result");}
    public String book(String slot){type("booking-slot",slot);click("book-slot");return feedback("booking-result");}
    public String joinAt(String minute){type("join-offset",minute);click("join-check");return feedback("join-result");}
    public String send(String message){type("message-text",message);click("send-message");return feedback("message-result");}
    public String applyCoupon(String code){type("coupon-code",code);click("apply-coupon");return feedback("coupon-result");}
}
