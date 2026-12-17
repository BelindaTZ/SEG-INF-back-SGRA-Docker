# SIEM del laboratorio SGRA

El perfil `siem` escribe eventos de seguridad en `events.jsonl`. Nginx registra el mismo identificador de solicitud en su salida de acceso. El manager de Wazuh lee el archivo dedicado mediante un volumen de solo lectura y publica las alertas en su indexador. El panel está disponible en `https://localhost:8443` cuando se despliega el SIEM.

```mermaid
flowchart LR
    Usuario --> Nginx
    Nginx --> Spring[Backend Spring Boot]
    Nginx --> Acceso[Registro de acceso JSON]
    Spring --> Archivo[Eventos de seguridad JSONL]
    Archivo --> Manager[Wazuh manager]
    Manager --> Indexador[Wazuh indexer]
    Indexador --> Panel[Wazuh dashboard]
```

| Evento | Fuente | Detección |
| --- | --- | --- |
| `autenticacion_fallida` | `AuthServiceImpl`, rechazo de credenciales o cuenta inactiva | `110410` clasifica el evento. `110411` alerta con cinco eventos en 120 segundos para el mismo actor y origen. |
| `acceso_denegado` | `SessionAuthFilter`, respuesta 403 a una sesión autenticada | `110412` alerta por evento. Una sesión ausente produce 401 y queda fuera de esta regla. |

El registro incluye `event_time_utc`, `service`, `event_type`, `actor`, `origin`, `action`, `resource`, `outcome` y `request_id`. `event_time_utc` expresa la hora del evento y evita que la regla genérica de Suricata de Wazuh tome el registro por la pareja `timestamp` y `event_type`. El actor es un HMAC-SHA256 con una clave local. El recurso es el patrón de la ruta o una etiqueta fija. Nginx asigna el identificador y reenvía el origen autenticado mediante un token compartido con el backend. Para solicitudes directas o sin ese token, Spring usa el par TCP y genera un identificador propio.

## Arranque en Windows

