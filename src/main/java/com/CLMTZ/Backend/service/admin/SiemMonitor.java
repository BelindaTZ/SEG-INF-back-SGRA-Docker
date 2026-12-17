package com.CLMTZ.Backend.service.admin;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Service;
import org.w3c.dom.Element;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.ObjectMapper;

import javax.net.ssl.SSLContext;
import javax.net.ssl.TrustManagerFactory;
import javax.xml.XMLConstants;
import javax.xml.parsers.DocumentBuilderFactory;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.GeneralSecurityException;
import java.security.KeyStore;
import java.security.cert.CertificateFactory;
import java.time.Duration;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Base64;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.PriorityQueue;
import java.util.regex.Pattern;
import java.util.zip.GZIPInputStream;

@Service
public class SiemMonitor {
    private static final Logger log = LoggerFactory.getLogger(SiemMonitor.class);
    private static final int PAGE_SIZE = 25;
    private static final Pattern ARCHIVE = Pattern.compile("events\\.(\\d{4}-\\d{2}-\\d{2})\\.\\d+\\.jsonl\\.gz");
    private static final DateTimeFormatter INDEX_TIME =
            DateTimeFormatter.ofPattern("uuuu-MM-dd'T'HH:mm:ss.SSSxx");
    private static final Comparator<Event> EVENT_ORDER =
            Comparator.comparing(Event::time).thenComparing(Event::requestId);

    private final ObjectMapper json = new ObjectMapper();
    private final boolean enabled;
    private final Path logDirectory;
    private final Path rulesFile;
    private final String indexUrl;
    private final Path caFile;
    private final String username;
    private final String password;
    private HttpClient indexClient;

    public SiemMonitor(Environment environment,
            @Value("${sgra.siem.log-directory:/var/lib/sgra/siem}") String logDirectory,
            @Value("${sgra.siem.rules-file:/etc/sgra/sgra_rules.xml}") String rulesFile,
            @Value("${sgra.siem.index-url:}") String indexUrl,
            @Value("${sgra.siem.index-ca:/etc/sgra/wazuh-ca.pem}") String caFile,
            @Value("${sgra.siem.index-username:}") String username,
            @Value("${sgra.siem.index-password:}") String password) {
        this.enabled = environment.matchesProfiles("siem");
        this.logDirectory = Path.of(logDirectory);
        this.rulesFile = Path.of(rulesFile);
        this.indexUrl = indexUrl;
        this.caFile = Path.of(caFile);
        this.username = username;
        this.password = password;
    }

    public Dashboard read(int hours, int eventPage, int alertPage, String search, String rule, Integer level) {
        Instant until = Instant.now();
        Instant since = until.minus(Duration.ofHours(hours));
        return new Dashboard(events(since, until, eventPage, search.strip().toLowerCase(Locale.ROOT)),
                alerts(since, until, alertPage, rule, level), rules());
    }

    private Events events(Instant since, Instant until, int page, String search) {
        if (!enabled || !Files.isDirectory(logDirectory)) {
            return new Events(false, 0, 0, 0, 0, List.of());
        }
        int offset = page * PAGE_SIZE;
        int size = offset + PAGE_SIZE;
        var latest = new PriorityQueue<Event>(EVENT_ORDER);
        var files = new ArrayList<Path>();
        LocalDate firstDay = since.atZone(ZoneOffset.UTC).toLocalDate();
        LocalDate lastDay = until.atZone(ZoneOffset.UTC).toLocalDate();
        try {
            Path archive = logDirectory.resolve("archive");
            if (Files.isDirectory(archive)) {
                try (var paths = Files.list(archive)) {
                    paths.filter(path -> {
                        var match = ARCHIVE.matcher(path.getFileName().toString());
                        return match.matches() && match.group(1).compareTo(firstDay.toString()) >= 0
                                && match.group(1).compareTo(lastDay.toString()) <= 0;
                    }).forEach(files::add);
                }
            }
            Path current = logDirectory.resolve("events.jsonl");
            if (Files.isRegularFile(current)) {
                files.add(current);
            }
            int total = 0;
            int failed = 0;
            int denied = 0;
            int filtered = 0;
            for (Path file : files) {
                try (var input = Files.newInputStream(file);
                        var reader = new BufferedReader(new InputStreamReader(
                                file.equals(current) ? input : new GZIPInputStream(input), StandardCharsets.UTF_8))) {
                    String line;
                    while ((line = reader.readLine()) != null) {
                        Event event = event(line);
                        if (event == null || event.time().isBefore(since) || event.time().isAfter(until)) {
                            continue;
                        }
                        total++;
                        if ("autenticacion_fallida".equals(event.type())) {
                            failed++;
                        } else if ("acceso_denegado".equals(event.type())) {
                            denied++;
                        }
                        if (!matches(event, search)) {
                            continue;
                        }
                        filtered++;
                        latest.add(event);
                        if (latest.size() > size) {
                            latest.poll();
                        }
                    }
                }
            }
            return new Events(true, total, failed, denied, filtered,
                    latest.stream().sorted(EVENT_ORDER.reversed()).skip(offset).toList());
        } catch (IOException ex) {
            log.warn("No se pudo leer el JSONL del SIEM ({})", ex.getClass().getSimpleName());
            return new Events(false, 0, 0, 0, 0, List.of());
        }
    }

