#!/usr/bin/env bash
set -euo pipefail
umask 077
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
if (( $# != 1 )); then
  echo "Uso: $0 CONTENEDOR_A_VERIFICAR" >&2
  exit 2
fi
(cd scripts && sha256sum --quiet -c integridad.sha256)
mkdir -p -m 700 restore-tmp
work=$(mktemp -d restore-tmp/verificacion.XXXXXXXX)
dump=(docker exec "$1" pg_dump -w -h /var/run/postgresql -U postgres)
db=SGRA-PRUEBA-03
"${dump[@]}" --schema-only --create --restrict-key=SGRAVerificacion "$db" > "$work/esquema.sql" 2>"$work/verificar.log"
"${dump[@]}" --data-only --restrict-key=SGRAVerificacion "$db" > "$work/datos.sql" 2>>"$work/verificar.log"
docker exec "$1" pg_dumpall -w -h /var/run/postgresql -U postgres --roles-only --no-role-passwords \
  --restrict-key=SGRAVerificacion > "$work/roles-vivos.sql" 2>>"$work/verificar.log"
docker exec -i "$1" psql -XAtw -h /var/run/postgresql -U postgres \
  -v ON_ERROR_STOP=1 -d "$db" < tools/metadatos.sql > "$work/metadatos.tsv" 2>>"$work/verificar.log"
python3 tools/catalogo.py verificar "$work"
