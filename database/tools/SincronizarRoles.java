import com.CLMTZ.Backend.config.UserConnectionPool;
import org.postgresql.PGConnection;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import org.springframework.core.env.MapPropertySource;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Properties;

public class SincronizarRoles {
    private static final String URL = "jdbc:postgresql://127.0.0.1:5432/SGRA-PRUEBA-03"
            + "?sslmode=disable&currentSchema=seguridad,reforzamiento,academico,general,public";
    private static final String CANDIDATES = """
            WITH cuentas AS (
                SELECT DISTINCT a.idusuario, a.nombreusuario
                FROM seguridad.tbaccesos a
                WHERE a.estado = 'A' AND EXISTS (
                    SELECT FROM seguridad.tbusuariosroles ur
                    JOIN seguridad.tbroles r USING (idrol)
                    WHERE ur.idusuario = a.idusuario AND ur.estado AND r.estado
                )
            ), relaciones AS (
                SELECT c.*, CASE WHEN left(lower(g.usuario), 2) = 'l_'
                    THEN g.usuario ELSE 'l_' || g.usuario END AS rol
                FROM cuentas c
                LEFT JOIN LATERAL (
                    SELECT gu.usuario FROM seguridad.tbusuariosgestionusuarios ug
                    JOIN seguridad.tbgestionusuarios gu USING (idgusuario)
                    WHERE ug.idusuario = c.idusuario AND ug.estado AND gu.estado
                    ORDER BY ug.idusuariogusuario DESC LIMIT 1
                ) g ON true
            )
            SELECT *, count(*) OVER (PARTITION BY rol) AS asociados FROM relaciones
            """;

    public static void main(String[] args) {
        if (org.slf4j.LoggerFactory.getILoggerFactory() instanceof ch.qos.logback.classic.LoggerContext logger) {
            logger.getLogger(org.slf4j.Logger.ROOT_LOGGER_NAME).setLevel(ch.qos.logback.classic.Level.OFF);
        }
        try {
            run(args);
        } catch (Exception e) {
            // No registrar mensajes JDBC: pueden incluir identificadores o sentencias.
            System.err.println("Sincronización interrumpida: " + e.getClass().getSimpleName());
            System.exit(1);
        }
    }

    private static void run(String[] args) throws Exception {
        String[] input = new String(System.in.readAllBytes(), java.nio.charset.StandardCharsets.UTF_8)
                .split("\0", -1);
        if (input.length != 4 || input[0].isBlank() || input[1].isBlank() || input[2].isBlank()) {
            throw new IllegalArgumentException("Entrada de credenciales incompleta");
        }
        boolean single = args.length == 1 && args[0].equals("--ultima-cuenta-validada");
        if (args.length != 1 || (!single && !args[0].equals("--activas")) || (single && input[3].isBlank())) {
            throw new IllegalArgumentException("Selección de cuentas inválida");
        }

        Map<String, Integer> results = new LinkedHashMap<>();
        try (Connection admin = connect("postgres", input[0]);
             Connection app = connect("sgra_app", input[1]);
             var poolContext = new AnnotationConfigApplicationContext()) {
            poolContext.getEnvironment().getPropertySources().addFirst(new MapPropertySource(
                    "local", Map.of("spring.datasource.url", URL,
                            "spring.datasource.driver-class-name", "org.postgresql.Driver")));
            poolContext.register(UserConnectionPool.class);
            poolContext.refresh();
            var pool = poolContext.getBean(UserConnectionPool.class);
            try (var lock = admin.createStatement()) {
                lock.execute("SET log_statement = 'none'");
                lock.execute("SET log_min_error_statement = 'panic'");
                lock.execute("SELECT pg_advisory_lock(742381, 5)");
            }
            try (var candidates = admin.createStatement().executeQuery(CANDIDATES)) {
                while (candidates.next()) {
                    if (single && !input[3].equals(candidates.getString("nombreusuario"))) continue;
                    add(results, "cuentas identificadas");
                    String role = candidates.getString("rol");
                    if (role == null || !role.matches("l_[A-Za-z0-9_]+") || candidates.getInt("asociados") != 1) {
                        add(results, "sin asociación individual válida");
                        continue;
                    }
                    process(admin, app, pool, candidates.getInt("idusuario"), role, input[2], single, results);
                }
            }
            try (var statement = admin.createStatement();
                 var excluded = statement.executeQuery("""
                         SELECT count(*) FROM seguridad.tbaccesos
                         WHERE estado IS DISTINCT FROM 'A'
                         """)) {
                excluded.next();
                results.put("cuentas no activas excluidas del filtro", excluded.getInt(1));
            }
        }
        results.forEach((key, value) -> System.out.println("RESULTADO " + key + ": " + value));
        if (single && results.getOrDefault("pool autenticado y reutilizado", 0) != 1) {
            throw new IllegalStateException("No se verificó la cuenta inicial");
        }
    }

