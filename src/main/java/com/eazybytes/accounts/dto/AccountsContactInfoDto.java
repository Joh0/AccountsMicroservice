package com.eazybytes.accounts.dto;

import org.springframework.boot.context.properties.ConfigurationProperties;

import java.util.List;
import java.util.Map;

@ConfigurationProperties(prefix = "accounts")
public record AccountsContactInfoDto(String message, Map<String, String> contactDetails, List<String> onCallSupport) {
    // This is for configuration
    // Record class has attributes as final
    // Only Getter, no Setter
    // This is to get configuration information from application.yaml and send it as the request body for a GET request.
}