Requiere PowerShell 7.2, Docker Desktop en modo Linux y Compose 2.24.4 o posterior. Comprueba la capacidad del host Docker según la [guía de Wazuh](https://documentation.wazuh.com/current/deployment-options/docker/wazuh-container.html), incluido `vm.max_map_count`. Prepara primero un SGRA local operativo con **cuentas y datos ficticios** y conserva la configuración privada en sus archivos de entorno ignorados por Git.

1. Agrega `SGRA_SIEM_HMAC_KEY` y `SGRA_SIEM_PROXY_TOKEN` a `.env.docker.local`. Usa dos valores distintos, generados con un generador criptográfico, de 32 bytes aleatorios cada uno en hexadecimal. Copia solo `SGRA_SIEM_PROXY_TOKEN` al archivo `.env` ignorado del frontend. El token debe tener los mismos 64 caracteres hexadecimales en ambos servicios.
2. Desde el backend, ejecuta `docker compose -f compose.yml -f siem/backend.compose.yml up --build -d --wait backend`. En el frontend, ejecuta `docker compose up --build -d --wait frontend`.
3. Desde el backend, ejecuta `./siem/wazuh.ps1 -Action Prepare`. El script prepara el checkout oficial fijado en `v4.14.11` dentro de `siem/.wazuh/` y genera la configuración del manager, con respuesta activa automática deshabilitada.
4. En `siem/.wazuh/wazuh-docker/single-node/`, ejecuta `docker compose -f generate-indexer-certs.yml run --rm generator`. Configura las credenciales privadas y sus hashes en la copia local según el [procedimiento de Wazuh](https://documentation.wazuh.com/current/deployment-options/docker/changing-default-password.html). Si el despliegue es nuevo, configura los hashes antes del primer arranque. Usa para el panel un certificado de confianza que cubra el nombre con que se accede.
5. Desde el backend, ejecuta `./siem/wazuh.ps1 -Action Up`, consulta `./siem/wazuh.ps1 -Action Status` y abre el panel cuando esté listo. Filtra las alertas por `rule.groups: sgra`. El acceso al indexador permanece dentro de la red Compose.

## Validación y evidencia

Ejecuta `./siem/wazuh.ps1 -Action Test` para comprobar las reglas con datos sintéticos en sesiones independientes. Esta prueba no genera alertas de un ensayo real. Después, en el SGRA del laboratorio, verifica un acceso normal, un fallo aislado, la correlación de fallos de una cuenta de ensayo y una operación de lectura denegada a una sesión autenticada. Para documentar el caso, registra el identificador `X-SGRA-Request-Id`, relaciona los registros por `request_id` y conserva el fragmento depurado de `events.jsonl`, la alerta y la captura del panel. Una réplica fuera de los 120 segundos debe quedarse por debajo del umbral.

Para repetir una única corrida HTTP con el controlador y el servicio reales de SGRA, construye la etapa `build` del backend con la etiqueta `sgra-siem-backend-build:local` y el frontend completo con `sgra-siem-frontend-build:local`. Ejecuta `./siem/wazuh.ps1 -Action Prepare` y luego `./siem/lab/corrida.ps1 -EvidencePath <ruta-del-informe.md>`. Esta corrida usa repositorios simulados con cuentas ficticias, Nginx en `127.0.0.1:14200`, y una instancia independiente de Wazuh con panel en `127.0.0.1:18443`. El indexador se consulta desde la red interna con TLS y las credenciales se generan en `siem/.wazuh/corrida/.env.corrida`. La etapa de espera para probar la ventana temporal dura al menos 125 segundos.

Los archivos rotados se conservan hasta 30 días y 100 MB. En el panel de este despliegue exclusivo del laboratorio, crea la política `sgra-alertas-30d` usando `siem/alert-retention.json` en el [editor JSON de políticas de índices](https://documentation.wazuh.com/current/user-manual/wazuh-indexer-cluster/index-lifecycle-management.html). La plantilla se asigna a índices nuevos. Si ya hay índices de alertas del ensayo, revisa su edad y exporta la evidencia necesaria antes de asignarles la política. Conserva los originales con acceso restringido y comparte copias depuradas. Para pausar Wazuh sin eliminar volúmenes, usa `./siem/wazuh.ps1 -Action Stop`.

## Monitoreo desde Administración del SGRA

La ruta `/admin/siem` muestra eventos del JSONL, alertas indexadas, reglas y trazabilidad por `request_id`. La sesión debe tener el rol `admin` o `administrador`. El panel consulta el archivo activo y los comprimidos de los días UTC del período solicitado.

1. Crea la red Docker `sgra-siem-index` con `docker network create --internal sgra-siem-index`. Agrega `siem/wazuh-monitor.compose.yml` como último archivo Compose al iniciar Wazuh. El indexador queda en esa red y conserva su red con el manager y el panel.
2. Crea una cuenta de servicio del indexador con el grupo de acciones `read` sobre `wazuh-alerts-4.x-*` y seguridad a nivel de documento con `{"term":{"rule.groups":"sgra"}}`. Guarda `SGRA_SIEM_INDEX_URL=https://wazuh.indexer:9200`, `SGRA_SIEM_INDEX_USERNAME` y `SGRA_SIEM_INDEX_PASSWORD` en el archivo privado del backend. [Roles del indexador](https://documentation.wazuh.com/current/user-manual/wazuh-indexer/security.html)
3. Define `SGRA_SIEM_INDEX_CA_FILE` como la ruta absoluta a `root-ca.pem`. Desde la raíz del backend, ejecuta `docker compose -f compose.yml -f siem/backend.compose.yml -f siem/backend-monitor.compose.yml up --build -d backend`. En el repositorio del frontend, vuelve a construir y levantar el servicio `frontend`. Entra al SGRA con la cuenta administrativa del laboratorio y abre **Monitoreo SIEM**.
