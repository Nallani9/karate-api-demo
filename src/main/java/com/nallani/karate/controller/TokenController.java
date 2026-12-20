package com.nallani.karate.controller;

import com.nallani.karate.model.TokenRequest;
import com.nallani.karate.model.TokenResponse;
import com.nallani.karate.model.UserResponse;
import com.nallani.karate.model.UsersListRequest;
import com.nallani.karate.model.UsersListResponse;
import com.nallani.karate.service.TokenService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;

@RestController
public class TokenController {
  private final TokenService service;

  public TokenController(TokenService service) {
    this.service = service;
  }

  @PostMapping(
      path = "/oauth/v1",
      consumes = MediaType.APPLICATION_FORM_URLENCODED_VALUE,
      produces = MediaType.APPLICATION_JSON_VALUE)
  public TokenResponse postToken(
      @RequestParam("client_id") @NotBlank String clientId,
      @RequestParam("client_secret") @NotBlank String clientSecret,
      @RequestParam("grant_type") @NotBlank String grantType) {
    return new TokenResponse(service.token());
  }

  @PostMapping(
      path = "/oauth/v2",
      consumes = MediaType.APPLICATION_FORM_URLENCODED_VALUE,
      produces = MediaType.APPLICATION_JSON_VALUE)
  public TokenResponse postTokenBody(@Valid @ModelAttribute TokenRequest tokenRequest) {
    return new TokenResponse(service.token());
  }

  @GetMapping(path = "/get-user", produces = MediaType.APPLICATION_JSON_VALUE)
  public UserResponse getUser(
      @RequestHeader("AppId") String appId,
      @RequestHeader("AppName") String appName,
      @RequestHeader("id") String id,
      @RequestHeader("REQ-ID") String reqId,
      @RequestHeader("userId") String userId) {
    return new UserResponse(userId, appId);
  }

  @PostMapping(
      path = "/get-users-list",
      consumes = MediaType.APPLICATION_JSON_VALUE,
      produces = MediaType.APPLICATION_JSON_VALUE)
  public UsersListResponse getUserList(
      @RequestHeader("AppId") String appId,
      @RequestHeader("AppName") String appName,
      @RequestHeader("id") String id,
      @RequestHeader("REQ-ID") String reqId,
      @RequestBody UsersListRequest input) {
    return new UsersListResponse(input.users(), appId);
  }
}
