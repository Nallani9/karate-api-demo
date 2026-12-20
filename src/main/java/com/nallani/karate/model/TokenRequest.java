package com.nallani.karate.model;

import jakarta.validation.constraints.NotBlank;

public record TokenRequest(
    @NotBlank String clientId,
    @NotBlank String clientSecret,
    @NotBlank String grantType,
    String scope) {}
