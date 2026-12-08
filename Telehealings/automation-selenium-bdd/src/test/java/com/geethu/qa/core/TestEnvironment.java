package com.geethu.qa.core;

import java.net.URI;

/** Approved non-production environment configuration. Never store passwords in source control. */
public final class TestEnvironment {
    private TestEnvironment() {}
    public static String requiredTestBaseUrl() {
        String value=System.getenv("TEST_BASE_URL");
        if(value==null||value.isBlank())
            throw new IllegalStateException("Set TEST_BASE_URL to an approved non-production environment.");
        URI url=URI.create(value);
        if(!"https".equalsIgnoreCase(url.getScheme())||url.getHost()==null)
            throw new IllegalArgumentException("TEST_BASE_URL must be an absolute HTTPS URL.");
        if(!"true".equalsIgnoreCase(System.getenv("ALLOW_REAL_APP_TESTS")))
            throw new IllegalStateException("Explicit opt-in needed: ALLOW_REAL_APP_TESTS=true.");
        return value;
    }
    public static String requiredUser() {return requiredSecret("TEST_QA_USER");}
    public static String requiredPassword() {return requiredSecret("TEST_QA_PASSWORD");}
    private static String requiredSecret(String name) {
        String value=System.getenv(name);
        if(value==null||value.isBlank()) throw new IllegalStateException(name+" environment variable missing.");
        return value;
    }
}
