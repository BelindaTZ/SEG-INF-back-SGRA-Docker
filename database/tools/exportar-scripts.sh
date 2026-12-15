#!/usr/bin/env bash
set -euo pipefail
umask 077
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
if (( $# != 1 )); then
  echo "Uso: $0 CONTENEDOR_ORIGEN" >&2
  exit 2
fi
mkdir -p -m 700 restore-tmp
exec 9>restore-tmp/exportacion.lock
if ! flock -n 9; then
  echo "Ya hay una exportación en curso." >&2
  exit 1
fi
for dir in scripts data; do
  if [[ -n $(find "$dir" -mindepth 1 -print -quit 2>/dev/null) ]]; then
    echo "$dir no está vacío. Archiva la versión existente antes de reexportar." >&2
    exit 1
  fi
done

work=$(mktemp -d restore-tmp/exportacion.XXXXXXXX)
source=$1
dump=(docker exec "$source" pg_dump -w -h /var/run/postgresql -U postgres)
db=SGRA-PRUEBA-03
"${dump[@]}" --format=custom "$db" > "$work/origen.dump" 2>"$work/export.log"
"${dump[@]}" --schema-only --create --restrict-key=SGRAVerificacion "$db" > "$work/esquema.sql" 2>>"$work/export.log"
docker exec "$source" pg_dumpall -w -h /var/run/postgresql -U postgres --roles-only --no-role-passwords \
  --restrict-key=SGRAVerificacion > "$work/roles-vivos.sql" 2>>"$work/export.log"
docker exec -i "$source" psql -XAtw -h /var/run/postgresql -U postgres \
  -v ON_ERROR_STOP=1 -d "$db" < tools/metadatos.sql > "$work/metadatos.tsv" 2>>"$work/export.log"
python3 tools/catalogo.py exportar "$work"

mkdir -p -m 700 scripts data
chmod 700 scripts data
cp -r --update=none-fail -- "$work/scripts/." scripts/
cp --update=none-fail -- "$work/datos.sql" data/datos.sql
echo "Exportación publicada; archivos de trabajo protegidos en $work."
