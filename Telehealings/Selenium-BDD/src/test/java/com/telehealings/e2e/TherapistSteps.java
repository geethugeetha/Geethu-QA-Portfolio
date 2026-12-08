package com.telehealings.e2e;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.DayOfWeek;
import java.time.Duration;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.temporal.TemporalAdjusters;
import java.util.Map;
import java.util.Set;

import io.cucumber.java.After;
import io.cucumber.java.Before;
import io.cucumber.java.Scenario;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.openqa.selenium.By;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebDriverException;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.support.ui.WebDriverWait;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;

public class TherapistSteps {
    private static final HttpClient FIXTURE_CLIENT = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(5))
            .build();
    private WebDriver driver;
    private PortalPage page;
    private String originalPeriod;
    private Path downloads;

    @Before
    public void startBrowser(Scenario scenario) throws Exception {
        URI baseUrl = URI.create(System.getProperty("baseUrl", "http://127.0.0.1:3000"));
        if (!"http".equals(baseUrl.getScheme()) || baseUrl.getHost() == null
                || !Set.of("localhost", "127.0.0.1").contains(baseUrl.getHost())
                || baseUrl.getUserInfo() != null) {
            throw new IllegalArgumentException("Set baseUrl to the local Selenium QA server.");
        }
        String dataset = "empty";
        if (scenario.getSourceTagNames().contains("@populated")) dataset = "populated";
        if (scenario.getSourceTagNames().contains("@unverified")) dataset = "unverified";
        var reset = HttpRequest.newBuilder(URI.create("http://127.0.0.1:4317/__selenium/reset?dataset=" + dataset))
                .timeout(Duration.ofSeconds(5))
                .POST(HttpRequest.BodyPublishers.noBody())
                .build();
        assertEquals(204, FIXTURE_CLIENT.send(reset, HttpResponse.BodyHandlers.discarding()).statusCode(),
                "The local Selenium fixture API must be running");
        ChromeOptions options = new ChromeOptions();
        options.addArguments("--window-size=1440,1000");
        if (Boolean.parseBoolean(System.getProperty("headless", "true"))) {
            options.addArguments("--headless=new");
        }
        if (scenario.getSourceTagNames().contains("@downloads")) {
            downloads = Files.createTempDirectory("telehealings-selenium-");
            options.setExperimentalOption("prefs", Map.of(
                    "download.default_directory", downloads.toString(),
                    "download.prompt_for_download", false));
        }
        driver = new ChromeDriver(options);
        page = new PortalPage(driver, baseUrl);
    }

    @After
    public void stopBrowser(Scenario scenario) throws Exception {
        try {
            if (driver != null && scenario.isFailed()) {
                try {
                    scenario.attach(((TakesScreenshot) driver).getScreenshotAs(OutputType.BYTES),
                            "image/png", "Browser at failure");
                } catch (WebDriverException error) {
                    scenario.log("Screenshot unavailable: " + error.getMessage());
                }
            }
        } finally {
            try {
                if (driver != null) driver.quit();
            } finally {
                if (downloads != null) {
                    try (var files = Files.newDirectoryStream(downloads)) {
                        for (Path file : files) Files.deleteIfExists(file);
                    }
                    Files.deleteIfExists(downloads);
                }
            }
        }
    }

    @Then("the browser downloads the payments CSV")
    public void verifyPaymentsCsv() throws Exception {
        Path file = downloads.resolve("telehealings-payments.csv");
        new WebDriverWait(driver, Duration.ofSeconds(15)).until(browser -> Files.isRegularFile(file));
        try (var lines = Files.lines(file)) {
            assertEquals("\"Date\",\"Type\",\"Client\",\"Amount (INR)\",\"Status\"",
                    lines.findFirst().orElseThrow());
        }
    }

    @Given("I open the therapist login page")
    public void openLogin() {
        page.open("signIn");
        page.visible("signin-form");
    }

    @Given("I open the therapist registration page")
    public void openRegistration() {
        page.open("signUp");
        page.visible("signup-form");
    }

    @Given("I open {string} as a signed-in therapist")
    public void openAsTherapist(String path) {
        page.openAsTherapist(path);
    }

    @When("I set the next working day as the blocked date")
    public void selectBlockedDate() {
        LocalDate today = LocalDate.now();
        LocalDate tomorrow = today.plusDays(1);
        LocalDate workingDay = tomorrow.getDayOfWeek().getValue() <= DayOfWeek.FRIDAY.getValue()
                ? tomorrow : tomorrow.with(TemporalAdjusters.next(DayOfWeek.MONDAY));
        page.click("calBlockDate");
        page.see(By.cssSelector("[data-testid='calBlockDate-picker']"));
        By day = By.cssSelector("[data-testid='calendar-day'][data-date='" + workingDay + "']");
        if (!YearMonth.from(today).equals(YearMonth.from(workingDay)) && !page.displayed(day)) {
            page.click("calendar-next-month");
        }
        page.click(day);
    }

    @When("I request a two-day vacation starting tomorrow")
    public void requestVacation() {
        LocalDate tomorrow = LocalDate.now().plusDays(1);
        page.click("profile-vacAddTriggerBtn");
        page.click("profile-vacation-date-" + tomorrow);
        page.click("profile-vacation-date-" + tomorrow.plusDays(1));
        page.fill(By.cssSelector("[data-testid='profile-vacReason']"), "QA vacation");
        page.click("profile-vacSaveBtn");
    }

    @Given("I open the public portal route {string}")
    public void openPublicRoute(String path) {
        page.open(path);
    }

    @When("I choose {string}")
    public void choose(String label) {
        String exactLabel = "normalize-space(.)=\"" + label + "\"";
        page.click(By.xpath("//*[self::button or self::a or @role='tab' or @role='option']"
                + "[" + exactLabel + " or ./span[" + exactLabel + "]]"));
    }

    @When("I enter {string} in the field {string}")
    public void fillField(String text, String selector) {
        page.fill(By.cssSelector(selector), text);
    }

    @When("I activate portal control {string}")
    public void clickControl(String id) {
        page.click(id);
    }

    @When("I refresh the portal page")
    public void refreshPage() {
        page.refresh();
    }

    @Then("the portal displays {string}")
    public void seeText(String text) {
        page.seeText(text);
    }

    @Then("the portal shows the control {string}")
    public void seeControl(String id) {
        page.visible(id);
    }

    @Then("the portal hides the control {string}")
    public void hideControl(String id) {
        page.hidden(id);
    }

    @Then("portal control {string} has {string} set to {string}")
    public void controlAttribute(String id, String attribute, String value) {
        page.attributeIs(id, attribute, value);
    }

    @Then("the portal redirects to {string}")
    public void pathIs(String path) {
        page.pathIs("/en/therapist/" + path);
    }

    @When("I submit therapist credentials {string} and {string}")
    public void submitCredentials(String email, String password) {
        page.type("email", email);
        page.type("password", password);
        page.click("sign-in-submit");
    }

    @Then("login shows {string} in {string}")
    public void loginError(String message, String field) {
        page.textContains(field, message);
    }

    @Then("I land on the therapist home page")
    public void homePage() {
        page.pathIs("/en/therapist/home");
    }

    @When("I open registration from login")
    public void followRegistrationLink() {
        page.click("create-account");
    }

    @Then("the registration form is displayed")
    public void registrationForm() {
        page.visible("signup-form");
        page.pathIs("/en/therapist/signUp");
    }

    @When("I open the registration terms")
    public void openTerms() {
        page.click("signup-terms-link");
        page.visible("signup-terms-dialog");
    }

    @Then("I must read the terms before accepting")
    public void termsRequireScroll() {
        assertFalse(page.visible("signup-terms-accept").isEnabled());
    }

    @When("I scroll through and accept the terms")
    public void acceptTerms() {
        page.scrollToBottom("signup-terms-content");
        page.click("signup-terms-accept");
    }

    @Then("the terms checkbox is checked")
    public void termsAccepted() {
        page.attributeIs("accept-terms-checkbox", "data-state", "checked");
    }

    @When("I complete and submit the therapist registration form")
    public void submitRegistration() {
        page.type("signup-firstName", "Alice");
        page.type("signup-lastName", "Tester");
        page.type("signup-email", "alice.therapist@example.test");
        page.type("signup-dateOfBirth", "15-06-1990");
        page.type("signup-password", "Therapy1!");
        page.type("signup-confirmPassword", "Therapy1!");
        openTerms();
        acceptTerms();
        page.click("sign-up-submit");
    }

    @Then("I am prompted to check my email")
    public void checkEmail() {
        page.visible("signup-check-email-dialog");
    }

    @When("I advance the calendar one week")
    public void advanceWeek() {
        originalPeriod = page.visible("calWeekLabel").getText();
        page.click("calNext");
    }

    @Then("the displayed week changes")
    public void weekChanges() {
        page.periodChanged(originalPeriod);
    }

    @When("I return the calendar to today")
    public void goToToday() {
        page.click("calToday");
    }

    @Then("the original week is displayed")
    public void originalWeek() {
        page.textContains("calWeekLabel", originalPeriod);
    }

    @When("I switch to the month view")
    public void switchToMonth() {
        page.click("viewMonthBtn");
    }

    @Then("the calendar shows the month grid")
    public void monthGrid() {
        page.attributeIs("viewMonthBtn", "aria-selected", "true");
        page.visible("calMonthGrid");
    }

    @Then("I see the therapist name and biography")
    public void profileDetails() {
        page.textContains("profile-name", "QA Tester");
        page.textContains("profile-field-bio", "QA therapist biography");
    }

    @When("I open the availability profile tab")
    public void openAvailabilityTab() {
        page.click("profile-tabs-availability");
    }

    @Then("the schedule shows all seven days")
    public void scheduleDays() {
        for (int day = 0; day < 7; day++) {
            page.visible("profile-day-" + day);
        }
    }

    @When("I turn off Monday in the schedule")
    public void disableMonday() {
        page.attributeIs("profile-day-toggle-1", "aria-checked", "true");
        page.click("profile-day-toggle-1");
        page.attributeIs("profile-day-toggle-1", "aria-checked", "false");
    }

    @When("I cancel my schedule changes")
    public void cancelSchedule() {
        page.click("profile-schedule-cancel");
    }

    @Then("Monday is still enabled")
    public void mondayEnabled() {
        page.attributeIs("profile-day-toggle-1", "aria-checked", "true");
    }

    @Given("the content library has loaded")
    public void contentLibrary() {
        page.visible("contents-card-mine-live");
        page.visible("contents-card-other-0");
    }

    @When("I open the platform sleep guide")
    public void previewSleepGuide() {
        page.click(By.cssSelector("[data-testid='contents-card-other-0'] [data-testid='contents-card-open']"));
    }

    @When("I use the {string} action on the new article")
    public void useNewArticleAction(String action) {
        page.click(By.cssSelector("[data-testid='contents-card-qa-created-1'] [data-testid='" + action + "']"));
    }

    @When("I open the matching client profile")
    public void openClientProfile() {
        page.click(By.cssSelector(".brand-clients__tile[href$='/clients/42']"));
    }

    @When("I open Jordan's conversation")
    public void openConversation() {
        page.click(By.xpath("//button[contains(@class,'conv')][.//span[normalize-space(.)='Jordan Fixture']]"));
    }

    @When("I send the conversation message")
    public void sendMessage() {
        page.click(By.cssSelector("button[aria-label='Send message']"));
    }

    @When("I search the content library for {string}")
    public void searchContent(String search) {
        page.type("contents-page-toolbar-search", search);
    }

    @Then("only the breathing exercise is displayed")
    public void searchResults() {
        page.hidden("contents-card-other-0");
        page.textContains("contents-card-mine-live", "Breathing exercise");
    }
}
