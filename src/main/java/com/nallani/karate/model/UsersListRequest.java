package com.nallani.karate.model;

import java.util.List;

public record UsersListRequest(List<String> users, String details) {}
