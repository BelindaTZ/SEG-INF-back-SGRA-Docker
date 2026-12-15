package com.CLMTZ.Backend.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Profile;

@Configuration(proxyBeanMethods = false)
@Profile("postgres-local")
public class LocalPostgresConfig {

    private static final String LOCAL_JDBC_URL = "jdbc:postgresql://postgres:5432/SGRA-PRUEBA-03"
            + "?sslmode=disable&currentSchema=seguridad,reforzamiento,academico,general,public";

    public LocalPostgresConfig(@Value("${spring.datasource.url}") String jdbcUrl,
                               @Value("${spring.datasource.username}") String username,
                               @Value("${spring.datasource.password}") String password) {
        if (!LOCAL_JDBC_URL.equals(jdbcUrl) || !"sgra_app".equals(username) || password.isBlank()) {
            throw new IllegalStateException(
                    "El perfil postgres-local requiere el PostgreSQL de Docker, sgra_app y su contraseña local.");
        }
    }
}