    private static void process(Connection admin, Connection app, UserConnectionPool pool, int userId,
                                String role, String masterKey, boolean probe, Map<String, Integer> results)
            throws SQLException {
        boolean existing;
        try (var statement = admin.prepareStatement("""
                SELECT rolcanlogin, rolsuper OR rolcreaterole OR rolreplication OR rolbypassrls,
                       rolpassword IS NOT NULL, rolcreatedb
                FROM pg_authid WHERE rolname = ?
                """)) {
            statement.setString(1, role);
            try (var row = statement.executeQuery()) {
                if (!row.next()) {
                    add(results, "rol no presente en PostgreSQL");
                    return;
                }
                if (!row.getBoolean(1)) {
                    add(results, "rol NOLOGIN excluido");
                    return;
                }
                existing = row.getBoolean(3);
                if (row.getBoolean(2) || (row.getBoolean(4) && existing)) {
                    add(results, "rol privilegiado excluido");
                    return;
                }
            }
        }

        try (var statement = app.prepareStatement(
                "SELECT db_usuario, db_password FROM seguridad.fn_get_server_credential(?, ?)")) {
            statement.setInt(1, userId);
            statement.setString(2, masterKey);
            try (var credential = statement.executeQuery()) {
                if (!credential.next() || !role.equals(credential.getString(1))) {
                    add(results, "credencial ausente o asociación incompatible");
                    return;
                }
                String password = credential.getString(2);
                if (password == null || password.isEmpty()) {
                    add(results, "credencial ausente o asociación incompatible");
                    return;
                }
                if (!existing) {
                    char[] secret = password.toCharArray();
                    try {
                        admin.unwrap(PGConnection.class).alterUserPassword(role, secret, "scram-sha-256");
                    } finally {
                        Arrays.fill(secret, '\0');
                    }
                    add(results, "roles sincronizados");
                }
                try (Connection connection = connect(role, password)) {
                    verifyIdentity(connection, role);
                    add(results, "autenticaciones TCP exitosas");
                    if (existing) add(results, "contraseñas existentes compatibles y conservadas");
                } catch (SQLException e) {
                    add(results, existing ? "contraseñas existentes no verificadas y conservadas"
                            : "roles sincronizados sin autenticación verificada");
                    return;
                }

                try {
                    var source = pool.getDataSource(role, password);
                    if (source != pool.getDataSource(role, password)) throw new IllegalStateException();
                    try (Connection connection = source.getConnection()) {
                        verifyIdentity(connection, role);
                        add(results, "pool autenticado y reutilizado");
                        if (probe) {
                            try {
                                verifyOperations(connection, userId, results);
                                verifyAudit(app, userId, results, "datasource de aplicación");
                            } catch (SQLException e) {
                                add(results, "operaciones del rol no verificadas");
                            }
                        }
                    }
                } catch (SQLException | RuntimeException e) {
                    add(results, "pool no verificado");
                } finally {
                    pool.evict(role);
                }
            }
        } catch (SQLException e) {
            add(results, "credencial o sincronización no verificada");
        }
    }

    private static Connection connect(String role, String password) throws SQLException {
        var properties = new Properties();
        properties.setProperty("user", role);
        properties.setProperty("password", password);
        properties.setProperty("connectTimeout", "5");
        return DriverManager.getConnection(URL, properties);
    }

    private static void verifyIdentity(Connection connection, String role) throws SQLException {
        try (var statement = connection.createStatement();
             var result = statement.executeQuery("SELECT current_user, inet_client_addr() IS NOT NULL")) {
            if (!result.next() || !role.equals(result.getString(1)) || !result.getBoolean(2)) {
                throw new SQLException("Identidad de conexión inesperada");
            }
        }
    }

    private static void verifyOperations(Connection connection, int userId, Map<String, Integer> results)
            throws SQLException {
        try (var statement = connection.createStatement();
             var result = statement.executeQuery(
                     """
                     SELECT has_table_privilege(current_user, c.oid, 'INSERT')
                     FROM pg_class c JOIN pg_namespace n ON n.oid = c.relnamespace
                     WHERE n.nspname = 'seguridad' AND c.relname = 'tbaccesos'
                     """)) {
            result.next();
            add(results, result.getBoolean(1) ? "rol tiene INSERT en accesos"
                    : "rol no tiene INSERT en accesos");
        }
        try (var statement = connection.createStatement();
             var result = statement.executeQuery("SELECT academico.fn_sl_id_periodo_activo()")) {
            result.next();
            add(results, "función consultada con el rol individual");
        } catch (SQLException e) {
            add(results, "función no autorizada o no disponible para el rol individual");
        }
        verifyAudit(connection, userId, results, "rol individual");
    }

    private static void verifyAudit(Connection connection, int userId, Map<String, Integer> results,
                                    String identity) throws SQLException {
        connection.setAutoCommit(false);
        try (var statement = connection.prepareStatement("""
                CALL seguridad.sp_in_auditoriaacceso(?, NULL, 'Validación local',
                    'Prueba aislada', 'Prueba', 'fase5-control', NULL)
                """)) {
            statement.setInt(1, userId);
            try (var result = statement.executeQuery()) {
                if (result.next() && result.getInt(1) > 0) {
                    add(results, "procedimiento de auditoría ejecutado y revertido: " + identity);
                } else {
                    add(results, "procedimiento de auditoría sin registro confirmado: " + identity);
                }
            }
        } catch (SQLException e) {
            add(results, "procedimiento no autorizado o no disponible: " + identity);
        } finally {
            connection.rollback();
            connection.setAutoCommit(true);
        }
    }

    private static void add(Map<String, Integer> counts, String key) {
        counts.merge(key, 1, Integer::sum);
    }
}
