package com.whereismybus.startup;

import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.ApplicationListener;
import org.springframework.lang.NonNull;
import org.springframework.stereotype.Component;

@Component
public class StartupUrlPrinter implements ApplicationListener<ApplicationReadyEvent> {

    @Override
    public void onApplicationEvent(@NonNull ApplicationReadyEvent event) {
        String port = event.getApplicationContext().getEnvironment().getProperty("local.server.port");
        if (port == null) port = "8080";
        
        String contextPath = event.getApplicationContext().getEnvironment()
                                .getProperty("server.servlet.context-path", "");

        String baseUrl = "http://localhost:" + port + contextPath;

        String swaggerUrl = baseUrl + "/swagger-ui/index.html";
        System.out.println("==================================================");
        System.out.println("Swagger UI: " + swaggerUrl);
        System.out.println("App: " + baseUrl);
        System.out.println("==================================================");
    }
}
