package com.leogouchon.squashhub;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest(properties = {
        "spring.flyway.enabled=false",
})
class SquashHubApplicationTests {

    @Test
    void contextLoads() {
    }

}
