package com.CLMTZ.Backend.config;

import com.CLMTZ.Backend.controller.security.AuthController;
import com.CLMTZ.Backend.controller.admin.SiemController;
import com.CLMTZ.Backend.dto.security.Request.ServerCredentialRequestDTO;
import com.CLMTZ.Backend.model.general.User;
import com.CLMTZ.Backend.model.security.Access;
import com.CLMTZ.Backend.model.security.Role;
import com.CLMTZ.Backend.model.security.UsersRoles;
import com.CLMTZ.Backend.repository.security.custom.ICredentialRepository;
import com.CLMTZ.Backend.repository.security.custom.IServerCredentialRepository;
import com.CLMTZ.Backend.repository.security.jpa.IAccessRepository;
import com.CLMTZ.Backend.repository.security.jpa.IUsersRolesRepository;
import com.CLMTZ.Backend.service.security.IAccessAuditService;
import com.CLMTZ.Backend.service.security.impl.AuthServiceImpl;
import com.CLMTZ.Backend.service.admin.SiemMonitor;
import org.springframework.boot.autoconfigure.ImportAutoConfiguration;
import org.springframework.boot.builder.SpringApplicationBuilder;
import org.springframework.boot.http.converter.autoconfigure.HttpMessageConvertersAutoConfiguration;
import org.springframework.boot.jackson.autoconfigure.JacksonAutoConfiguration;
import org.springframework.boot.tomcat.autoconfigure.servlet.TomcatServletWebServerAutoConfiguration;
import org.springframework.boot.webmvc.autoconfigure.DispatcherServletAutoConfiguration;
import org.springframework.boot.webmvc.autoconfigure.WebMvcAutoConfiguration;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Import;
import org.springframework.context.support.PropertySourcesPlaceholderConfigurer;
import org.springframework.core.env.Environment;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;
import java.util.Optional;

import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

@Configuration(proxyBeanMethods = false)
@ImportAutoConfiguration({TomcatServletWebServerAutoConfiguration.class, DispatcherServletAutoConfiguration.class,
        WebMvcAutoConfiguration.class, JacksonAutoConfiguration.class, HttpMessageConvertersAutoConfiguration.class})
@Import({SessionAuthFilter.class, AuthController.class, SiemHttpLab.ControlController.class,
        SiemController.class, SiemMonitor.class})
public class SiemHttpLab {

    public static void main(String[] args) {
        new SpringApplicationBuilder(SiemHttpLab.class)
                .properties(Map.of("logging.config", "classpath:logback-siem.xml"))
                .run(args);
    }

    @Bean
    static PropertySourcesPlaceholderConfigurer placeholders() {
        return new PropertySourcesPlaceholderConfigurer();
    }

    @Bean
    SiemEvents siemEvents(Environment environment) {
        return new SiemEvents(environment, System.getenv("SGRA_SIEM_HMAC_KEY"), System.getenv("SGRA_SIEM_PROXY_TOKEN"));
    }

    @Bean
    AuthServiceImpl authService(SiemEvents siemEvents) {
        IAccessRepository accounts = mock(IAccessRepository.class);
        IUsersRolesRepository roles = mock(IUsersRolesRepository.class);
        IServerCredentialRepository credentials = mock(IServerCredentialRepository.class);
        String hash = new BCryptPasswordEncoder().encode(System.getenv("SGRA_LAB_PASSWORD"));
        register(accounts, "laboratorio-control", 1, 'A', hash);
        register(accounts, "laboratorio-restringido", 2, 'C', hash);
        register(accounts, "laboratorio-aislado", 3, 'A', hash);
        register(accounts, "laboratorio-secuencia", 4, 'A', hash);
        register(accounts, "laboratorio-rafaga", 5, 'A', hash);
        register(accounts, "laboratorio-ventana", 6, 'A', hash);
        register(accounts, "laboratorio-admin", 7, 'A', hash);

        Role role = new Role();
        role.setRole("Estudiante");
        UsersRoles assignment = new UsersRoles();
        assignment.setRoleId(role);
        when(roles.findActiveRolesByUserId(anyInt())).thenReturn(List.of(assignment));
        Role admin = new Role();
        admin.setRole("Administrador");
        UsersRoles adminAssignment = new UsersRoles();
        adminAssignment.setRoleId(admin);
        when(roles.findActiveRolesByUserId(7)).thenReturn(List.of(adminAssignment));
        ServerCredentialRequestDTO server = mock(ServerCredentialRequestDTO.class);
        when(server.getDbUser()).thenReturn("laboratorio");
        when(credentials.getServerCredential(anyInt(), anyString())).thenReturn(Optional.of(server));

        return new AuthServiceImpl(accounts, roles, credentials, mock(ICredentialRepository.class),
                mock(UserConnectionPool.class), mock(IAccessAuditService.class), siemEvents);
    }

    private void register(IAccessRepository accounts, String name, int id, char state, String hash) {
        User user = new User();
        user.setUserId(id);
        user.setFirstName("Cuenta");
        user.setLastName("Ficticia");
        user.setEmail(name + "@example.test");
        Access access = new Access();
        access.setUser(user);
        access.setUsername(name);
        access.setState(state);
        access.setPassword(hash);
        when(accounts.findByUsername(name)).thenReturn(Optional.of(access));
    }

    @RestController
    static class ControlController {
        @GetMapping("/api/lab/control")
        Map<String, String> get() {
            return Map.of("result", "ok");
        }
    }
}
