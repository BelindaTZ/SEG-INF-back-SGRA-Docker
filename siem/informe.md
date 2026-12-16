# Monitoreo y respuesta a incidentes en SGRA

## 5.3.1.2. Monitoreo y trazabilidad de eventos

El prototipo registra dos eventos que permiten comprobar la trazabilidad de la autenticación y la autorización. Nginx asigna un identificador de solicitud y lo escribe en su registro de acceso. Spring Boot conserva ese identificador en el evento de seguridad cuando la solicitud llega desde el proxy configurado. El manager de Wazuh lee los eventos, evalúa las reglas y remite las alertas al indexador para su consulta en el panel.

| Evento | Fuente y datos | Revisión y protección |
| --- | --- | --- |
| Autenticación fallida | Backend. Hora UTC, actor seudonimizado, origen, resultado e identificador de solicitud. | El operador de monitoreo revisa la repetición por actor y origen. Cinco eventos en 120 segundos generan la alerta `110411`. |
| Acceso denegado | Backend. Solicitud de una sesión autenticada con respuesta 403. Registra actor, acción, recurso lógico, resultado e identificador de solicitud. | El operador contrasta la alerta `110412` con el registro de Nginx y la acción prevista en el ensayo. |

**Figura propuesta.** Usuario → Nginx → backend → eventos JSONL → Wazuh manager → indexador → panel. Nginx conserva una referencia del mismo evento mediante `request_id`.

El SIEM correlaciona registros de aplicación. Un HIDS supervisa un equipo y un NIDS observa el tráfico de red. El alcance de esta implementación se limita a la telemetría de la aplicación. El backend emite fechas en UTC. Antes del ensayo, el operador comprueba la concordancia horaria del equipo anfitrión, los contenedores y el panel. Los registros rotados tienen un límite de 30 días y 100 MB. La misma ventana temporal se propone para los índices del laboratorio. Los permisos del repositorio de evidencias se limitan al equipo del proyecto. Las copias para el informe excluyen credenciales, identificadores de sesión y datos personales.

## 5.3.3.2. Respuesta ante eventos durante el ensayo

El operador suspende el ensayo al observar una alerta imprevista, afectación de un servicio o riesgo para la integridad de los datos. El responsable del SIEM registra la hora UTC y la regla activada, y contrasta el evento con la actividad autorizada. Una alerta coincide con una regla de detección. La revisión de evidencias determina si se trata de un incidente.

| Acción | Procedimiento y responsable |
| --- | --- |
| Contención | El operador pausa la actividad y comunica la alerta. El responsable de infraestructura aísla el componente del laboratorio si existe afectación comprobada. |
| Preservación | El responsable del SIEM exporta los registros originales y la alerta, documenta su procedencia y hora UTC y calcula SHA-256. El informe usa copias depuradas. |
| Eliminación de la causa | El responsable del componente revisa el hallazgo, corrige la configuración o el código y registra el cambio y su justificación. |
| Recuperación verificada | El equipo verifica la integridad, el acceso legítimo y la recepción de eventos. Se reanuda el ensayo cuando los controles de referencia funcionan. |

El registro del ensayo conserva la hora, responsable, identificador de solicitud, decisión, evidencia y estado de cada paso. El procedimiento sigue la orientación de NIST SP 800-61 Rev. 3.

## Anexo B. Reportes técnicos del SIEM

| Caso | Resultado esperado | Evidencia del ensayo |
| --- | --- | --- |
| Acceso legítimo | La aplicación responde normalmente y las dos reglas del SGRA permanecen sin alertar. | Pendiente de validar con cuentas ficticias del SGRA. |
| Fallo aislado | El evento queda registrado sin alerta de repetición. | Validación de extremo a extremo pendiente. |
| Fallos correlacionados | La regla `110411` alerta al quinto fallo del mismo actor y origen dentro de 120 segundos. | Validación de extremo a extremo pendiente. |
| Acceso denegado | La regla `110412` alerta sobre una respuesta 403 de una sesión autenticada. | Validación de extremo a extremo pendiente. |
| Fuera de la ventana | Los fallos separados por más de 120 segundos quedan por debajo del umbral de correlación. | Pendiente de ejecutar. |

Cada ejecución documenta fecha y hora UTC, objetivo, versión del entorno, resultado esperado y observado, e identificador de evidencia. La evidencia de una alerta incluye el registro normalizado, la exportación del evento y la captura del panel. Los reportes de escaneo y escucha local pertenecen a la parte de infraestructura del anexo. Las pruebas internas con eventos ficticios validan la lógica de detección y se identifican como sintéticas.

**Corrida del 15 de diciembre de 2026.** Se enviaron 21 solicitudes HTTP a través de Nginx con el controlador y el servicio de autenticación de SGRA y repositorios simulados con cuentas ficticias. Se verificaron los estados HTTP, los identificadores de trazabilidad y 17 eventos JSONL. La primera ingesta clasificó los registros como Suricata por la coincidencia de dos nombres de campo. Se corrigió el campo de hora a `event_time_utc` y se reimportó una copia de los mismos registros con sus identificadores, horas y SHA-256 del original preservados. Wazuh indexó dos alertas `110411`, para la secuencia y la ráfaga, y una `110412`, para el acceso denegado. El fallo aislado y el caso fuera de la ventana no generaron alertas. Se recompiló el backend corregido y pasaron las tres pruebas unitarias. La comprobación con PostgreSQL completo y la adaptación del simulador del curso requieren su entorno y código fuente, respectivamente.

## Referencias

- Wazuh, documentación de despliegue con Docker y reglas personalizadas, versión 4.14.11. [Despliegue](https://documentation.wazuh.com/current/deployment-options/docker/wazuh-container.html) · [Reglas](https://documentation.wazuh.com/current/user-manual/ruleset/rules/custom.html)
- NGINX, documentación técnica del módulo de registros. [ngx_http_log_module](https://nginx.org/en/docs/http/ngx_http_log_module.html)
- A. Nelson, S. Rekhi, M. Souppaya y K. Scarfone, *Incident Response Recommendations and Considerations for Cybersecurity Risk Management*, NIST SP 800-61 Rev. 3, 2025. [Publicación](https://doi.org/10.6028/NIST.SP.800-61r3)
