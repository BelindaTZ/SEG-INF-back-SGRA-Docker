package com.CLMTZ.Backend.config;

import jakarta.servlet.http.HttpServletRequest;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Component;
import tools.jackson.databind.ObjectMapper;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.time.Instant;
import java.util.HexFormat;
import java.util.Map;
import java.util.UUID;
import java.util.regex.Pattern;

@Component
public class SiemEvents {

    private static final Logger events = LoggerFactory.getLogger("sgra.siem.events");
    private static final Pattern PROXY_REQUEST_ID = Pattern.compile("[0-9a-f]{32}");
    private static final Pattern PROXY_ADDRESS = Pattern.compile("[0-9a-fA-F:.]{2,45}");

    private final ObjectMapper json = new ObjectMapper();
    private final SecretKeySpec key;
    private final byte[] proxyToken;

    public SiemEvents(Environment environment,
                      @Value("${sgra.siem.hmac-key:}") String hmacKey,
                      @Value("${sgra.siem.proxy-token:}") String proxyToken) {
        byte[] keyBytes = hmacKey.getBytes(StandardCharsets.UTF_8);
        boolean enabled = environment.matchesProfiles("siem");
        if (enabled && keyBytes.length < 32) {
            throw new IllegalStateException("El perfil siem requiere SGRA_SIEM_HMAC_KEY de al menos 32 bytes");
        }
        this.key = enabled ? new SecretKeySpec(keyBytes, "HmacSHA256") : null;
        this.proxyToken = proxyToken.getBytes(StandardCharsets.UTF_8);
    }

    public void authenticationFailed(HttpServletRequest request, String username) {
        emit(request, username, "autenticacion_fallida", "iniciar_sesion", "api/auth/login", "fallido");
    }

    public void accessDenied(HttpServletRequest request, String username, String resource) {
        emit(request, username, "acceso_denegado", "acceder", resource, "denegado");
    }

    private void emit(HttpServletRequest request, String username, String event, String action, String resource,
                      String result) {
        if (key == null) {
            return;
        }
        String token = request.getHeader("X-SGRA-SIEM-Proxy");
        boolean trustedProxy = proxyToken.length >= 32 && token != null
                && MessageDigest.isEqual(proxyToken, token.getBytes(StandardCharsets.UTF_8));
        String forwardedAddress = request.getHeader("X-Forwarded-For");
        String origin = trustedProxy && forwardedAddress != null && PROXY_ADDRESS.matcher(forwardedAddress).matches()
                ? forwardedAddress : request.getRemoteAddr();
        String requestId = request.getHeader("X-SGRA-Request-Id");
        if (!trustedProxy || requestId == null || !PROXY_REQUEST_ID.matcher(requestId).matches()) {
            requestId = UUID.randomUUID().toString();
        }
        String actor = username == null || username.isBlank() ? "desconocido" : pseudonym(username);
        events.info(json.writeValueAsString(Map.of(
                "event_time_utc", Instant.now().toString(), "service", "sgra-backend", "event_type", event,
                "actor", actor, "origin", origin, "action", action, "resource", resource,
                "outcome", result, "request_id", requestId)));
    }

    private String pseudonym(String username) {
        try {
            Mac mac = Mac.getInstance("HmacSHA256");
            mac.init(key);
            return HexFormat.of().formatHex(mac.doFinal(username.getBytes(StandardCharsets.UTF_8)));
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException("HMAC-SHA256 no disponible", e);
        }
    }
}
