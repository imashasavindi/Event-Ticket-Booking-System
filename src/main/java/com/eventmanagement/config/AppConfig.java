package com.eventmanagement.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class AppConfig {

    @Value("${app.data.path:${user.dir}/data}")
    private String dataPath;

    @Bean(name = "dataPath")
    public String dataPath() {
        return dataPath;
    }
}