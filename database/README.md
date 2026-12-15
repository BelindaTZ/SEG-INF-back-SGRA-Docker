# PostgreSQL local de SGRA

Esta carpeta contiene el Compose independiente de PostgreSQL. El proyecto
`sgra-database` ejecuta `postgres:17` como `sgra-postgres-local`, con el puerto
`127.0.0.1:5433` publicado hacia `5432`. Cuando se conecte el backend a la red
externa `sgra-network`, usa `postgres:5432` desde esa red.

### Windows con PowerShell

Para una instalación inicial usa **PowerShell 7.2 o posterior** (`pwsh`) y
Docker Desktop en modo de contenedores Linux. Docker Desktop puede usar WSL2
como motor sin que instales Ubuntu. El instalador tampoco requiere Java ni
Python en Windows: utiliza imágenes de contenedor para esas herramientas.

1. Clona el backend y el frontend en NTFS. Copia el paquete autorizado a
   `database/scripts/` y `database/data/datos.sql`, conservando los
   directorios ocultos y los archivos tal como vienen en el paquete.
2. Desde la raíz del backend, crea los archivos locales si aún no existen,
   edítalos y completa las credenciales según las plantillas:

   ```powershell
   if (-not (Test-Path database/.env.postgres)) {
       Copy-Item database/.env.postgres.example database/.env.postgres
   }
   if (-not (Test-Path .env.docker.local)) {
       Copy-Item .env.docker.local.example .env.docker.local
   }
   ```

   Deja ambas tareas automáticas en `false`. El instalador restringe los
   archivos de entorno a tu usuario de Windows y a `SYSTEM` mediante ACL NTFS.
3. Ejecuta el instalador pasando la ruta del repositorio frontend. Si
   recibiste el seed académico y quieres cargarlo, agrega `-Seed`:

   ```powershell
   ./database/tools/instalar-windows.ps1 -Frontend ../SEG-INF-front-SGRA-Docker
   # Variante con datos académicos de prueba:
   ./database/tools/instalar-windows.ps1 -Frontend ../SEG-INF-front-SGRA-Docker -Seed C:/SGRA/seed-academico-portable.sql
   ```

   Cuando se soliciten las contraseñas de `sgra_app` y `sgra_backup`, usa las
   mismas que configuraste en `.env.docker.local`. El instalador verifica el
   paquete restaurado antes de aplicar la migración `005` y el seed opcional.
   Luego sincroniza los roles y levanta el backend y el frontend.
4. Abre `http://localhost:4200`, inicia sesión y verifica **Configuración →
   Periodos académicos**. Con el seed, también puedes comprobar la matrícula
   en el periodo activo desde una cuenta de estudiante.

El instalador solo reconstruye un clúster inicial. Si ya tienes la base
reconstruida, no vuelvas a ejecutar la instalación: inicia los tres Compose
con los comandos de sus README. Si únicamente te falta la corrección `005`,
aplícala desde la raíz del backend con PowerShell, sin reconstruir:

```powershell
Get-Content -Raw database/migrations/005_lectura_periodos_y_logo_sgra_app.sql |
    docker exec -i sgra-postgres-local psql -X -v ON_ERROR_STOP=1 -U postgres -d SGRA-PRUEBA-03 -f -
```

Los comandos Bash de las siguientes secciones siguen disponibles para Linux
o para quienes ya usen WSL2 con una distribución integrada en Docker Desktop.

## Configuración inicial

Si aún no existe `database/.env.postgres`, créalo desde la plantilla, desde la
raíz del repositorio:

```bash
install -m 600 database/.env.postgres.example database/.env.postgres
```

Edita ese archivo localmente y completa `POSTGRES_PASSWORD` con una contraseña
exclusiva del entorno local. Los valores iniciales de `POSTGRES_USER` y
`POSTGRES_DB` son `postgres`, y `TZ` es `America/Guayaquil`. Mantén el archivo
con permisos `600` y evita publicar la salida expandida de `docker compose config`.

