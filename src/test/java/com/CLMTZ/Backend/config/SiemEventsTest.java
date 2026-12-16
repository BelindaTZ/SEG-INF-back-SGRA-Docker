package com.CLMTZ.Backend.config;

import ch.qos.logback.classic.Logger;
import ch.qos.logback.classic.spi.ILoggingEvent;
import ch.qos.logback.core.read.ListAppender;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.slf4j.LoggerFactory;
import org.springframework.mock.env.MockEnvironment;
import org.springframework.mock.web.MockHttpServletRequest;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;

import static org.junit.jupiter.api.Assertions.*;

class SiemEventsTest {

    private static final String TOKEN = "0123456789abcdef0123456789abcdef";
    private static final String REQUEST_ID = "dddddddddddddddddddddddddddddddd";
    private final Logger logger = (Logger) LoggerFactory.getLogger("sgra.siem.events");
    private final ListAppender<ILoggingEvent> appender = new ListAppender<>();
    private final ObjectMapper json = new ObjectMapper();
    private boolean additivity;

    @BeforeEach
    void captureEvents() {
        appender.start();
        additivity = logger.isAdditive();
        logger.setAdditive(false);
        logger.addAppender(appender);
    }

    @AfterEach
    void restoreLogger() {
        logger.detachAppender(appender);
        logger.setAdditive(additivity);
        appender.stop();
    }

    @Test
    void acceptsProxyTraceAndUsesTheSamePseudonymWithoutLoggingRequestData() {
        MockHttpServletRequest request = requestWithProxyHeaders();
        request.addHeader("X-SGRA-SIEM-Proxy", TOKEN);
        request.setQueryString("sensitive=value");
        request.addHeader("Cookie", "JSESSIONID=sensitive-cookie");

        SiemEvents events = enabledEvents();
        events.authenticationFailed(request, "estudiante@example.test");
        events.accessDenied(request, "estudiante@example.test", "/api/role/{id}");

        JsonNode failed = event(0);
        JsonNode denied = event(1);
        assertEquals("autenticacion_fallida", failed.path("event_type").asText());
        assertTrue(failed.path("event_time_utc").asText().endsWith("Z"));
        assertFalse(failed.has("timestamp"));
        assertEquals("acceso_denegado", denied.path("event_type").asText());
        assertEquals("/api/role/{id}", denied.path("resource").asText());
        assertEquals(REQUEST_ID, failed.path("request_id").asText());
        assertEquals("192.0.2.1", failed.path("origin").asText());
        assertEquals(failed.path("actor"), denied.path("actor"));
        assertTrue(failed.path("actor").asText().matches("[0-9a-f]{64}"));
        String serialized = appender.list.getFirst().getFormattedMessage();
        assertFalse(serialized.contains("estudiante@example.test"));
        assertFalse(serialized.contains("sensitive"));
        assertFalse(serialized.contains(TOKEN));
    }

    @Test
    void ignoresProxyHeadersWithoutTheSharedToken() {
        enabledEvents().authenticationFailed(requestWithProxyHeaders(), "estudiante");

        JsonNode event = event(0);
        assertEquals("127.0.0.1", event.path("origin").asText());
        assertNotEquals(REQUEST_ID, event.path("request_id").asText());
    }

    @Test
    void emitsNothingWithoutTheProfile() {
        SiemEvents events = new SiemEvents(new MockEnvironment(), "", "");
        events.authenticationFailed(requestWithProxyHeaders(), "estudiante");
        assertTrue(appender.list.isEmpty());
    }

    private SiemEvents enabledEvents() {
        MockEnvironment environment = new MockEnvironment();
        environment.setActiveProfiles("siem");
        return new SiemEvents(environment, "0123456789abcdef0123456789abcdef-key", TOKEN);
    }

    private MockHttpServletRequest requestWithProxyHeaders() {
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.setRemoteAddr("127.0.0.1");
        request.addHeader("X-Forwarded-For", "192.0.2.1");
        request.addHeader("X-SGRA-Request-Id", REQUEST_ID);
        return request;
    }

    private JsonNode event(int index) {
        return json.readTree(appender.list.get(index).getFormattedMessage());
    }
}