    private Event event(String line) {
        try {
            JsonNode data = json.readTree(line);
            if (data == null || !"sgra-backend".equals(text(data, "service"))) {
                return null;
            }
            String time = text(data, "event_time_utc");
            if (time.isBlank()) {
                time = text(data, "timestamp");
            }
            return new Event(Instant.parse(time), text(data, "actor"), text(data, "origin"),
                    text(data, "event_type"), text(data, "outcome"), text(data, "resource"), text(data, "request_id"));
        } catch (RuntimeException ex) {
            // An append in progress or a malformed historical record must not hide valid events.
            return null;
        }
    }

    private boolean matches(Event event, String search) {
        return search.isEmpty() || List.of(event.actor(), event.origin(), event.type(), event.outcome(),
                event.resource(), event.requestId()).stream()
                .anyMatch(value -> value.toLowerCase(Locale.ROOT).contains(search));
    }

    private Alerts alerts(Instant since, Instant until, int page, String rule, Integer level) {
        if (!enabled || indexUrl.isBlank() || username.isBlank() || password.isBlank()) {
            return unavailable();
        }
        try {
            URI base = URI.create(indexUrl);
            if (!"https".equals(base.getScheme()) || base.getHost() == null || base.getUserInfo() != null
                    || base.getQuery() != null || base.getFragment() != null
                    || !(base.getPath().isEmpty() || "/".equals(base.getPath()))) {
                throw new IllegalArgumentException("La URL del indexador debe usar HTTPS");
            }
            var filters = new ArrayList<Map<String, Object>>();
            if (rule != null) {
                filters.add(Map.of("term", Map.of("rule.id", rule)));
            }
            if (level != null) {
                filters.add(Map.of("term", Map.of("rule.level", level)));
            }
            Map<String, Object> query = Map.of(
                    "from", page * PAGE_SIZE, "size", PAGE_SIZE, "track_total_hits", true,
                    "sort", List.of(Map.of("timestamp", "desc"), Map.of("id", "asc")),
                    "_source", List.of("rule.id", "rule.level", "rule.description", "timestamp", "id",
                            "data.event_time_utc", "data.timestamp", "data.event_type", "data.actor", "data.origin",
                            "data.resource", "data.request_id"),
                    "query", Map.of("bool", Map.of("filter", List.of(
                            Map.of("term", Map.of("rule.groups", "sgra")),
                            Map.of("range", Map.of("timestamp", Map.of("gte", since.toString(), "lt", until.toString())))))),
                    "post_filter", Map.of("bool", Map.of("filter", filters)),
                    "aggs", Map.of("allAlerts", Map.of("filter", Map.of("match_all", Map.of()))));
            String authorization = Base64.getEncoder().encodeToString(
                    (username + ":" + password).getBytes(StandardCharsets.UTF_8));
            HttpRequest request = HttpRequest.newBuilder(base.resolve(
                            "/wazuh-alerts-4.x-*/_search?allow_no_indices=true&ignore_unavailable=true"))
                    .timeout(Duration.ofSeconds(5))
                    .header("Authorization", "Basic " + authorization)
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(json.writeValueAsString(query))).build();
            var response = indexClient().send(request, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
            if (response.statusCode() != 200) {
                log.warn("El indexador del SIEM respondió con HTTP {}", response.statusCode());
                return unavailable();
            }
            JsonNode root = json.readTree(response.body());
            if (!root.path("hits").path("hits").isArray()
                    || !root.path("aggregations").path("allAlerts").path("doc_count").isNumber()
                    || root.path("timed_out").asBoolean()
                    || root.path("_shards").path("failed").asInt() != 0) {
                return unavailable();
            }
            var records = new ArrayList<Alert>();
            for (JsonNode hit : root.path("hits").path("hits")) {
                JsonNode source = hit.path("_source");
                JsonNode data = source.path("data");
                JsonNode info = source.path("rule");
                records.add(new Alert(text(hit, "_id"), utc(text(source, "timestamp")),
                        text(info, "id"), info.path("level").asInt(), text(info, "description"),
                        text(data, "event_type"), text(data, "actor"), text(data, "origin"),
                        text(data, "resource"), text(data, "request_id")));
            }
            return new Alerts(true, root.path("aggregations").path("allAlerts").path("doc_count").asLong(),
                    root.path("hits").path("total").path("value").asLong(), records);
        } catch (InterruptedException ex) {
            Thread.currentThread().interrupt();
            return unavailable();
        } catch (IOException | GeneralSecurityException | RuntimeException ex) {
            log.warn("No se pudo consultar el indexador del SIEM ({})", ex.getClass().getSimpleName());
            return unavailable();
        }
    }