## Operación

Desde la raíz del repositorio, con un usuario autorizado para Docker (o con
`sudo` si corresponde):

```bash
docker network inspect sgra-network >/dev/null 2>&1 || docker network create sgra-network
docker compose -f database/compose.yml config --quiet
docker compose -f database/compose.yml up -d --wait postgres
docker compose -f database/compose.yml ps postgres
docker compose -f database/compose.yml stop postgres
docker compose -f database/compose.yml restart postgres
```

Para validar la conexión desde el host, usa `psql`, que solicitará la
contraseña sin mostrarla:

```bash
psql -h 127.0.0.1 -p 5433 -U postgres -d postgres -W
```

Los archivos del clúster quedan en el volumen `sgra-postgres-data`, montado
en `/var/lib/postgresql/data`. Detener o recrear el contenedor conserva el
volumen. Las variables `POSTGRES_*` inicializan un volumen vacío; editar la
contraseña del archivo después del primer arranque no cambia la del rol existente.
La publicación en loopback limita el acceso desde el host; los contenedores
en `sgra-network` también pueden alcanzar el servicio y deben ser de confianza.

## Respaldos y estado de la migración

`backups/` contiene el dump de `SGRA-PRUEBA-03` y el SQL original de roles.
Ambos quedan fuera de Git y del contexto Docker del backend. El dump se
inspeccionó con `pg_restore --list` y se leyó completo con salida a `/dev/null`,
sin conexión a una base de datos. PostgreSQL local está inicializado y se
verificó con `pg_isready` y una consulta autenticada con `psql`.

## Restauración realizada

`SGRA-PRUEBA-03` se restauró con PostgreSQL 17.12, codificación `UTF8`,
locale libc `en_US.utf8` y propietario `sgra_app`. La creación de la base
se hizo fuera de una transacción; el contenido se cargó en una sola
transacción, con `ON_ERROR_STOP`. La base, los registros y los roles
persistieron tras reiniciar el servicio `postgres`.

### Adaptación de roles y permisos

- `backups/roles-local.sql` contiene 28 roles y 42 membresías. Conserva los
  nombres y atributos de los roles funcionales, sus ajustes `search_path`
  y las opciones `ADMIN`, `INHERIT` y `SET` de las membresías retenidas.
  No se copiaron contraseñas ni se otorgó `SUPERUSER` a roles funcionales.
- Se conserva `azure_pg_admin` exclusivamente como propietario de `public`
  y rol de compatibilidad `NOLOGIN`, sin privilegios administrativos ni
  membresías. No se crearon `azuresu` ni `replication`. Se omitieron 19
  membresías de infraestructura y 2 etiquetas de autenticación Azure.
  En 30 membresías funcionales, `postgres` sustituye a `azuresu` como
  otorgante; los otorgantes funcionales se conservan.
- `restore-tmp/azure-excluidas.list` identifica las 75 entradas exactas de
  ACL de `pg_catalog` que se omitieron: permisos de infraestructura sobre
  funciones y vistas internas, incluidos catálogos de replicación. No se
  omitieron objetos ni registros de aplicación. Se conservaron las ACL
  funcionales, sus privilegios predeterminados y los propietarios.
- Los 11 roles con atributo `LOGIN` quedaron sin contraseña. Cuando uno
  requiera acceso autenticado, usa `\password nombre_del_rol` desde una
  sesión administrativa interactiva y prueba la conexión con `psql -W`.

### Repetición en una instancia nueva

Comprueba primero que la base de destino y los roles del SGRA no existan
en esa instancia. Usa el cliente PostgreSQL 17, la copia de roles ya
revisada y la lista adaptada para este dump. Desde la raíz del repositorio:

