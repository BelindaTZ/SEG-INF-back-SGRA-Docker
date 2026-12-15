#!/usr/bin/env bash
set -euo pipefail
umask 077
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
if (( $# != 3 )) || [[ $3 != --ultima-cuenta-validada && $3 != --activas && $3 != --principal ]]; then
  echo "Uso: $0 POSTGRES BACKEND --ultima-cuenta-validada|--activas|--principal" >&2
  exit 2
fi
postgres=$1
backend=$2
mode=$3
profile=$(docker inspect -f '{{.Name}} {{.State.Health.Status}} {{.HostConfig.NetworkMode}} {{index .Config.Labels "sgra.validation"}} {{range .Mounts}}{{.Name}} {{end}}' "$postgres")
if [[ $mode == --principal ]]; then
  pg_compose=$(docker inspect -f '{{index .Config.Labels "com.docker.compose.project"}}/{{index .Config.Labels "com.docker.compose.service"}}' "$postgres")
  backend_compose=$(docker inspect -f '{{index .Config.Labels "com.docker.compose.project"}}/{{index .Config.Labels "com.docker.compose.service"}}' "$backend")
  pg_address=$(docker inspect -f '{{with index .NetworkSettings.Networks "sgra-network"}}{{.IPAddress}}{{end}}' "$postgres")
  backend_address=$(docker exec "$backend" getent ahostsv4 postgres | awk '{print $1}' | sort -u)
  if [[ $postgres != sgra-postgres-local || $profile != "/$postgres healthy sgra-network "* ||
        " $profile " != *" sgra-postgres-data "* ||
        $pg_compose != sgra-database/postgres || $backend_compose != sgra-backend/backend ||
        -z $pg_address || $backend_address != "$pg_address" ||
        $(docker exec "$backend" printenv SGRA_DB_URL) != jdbc:postgresql://postgres:5432/SGRA-PRUEBA-03 ||
        $(docker exec "$backend" printenv SGRA_DB_SSL_MODE) != disable ]]; then
    echo "Destino rechazado: no coincide con el PostgreSQL local principal y su backend." >&2
    exit 1
  fi
  mode=--activas
else
  if [[ $postgres == sgra-postgres-local || $profile != "/$postgres healthy none true "* ||
        " $profile " == *" sgra-postgres-data "* ]]; then
    echo "Destino rechazado: exige PostgreSQL de validación saludable, aislado y sin el volumen principal." >&2
    exit 1
  fi
  id=$(docker inspect -f '{{.Id}}' "$postgres")
  if [[ $(docker inspect -f '{{.HostConfig.NetworkMode}}' "$backend") != "container:$id" ]]; then
    echo "El backend indicado no comparte el espacio de red del PostgreSQL aislado." >&2
    exit 1
  fi
fi

workspace=$(mktemp -d)
trap 'rm -rf -- "$workspace"' EXIT
docker cp "$backend:/app/sgra.jar" "$workspace/sgra.jar"
(cd "$workspace" && jar xf sgra.jar BOOT-INF)
mkdir "$workspace/classes"
javac -cp "$workspace/BOOT-INF/classes:$workspace/BOOT-INF/lib/*" -d "$workspace/classes" SincronizarRoles.java
# Solo se montan las clases compiladas; el JAR y las dependencias ya están en la imagen.
chmod 755 "$workspace" "$workspace/classes"
chmod 644 "$workspace/classes/SincronizarRoles.class"
image=$(docker inspect -f '{{.Image}}' "$backend")
{
  docker exec "$postgres" printenv -0 POSTGRES_PASSWORD
  docker exec "$backend" printenv -0 SGRA_DB_PASSWORD SGRA_MASTER_KEY
  if [[ $mode == --ultima-cuenta-validada ]]; then
    docker logs "$backend" 2>&1 | awk '
      /Login exitoso para usuario: / {
        sub(/^.*Login exitoso para usuario: /, "")
        sub(/\. Roles: .*$/, "")
        last = $0
      }
      END { printf "%s", last }
    '
  fi
} | docker run --rm -i --network "container:$postgres" \
    --mount "type=bind,source=$workspace/classes,target=/tmp/sgra-sync,readonly" \
    --entrypoint java "$image" -Dloader.path=/tmp/sgra-sync -Dloader.main=SincronizarRoles \
    -cp /app/sgra.jar org.springframework.boot.loader.launch.PropertiesLauncher "$mode"
