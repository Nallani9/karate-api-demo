# Karate API demo

This Spring Boot sample issues random fixture tokens and echoes user data. It does not authenticate clients or validate bearer tokens. Never send real credentials to it.

Run `./mvnw clean verify` or `.\mvnw.cmd clean verify` on Windows with JDK 21. The build starts the app on a random loopback port, uses local fixture credentials and runs the GET, POST and token scenarios. Open `target/karate-reports/karate-summary.html` for details. The separate `users.feature` external example is excluded from the local suite.

Run `./mvnw spring-boot:run` for manual testing on port 8080.

| Route | Required inputs |
| --- | --- |
| POST /oauth/v1 | Form fields `client_id`, `client_secret`, `grant_type` |
| POST /oauth/v2 | Form fields `clientId`, `clientSecret`, `grantType` |
| GET /get-user | Headers `AppId`, `AppName`, `id`, `REQ-ID`, `userId` |
| POST /get-users-list | Same headers except `userId`, plus JSON such as `{"users":["user1"]}` |

Check formatting with `./mvnw spotless:check` or apply it with `./mvnw spotless:apply`. The optional Git hook in `githooks/` uses Maven on PATH. Building does not change Git settings.

The demo binds to loopback by default. Set `SERVER_ADDRESS` only when intentionally changing the bind address.