```bash
umask 077
set -e -o pipefail
sha256sum -c database/restore-tmp/originales.sha256
pg_restore --exit-on-error --create \
  --use-list=database/restore-tmp/local.list --file=- \
  database/backups/SGRA-PRUEBA-03.dump \
  | sed '/^\\connect /a BEGIN;' > database/restore-tmp/restore-full.sql
printf '\nCOMMIT;\n' >> database/restore-tmp/restore-full.sql

docker exec -i sgra-postgres-local psql -X -q --single-transaction \
  -v ON_ERROR_STOP=1 -U postgres -d postgres \
  < database/backups/roles-local.sql > database/restore-tmp/restore.log 2>&1
docker exec -i sgra-postgres-local psql -X -q \
  -v ON_ERROR_STOP=1 -U postgres -d postgres \
  < database/restore-tmp/restore-full.sql >> database/restore-tmp/restore.log 2>&1
```

Detén la secuencia ante cualquier error. Como `CREATE DATABASE` no es
transaccional, una carga fallida puede dejar la base creada aunque se
revierte su contenido; inspecciona ese estado antes de reintentar. Los
archivos de trabajo y los registros están en `restore-tmp/`, ignorado por
Git y protegido con permisos `700`. Sus volcados SQL contienen datos
sensibles y no se deben compartir.

### Verificación

`restore-tmp/verificar.py` compara el SQL derivado del respaldo con los
volcados locales antes y después del reinicio. Compara las firmas, nombres
y propietarios de los objetos, las sentencias ACL, el estado exacto de
las secuencias y la cantidad y hash de las filas `COPY` por tabla. El
resultado por tabla está en `restore-tmp/conteos.tsv`. Para regenerar los
volcados locales usa `pg_dump --create` y `pg_dumpall --roles-only
--no-role-passwords` con el administrador, bajo los mismos permisos.

Se comprobaron 51 tablas, 417 filas y 51 secuencias, sin diferencias contra
el respaldo adaptado. `pgcrypto` y `plpgsql` están instaladas. No hay índices
inválidos y los 31 triggers de aplicación están habilitados. Se conservó
una FK que ya estaba declarada `NOT VALID` en el respaldo.

Se revisaron permisos efectivos mediante los catálogos y `SET ROLE`.
La prueba de autenticación con un rol funcional queda pendiente hasta
configurar su contraseña. También queda pendiente decidir si se endurecen
las rutinas `SECURITY DEFINER` restauradas; sus permisos y configuraciones
se conservaron. La comparación se realizó contra los archivos locales del
respaldo, sin conexión a Azure. El backend permanece fuera de estas fases.

## Exportación organizada y reconstrucción

La **fuente de verdad** es la base local y su catálogo. `exportar-scripts.sh`
lee un dump lógico nuevo con `pg_dump` 17 del contenedor y utiliza
`pg_restore --list` y `--use-list` para renderizar bloques completos. No
divide los cuerpos de rutinas por delimitadores SQL. Requiere Bash, Docker,
`pg_restore` local compatible con PostgreSQL 17, Python 3 (stdlib), `flock`
y GNU coreutils con soporte para `cp --update=none-fail`.
Haz la exportación sin escrituras simultáneas: el dump y las capturas de
referencia de esquema y roles son lecturas distintas.

| Ruta en `scripts/` | Contenido |
| --- | --- |
| `roles.sql`, `base-datos.sql` | Roles adaptados de fase 2 y creación de la base |
| `extensiones.sql`, `esquemas.sql` | Instalación de `pgcrypto` y esquemas; `plpgsql` viene instalado en el clúster nuevo |
| `tablas.sql`, `secuencias.sql` | Tablas y defaults separados; secuencias y `OWNED BY` |
| `funciones.sql`, `procedimientos.sql` | Rutinas propias, sin copiar implementación de extensiones |
| `vistas.sql`, `triggers.sql` | Vistas y triggers de aplicación |
| `indices.sql`, `restricciones.sql` | Índices independientes; las restricciones recrean sus propios índices |
| `permisos.sql`, `comentarios.sql` | ACL, privilegios predeterminados y comentarios |
| `propietarios.sql` | Referencia de los `ALTER … OWNER`; ya se aplican en los bloques originales |
| `orden.txt`, `.orden/` | Manifiesto y bloques ejecutables en orden TOC |
| `.referencia/`, `integridad.sha256`, `inventario.tsv` | Referencia privada, hashes del material ejecutable y recuentos TOC |

