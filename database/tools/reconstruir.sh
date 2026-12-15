#!/usr/bin/env bash
set -euo pipefail
umask 077
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
if (( $# < 1 || $# > 2 )) || [[ ${2:-} != "" && ${2:-} != --principal-vacio ]]; then
  echo "Uso: $0 CONTENEDOR [--principal-vacio]" >&2
  exit 2
fi
destination=$1
db=SGRA-PRUEBA-03
profile=$(docker inspect --format '{{.Name}} {{.HostConfig.NetworkMode}} {{index .Config.Labels "sgra.validation"}} {{range .Mounts}}{{.Name}} {{end}}' "$destination")
if [[ ${2:-} == --principal-vacio ]]; then
  service=$(docker inspect --format '{{index .Config.Labels "com.docker.compose.project"}}/{{index .Config.Labels "com.docker.compose.service"}}' "$destination")
  if [[ $destination != sgra-postgres-local || $profile != "/$destination sgra-network "* ||
        " $profile " != *" sgra-postgres-data "* || $service != sgra-database/postgres ]]; then
    echo "Destino rechazado: no es el servicio PostgreSQL del Compose local." >&2
    exit 1
  fi
elif [[ $profile != "/$destination none true "* || $destination == sgra-postgres-local ||
        " $profile " == *" sgra-postgres-data "* ]]; then
  echo "Destino rechazado: se requiere un contenedor aislado, etiquetado y sin el volumen principal." >&2
  exit 1
fi
psql=(docker exec -i "$destination" psql -X -q -w -U postgres -h /var/run/postgresql -v ON_ERROR_STOP=1)
state=$("${psql[@]}" -At -d postgres -c "
  SELECT current_user = 'postgres'
     AND current_setting('server_version_num')::int / 10000 = 17
     AND NOT EXISTS (SELECT FROM pg_database WHERE datname NOT IN ('postgres','template0','template1'))
     AND NOT EXISTS (SELECT FROM pg_roles WHERE rolname <> 'postgres' AND rolname !~ '^pg_');
")
if [[ $state != t ]]; then
  echo "Destino rechazado: se requiere PostgreSQL 17 con bases y roles iniciales exclusivamente." >&2
  exit 1
fi

(cd scripts && sha256sum --quiet -c integridad.sha256)
mkdir -p -m 700 restore-tmp
log=$(mktemp restore-tmp/reconstruccion.XXXXXXXX)
echo "Reconstrucción en $destination. Registro protegido: $log"
{
  "${psql[@]}" --single-transaction -d postgres -f - < scripts/roles.sql
  "${psql[@]}" -d postgres -f - < scripts/base-datos.sql
  while IFS= read -r file; do
    cat -- "scripts/$file" || exit 1
  done < scripts/orden.txt | "${psql[@]}" --single-transaction -d "$db" -f -
} >> "$log" 2>&1
echo "Reconstrucción finalizada en $destination."