    private synchronized HttpClient indexClient() throws IOException, GeneralSecurityException {
        if (indexClient == null) {
            KeyStore trust = KeyStore.getInstance(KeyStore.getDefaultType());
            trust.load(null, null);
            try (var input = Files.newInputStream(caFile)) {
                var certificates = CertificateFactory.getInstance("X.509").generateCertificates(input);
                int index = 0;
                for (var certificate : certificates) {
                    trust.setCertificateEntry("wazuh-" + index++, certificate);
                }
            }
            var managers = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
            managers.init(trust);
            SSLContext ssl = SSLContext.getInstance("TLS");
            ssl.init(null, managers.getTrustManagers(), null);
            indexClient = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(3)).sslContext(ssl).build();
        }
        return indexClient;
    }

    private Rules rules() {
        if (!enabled || !Files.isRegularFile(rulesFile)) {
            return new Rules(false, List.of());
        }
        try {
            var factory = DocumentBuilderFactory.newInstance();
            factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
            factory.setAttribute(XMLConstants.ACCESS_EXTERNAL_DTD, "");
            factory.setAttribute(XMLConstants.ACCESS_EXTERNAL_SCHEMA, "");
            var nodes = factory.newDocumentBuilder().parse(rulesFile.toFile()).getElementsByTagName("rule");
            var result = new ArrayList<Rule>();
            for (int i = 0; i < nodes.getLength(); i++) {
                Element element = (Element) nodes.item(i);
                var same = element.getElementsByTagName("same_field");
                var fields = new ArrayList<String>();
                for (int j = 0; j < same.getLength(); j++) {
                    fields.add(same.item(j).getTextContent().strip());
                }
                result.add(new Rule(element.getAttribute("id"), Integer.parseInt(element.getAttribute("level")),
                        element.getElementsByTagName("description").item(0).getTextContent().strip(),
                        element.getAttribute("frequency"), element.getAttribute("timeframe"), fields));
            }
            return new Rules(true, result);
        } catch (Exception ex) {
            log.warn("No se pudo leer el catálogo del SIEM ({})", ex.getClass().getSimpleName());
            return new Rules(false, List.of());
        }
    }

    private static Alerts unavailable() {
        return new Alerts(false, 0, 0, List.of());
    }

    private static String text(JsonNode node, String key) {
        return node.path(key).asText("");
    }

    private static String utc(String value) {
        try {
            return Instant.parse(value).toString();
        } catch (java.time.format.DateTimeParseException ex) {
            return java.time.OffsetDateTime.parse(value, INDEX_TIME).toInstant().toString();
        }
    }

    public record Dashboard(Events events, Alerts alerts, Rules rules) {}
    public record Events(boolean available, long total, long authenticationFailures, long accessDenials,
            long filteredTotal, List<Event> items) {}
    public record Alerts(boolean available, long total, long filteredTotal, List<Alert> items) {}
    public record Rules(boolean available, List<Rule> items) {}
    public record Event(Instant time, String actor, String origin, String type, String outcome,
            String resource, String requestId) {}
    public record Alert(String id, String time, String rule, int level, String description, String type,
            String actor, String origin, String resource, String requestId) {}
    public record Rule(String id, int level, String description, String frequency, String timeframe,
            List<String> sameFields) {}
}