Se omiten `tipos.sql` y `politicas-rls.sql` porque no hay tipos personalizados
independientes ni políticas RLS. No hay vistas materializadas. `data/datos.sql`
contiene bloques `COPY` y estados de secuencia. Los archivos agrupados son
vistas de consulta generadas a partir de los bloques ordenados; no se ejecutan
por tipo. El manifiesto mantiene las dependencias originales de pre-data,
data y post-data. No se necesita el dump para ejecutar la reconstrucción.

Desde la raíz, con acceso a Docker:

```bash
database/tools/exportar-scripts.sh sgra-postgres-local
database/tools/verificar.sh sgra-postgres-local
```

La exportación se niega a sobrescribir `scripts/` o `data/` si contienen
archivos. Antes de reexportar, archiva ambos directorios juntos en una ruta
privada ignorada por Git. Si cambian los roles funcionales, revisa también
`backups/roles-local.sql` y verifica su reconstrucción. Las modificaciones
funcionales futuras se preparan en `migrations/` y se validan antes de
reexportar.

Para una prueba nueva, usa exclusivamente nombres de contenedor y volumen
que no existan. El siguiente ejemplo reutiliza la credencial administrativa
local, sin publicar puertos ni conectar el contenedor a `sgra-network`:

```bash
docker run -d --name sgra-postgres-validation --network none \
  --label sgra.validation=true --env-file database/.env.postgres \
  -v sgra-postgres-validation-data:/var/lib/postgresql/data \
  --health-cmd='pg_isready -h 127.0.0.1 -U postgres -d postgres' \
  postgres:17 postgres -c timezone=America/Guayaquil
# Tras confirmar estado healthy:
database/tools/reconstruir.sh sgra-postgres-validation
database/tools/verificar.sh sgra-postgres-validation
```

La reconstrucción exige una instancia inicial, aislada y etiquetada, y
rechaza el contenedor y volumen principales. Comprueba hashes y aplica roles
en una transacción, crea la base por separado y luego aplica el manifiesto
en una transacción con `ON_ERROR_STOP`. Si falla, conserva el contenedor y
el registro privado para diagnóstico; no lo limpia ni sobreescribe.
La verificación compara el SQL completo de esquema y roles, extensiones y
configuración, y el conteo y hash de las filas de cada tabla y `setval`.
La prueba de esta fase pasó los cinco controles en
`sgra-postgres-validation`: 51 tablas, 417 filas y 51 estados de secuencia.
La instancia temporal es independiente de Compose y quedó en ejecución
con `sgra-postgres-validation-data`, sin puertos publicados.

### Publicación y seguridad pendiente

`scripts/`, `data/`, `backups/` y `restore-tmp/` quedan fuera de Git y del
contexto Docker. Los roles y ACL completos contienen identidades personales;
la inspección también señaló referencias de procedimientos a campos de
credenciales. La búsqueda por patrones no certifica que no haya secretos:
los cuerpos de rutinas, comentarios y ajustes deben revisarse antes de
publicar. Para una variante compartible, prepara una instancia
aislada, sustituye allí las identidades y valores ambientales por
equivalentes revisados, excluye los datos reales y valida esa variante por
separado. No fuerces la inclusión de la exportación completa en Git.

La fase 3 dejó sin cambios las 88 rutinas `SECURITY DEFINER`, 87 con
`EXECUTE` para `PUBLIC` y solo una con `search_path` explícito, la FK
`NOT VALID` y los 11 roles `LOGIN` sin contraseña. En esa fase no se
invocaron rutinas de la aplicación.

## Integración del backend

