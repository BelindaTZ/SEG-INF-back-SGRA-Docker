package com.CLMTZ.Backend.service.admin;

import com.CLMTZ.Backend.config.UserContextHolder;
import com.CLMTZ.Backend.controller.admin.SiemController;
import com.CLMTZ.Backend.dto.security.session.UserContext;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.springframework.mock.env.MockEnvironment;
import org.springframework.web.server.ResponseStatusException;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.time.Duration;
import java.time.Instant;
import java.util.List;
import java.util.zip.GZIPOutputStream;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

class SiemMonitorTest {
    @TempDir
    Path directory;

    @AfterEach
    void clearSession() {
        UserContextHolder.clear();
    }

    @Test
    void readsCurrentAndRotatedEventsWithoutDependingOnIndexer() throws IOException {
        Instant now = Instant.now().minusSeconds(2);
        Path archive = Files.createDirectory(directory.resolve("archive"));
        Path gzip = archive.resolve("events." + now.toString().substring(0, 10) + ".0.jsonl.gz");
        try (var content = new GZIPOutputStream(Files.newOutputStream(gzip))) {
            content.write(event(now, "acceso_denegado", "archivado").getBytes(StandardCharsets.UTF_8));
        }
        var lines = new StringBuilder();
        lines.append("incomplete json\n");
        lines.append(event(now.minus(Duration.ofHours(2)), "acceso_denegado", "fuera"));
        for (int i = 0; i < 26; i++) {
            lines.append(event(now.plusNanos(i), "autenticacion_fallida", "actual-" + i));
        }
        Files.writeString(directory.resolve("events.jsonl"), lines);
        SiemMonitor monitor = monitor();

        var page = monitor.read(1, 1, 0, "ACTUAL", null, null);
        assertTrue(page.events().available());
        assertEquals(27, page.events().total());
        assertEquals(26, page.events().authenticationFailures());
        assertEquals(1, page.events().accessDenials());
        assertEquals(26, page.events().filteredTotal());
        assertEquals("actual-0", page.events().items().getFirst().requestId());
        assertFalse(page.alerts().available());
        assertEquals(28, monitor.read(24, 0, 0, "", null, null).events().total());
    }

    @Test
    void requiresAnAdminSessionAndRejectsInvalidQueryParameters() {
        var controller = new SiemController(monitor());
        assertEquals(401, status(() -> controller.dashboard(24, 0, 0, "", null, null)));
        UserContext user = new UserContext();
        user.setRoles(List.of("estudiante"));
        UserContextHolder.setContext(user);
        assertEquals(403, status(() -> controller.dashboard(24, 0, 0, "", null, null)));
        user.setRoles(List.of("Administrador"));
        assertEquals(400, status(() -> controller.dashboard(48, 0, 0, "", null, null)));
        assertEquals(0, controller.dashboard(24, 0, 0, "", null, null).events().total());
    }

    private SiemMonitor monitor() {
        MockEnvironment env = new MockEnvironment();
        env.setActiveProfiles("siem");
        return new SiemMonitor(env, directory.toString(), directory.resolve("rules.xml").toString(),
                "", directory.resolve("ca.pem").toString(), "", "");
    }

    private static String event(Instant time, String type, String id) {
        return """
                {"service":"sgra-backend","event_time_utc":"%s","event_type":"%s","request_id":"%s"}
                """.formatted(time, type, id);
    }

    private static int status(Runnable call) {
        return assertThrows(ResponseStatusException.class, call::run).getStatusCode().value();
    }
}
