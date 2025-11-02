package com.sportsclub.sports;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cloud.client.discovery.EnableDiscoveryClient;

@SpringBootApplication
@EnableDiscoveryClient
public class SportsServiceApplication {

    public static void main(String[] args) {
        SpringApplication.run(SportsServiceApplication.class, args);
    }
}