El backend usa `postgres:5432/SGRA-PRUEBA-03` por `sgra-network`. Su puerto HTTP
se publica en `127.0.0.1:8080`; el puerto PostgreSQL del host sigue en `5433`.
El perfil `postgres-local` exige `sgra_app`, la URL local y `sslmode=disable`.
Las herramientas PostgreSQL usan `SGRA_DB_SSL_MODE`, con `require` por defecto
fuera de ese perfil. La base de emergencia `postgres` se consulta con el
mismo `sgra_app`, y los respaldos programados usan `sgra_backup`.

El paquete privado distribuido contiene las migraciones `001` a `004`. La
migración `005` (`lectura de periodos y logo`) se aplica aparte después de
reconstruir y verificar la base; es idempotente y quedará incorporada cuando
se reexporten `scripts/` y `data/`. Sin ella, el módulo de configuración
responde HTTP 500 al listar periodos. El manifiesto reconstruye esta versión
sin volver a ejecutar las migraciones incorporadas. Las versiones
anteriores se conservaron en `restore-tmp/linea-base-fase3.*` y
`restore-tmp/linea-base-001-003.*`. Se reconstruyeron las 51 tablas, 417
filas y 51 estados de secuencia en un destino aislado; configurar los roles
técnicos y sincronizar los cinco roles individuales no alteró la verificación
del esquema, las ACL ni los datos.

Los recordatorios SMTP y los respaldos programados empiezan pausados en
local. Antes de activarlos, revisa los permisos del job, las tareas y
destinatarios restaurados y la ruta de copia local; activarlos puede enviar
correos o escribir en Blob Storage. No se cambiaron las demás integraciones.

### Habilitar una cuenta restaurada

El login busca el usuario en `seguridad.tbaccesos`, comprueba el estado y
valida la contraseña de aplicación con BCrypt. Para una cuenta activa con
roles, recupera la credencial PostgreSQL mediante
`seguridad.fn_get_server_credential` y crea una sesión HTTP; el pool del rol
`l_*` se abre al primer acceso que requiere una conexión individual.
Por eso, «credenciales inválidas» de aplicación se investiga antes de
restablecer contraseñas PostgreSQL. Una sesión abierta tampoco certifica
que el rol dinámico pueda conectarse.

1. Prueba una cuenta autorizada en validación con la contraseña de la
   aplicación vigente en la fecha del respaldo. Distingue usuario ausente,
   cuenta inactiva, BCrypt rechazado, error de descifrado y permisos SQL.
2. Si la cuenta abre sesión pero el pool devuelve `28P01`, verifica el
   estado del rol correspondiente en `pg_roles` y si tiene contraseña en
   `pg_authid`, consultando solo el indicador `rolpassword IS NOT NULL`.
   No exportes el hash ni imprimas la credencial descifrada.
3. Alinea únicamente el rol autorizado en el entorno local. Si conoces
   de forma legítima la contraseña del servidor que espera la cuenta, usa
   `\password nombre_del_rol` desde una sesión administrativa de `psql` en
   el contenedor de validación. Es un prompt oculto. La contraseña de la
   aplicación y la del rol PostgreSQL son distintas. Si no dispones del
   valor legítimo, usa una sincronización individual autorizada que
   produzca un verificador SCRAM en memoria desde la credencial existente;
   no vuelques la salida de la función de descifrado ni edites la fila
   cifrada para probar.
4. Comprueba un endpoint que use el pool después del login y luego el
   cierre de sesión. Repite en la base principal solo cuando se autorice
   expresamente esa cuenta. Nunca uses `postgres` como identidad habitual
   de la aplicación.

#### Sincronizar los roles individuales en una reconstrucción autorizada

