package com.nallani.karate;

import com.intuit.karate.junit5.Karate;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;

@SpringBootTest(
    webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT,
    properties = "server.address=127.0.0.1")
class KarateTest {

  @LocalServerPort int port;

  @Karate.Test
  Karate testAll() {
    return Karate.run(
            "classpath:features/get.feature",
            "classpath:features/post.feature",
            "classpath:features/token.feature")
        .systemProperty("demoUrl", "http://127.0.0.1:" + port);
  }
}
