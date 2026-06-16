package com.logistics.gateway.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.reactive.EnableWebFluxSecurity;
import org.springframework.security.config.web.server.ServerHttpSecurity;
import org.springframework.security.web.server.SecurityWebFilterChain;

@Configuration
@EnableWebFluxSecurity
public class SecurityConfig {

    @Bean
    public SecurityWebFilterChain springSecurityFilterChain(ServerHttpSecurity http) {
        http
            .csrf(ServerHttpSecurity.CsrfSpec::disable)
            .authorizeExchange(exchanges -> exchanges
                // Actuator endpoints for health check can be public
                .pathMatchers("/actuator/health").permitAll()
                // Permitir acceso público al stream SSE para el Frontend WOW
                .pathMatchers("/api/v1/tracking/stream").permitAll()
                // Require authentication for any other route
                .anyExchange().authenticated()
            )
            // Configure API Gateway as an OAuth2 Resource Server that validates JWTs
            .oauth2ResourceServer(oauth2 -> oauth2.jwt(jwt -> {}));
            
        return http.build();
    }
}