Primero prepara una copia PostgreSQL aislada con etiqueta
`sgra.validation=true`, red Docker `none` y volumen diferente del principal.
Usa un backend de validación que comparta su espacio de red y tenga
configurados la contraseña local de `sgra_app` y la clave maestra original.
La contraseña del administrador debe estar configurada en el entorno
privado del contenedor PostgreSQL, como en `database/.env.postgres`. Aplica
en la copia `004_lectura_relaciones_de_autenticacion.sql` si su línea base
todavía no la incluye. El operador necesita Docker, `javac` y `jar` de Java 21.

Después de un login de prueba autorizado, desde la raíz del repositorio:

```bash
database/tools/sincronizar-roles.sh \
  sgra-postgres-validation sgra-backend-validation --ultima-cuenta-validada
database/tools/sincronizar-roles.sh \
  sgra-postgres-validation sgra-backend-validation --activas
```

El primer modo selecciona la última cuenta que inició sesión correctamente
en ese backend. El segundo toma solo cuentas activas con roles de aplicación
activos y una asociación individual no ambigua. Para cada caso usa
`seguridad.fn_get_server_credential` como `sgra_app`; el administrador local
solo configura una contraseña SCRAM cuando el rol elegible no tiene una.
No extrae contraseñas a archivos. Excluye roles ausentes, `NOLOGIN`, roles
con `SUPERUSER`, `CREATEROLE`, `REPLICATION` o `BYPASSRLS`, y los que tienen
`CREATEDB` y una contraseña local ya configurada. Un rol individual elegible
sin contraseña conserva su `CREATEDB` preexistente, si lo tiene. Para los
demás roles con contraseña local, la verifica por TCP; incluso si no
coincide, la conserva. Después comprueba la identidad en el pool y su
reutilización. El informe solo presenta recuentos.

Los dos modos de validación rechazan la base principal y sus volúmenes.
El modo explícito `--principal` exige los dos servicios Compose del SGRA y
comprueba que `postgres` resuelva al PostgreSQL local principal. Ninguna
invocación cambia contraseñas de aplicación, hashes BCrypt, permisos de roles
individuales ni la clave maestra. Si hay asociaciones ambiguas o credenciales
no verificadas, revísalas individualmente; no repitas la prueba con
contraseñas supuestas.

### Instalación para un integrante autorizado

1. Clona el repositorio autorizado y solicita por un canal cifrado y con
   acceso controlado el paquete privado **completo** de `database/scripts/`
   (incluidos sus directorios ocultos) y `database/data/`. Obtén por el
   gestor de secretos autorizado la clave maestra original y las
   credenciales de Blob Storage, Groq y del modo de emergencia. No publiques
   estos archivos ni datos de SGRA en GitHub.
2. Crea `database/.env.postgres` y `.env.docker.local` a partir de sus
   plantillas y aplica permisos `600`. Configura contraseñas locales para
   el administrador PostgreSQL y para `sgra_app` y `sgra_backup`. Conserva
   `postgres` como host del backend y ambas tareas automáticas en `false`.
3. Crea la red compartida y levanta solo PostgreSQL:

   ```bash
   docker network inspect sgra-network >/dev/null 2>&1 || docker network create sgra-network
   docker compose -f database/compose.yml up -d --wait postgres
   database/tools/reconstruir.sh sgra-postgres-local --principal-vacio
   database/tools/verificar.sh sgra-postgres-local
   ```

   El reconstructor exige un clúster inicial y se niega a sobrescribir bases
   o roles. No se necesita el dump original ni acceso a Azure PostgreSQL.

   Si el paquete recibido todavía no incorpora la migración `005`, aplícala
   después de `verificar.sh`:

   ```bash
   docker exec -i sgra-postgres-local psql -X -v ON_ERROR_STOP=1 \
     -U postgres -d SGRA-PRUEBA-03 -f - \
     < database/migrations/005_lectura_periodos_y_logo_sgra_app.sql
   ```

   Es idempotente y solo otorga lectura a `sgra_app`. Sin ella, el módulo
   de configuración falla al cargar los periodos.
4. Desde un terminal, ejecuta `docker exec -it sgra-postgres-local psql
   -X -U postgres -d postgres` y usa `\password sgra_app` y
   `\password sgra_backup`. Introduce por los prompts ocultos las mismas
   contraseñas locales que configuraste en `.env.docker.local`. Sal con `\q`.
5. Construye la imagen y usa una instancia transitoria sin HTTP para aportar
   la configuración al sincronizador:

   ```bash
   docker compose build backend
   bootstrap=$(docker compose run -d --no-deps --entrypoint sleep backend infinity)
   database/tools/sincronizar-roles.sh sgra-postgres-local "$bootstrap" --principal
   docker stop "$bootstrap"
   docker compose up -d --wait backend
   ```

   Ejecuta Docker con los permisos autorizados de tu equipo. Si el
   sincronizador informa de incompatibilidades, no sobrescribas credenciales
   existentes sin investigar.
6. Comprueba `docker compose ps` y el login en `http://127.0.0.1:8080`.
   `/api/auth/me` devuelve 401 sin sesión. Con una cuenta válida, verifica
   la sesión, la consulta correspondiente a su rol y el cierre de sesión.
   El combo de roles requiere una sesión con credenciales PostgreSQL
   individuales que hereden `role_admin` o `role_administrador`. No actives
   recordatorios ni respaldos automáticos hasta revisar sus configuraciones.

### Alcance del respaldo de la aplicación

`BackupServiceImpl` ejecuta `pg_dump -Fc` para una sola base, comprime el
archivo en ZIP y en operación normal lo envía a Blob Storage. El dump
contiene los datos, objetos, valores de secuencia, propietarios, comentarios
y ACL de la base. Los propietarios y las ACL **referencian** roles; la
definición de roles, membresías, contraseñas y configuraciones globales del
clúster no se incluye. Conserva `backups/roles-local.sql` y, si se precisa
inventariar los roles vigentes, usa `pg_dumpall --roles-only
--no-role-passwords` de forma separada y privada. Ese inventario incluye
roles preexistentes del clúster (como `postgres`): no lo apliques sin revisar.

El catálogo de 989 entradas del respaldo Azure contiene 75 ACL de
`pg_catalog` que se omitieron de forma explícita al migrar. El catálogo local
de 914 entradas conserva el mismo recuento para cada tipo de objeto de
aplicación. Ambos presentan tres entradas internas que no se imprimen como
objetos seleccionables con `pg_restore --create --list` (986 y 911
respectivamente). Los permisos nuevos sobre objetos con ACL existentes
modifican su contenido, no el número de entradas del catálogo.

En fase 5 se ejecutó el `BackupServiceImpl` del JAR construido apuntando a
PostgreSQL por loopback, con un receptor HTTP local en lugar de Azure Blob
Storage. El proceso usó `sgra_backup` y el `pg_dump` 18.7 disponible en el
host. Se comparó el ZIP extraído contra otro volcado de la misma base
obtenido con `postgres` para la verificación: coincidieron el DDL, los
propietarios, las ACL, las 417 filas de 51 tablas y los 51 estados de
secuencia. El cliente 17.12 del contenedor ya había pasado la generación y
lectura de un dump en validación en fase 4. En el cierre de fase 5 se
generó otro ZIP ejecutando `BackupServiceImpl` con el cliente 17.12 del
contenedor y un receptor HTTP de loopback. Se restauró efectivamente en
`sgra-postgres-zip-cierre` con PostgreSQL 17.12, después de aplicar
`backups/roles-local.sql`. Se comprobó la coincidencia de definiciones,
propietarios, ACL, filas y secuencias contra el origen. La prueba no
escribió en Azure Blob Storage.

`sgra_backup` no es superusuario, no tiene `CREATEROLE`, `REPLICATION` ni
`BYPASSRLS`, y no recibió privilegios en esta fase. Su atributo `CREATEDB`
preexistente lo utiliza la restauración a una base nueva; no es necesario
para `pg_dump`.
