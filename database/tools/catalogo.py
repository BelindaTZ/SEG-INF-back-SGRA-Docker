"""Clasifica entradas TOC sin interpretar ni dividir sentencias SQL."""

from collections import Counter
from difflib import SequenceMatcher
from hashlib import sha256
from itertools import groupby
from pathlib import Path
import re
import secrets
import shutil
import subprocess
import sys


CATEGORIES = {
    "DATABASE": "base-datos", "DATABASE PROPERTIES": "base-datos",
    "EXTENSION": "extensiones", "SCHEMA": "esquemas",
    "TYPE": "tipos", "DOMAIN": "tipos", "SHELL TYPE": "tipos",
    "TABLE": "tablas", "DEFAULT": "tablas",
    "SEQUENCE": "secuencias", "SEQUENCE OWNED BY": "secuencias",
    "FUNCTION": "funciones", "PROCEDURE": "procedimientos",
    "TRIGGER": "triggers", "VIEW": "vistas", "MATERIALIZED VIEW": "vistas",
    "INDEX": "indices", "INDEX ATTACH": "indices",
    "CONSTRAINT": "restricciones", "FK CONSTRAINT": "restricciones",
    "CHECK CONSTRAINT": "restricciones",
    "ROW SECURITY": "politicas-rls", "POLICY": "politicas-rls",
    "ACL": "permisos", "DEFAULT ACL": "permisos", "COMMENT": "comentarios",
    "TABLE DATA": "datos", "SEQUENCE SET": "datos",
    "MATERIALIZED VIEW DATA": "datos",
}
DESCRIPTIONS = sorted(CATEGORIES, key=len, reverse=True)


def pg_restore(archive, *options):
    return subprocess.check_output(["pg_restore", *options, str(archive)])


def read_toc(archive):
    for line in pg_restore(archive, "--create", "--list").decode().splitlines():
        entry = re.fullmatch(r"(\d+); \d+ \d+ (.+)", line)
        if not entry:
            if not line or line.startswith(";"):
                continue
            raise ValueError("Formato TOC inesperado")
        descriptor = entry[2]
        for kind in DESCRIPTIONS:
            if descriptor.startswith(kind + " "):
                schema = descriptor[len(kind) + 1:].split(maxsplit=1)[0]
                if kind == "SCHEMA":
                    schema = descriptor.split()[2]
                yield CATEGORIES[kind], schema, kind, entry[1], line
                break
        else:
            raise ValueError(f"Entrada TOC {entry[1]} sin categoría; revisa el catálogo privado")


def owner_commands(archive, toc_file, key):
    def definition_lines(sql):
        return [
            line for line in sql.splitlines(keepends=True)
            if not (line.startswith(b"-- Name: ") and b"; Owner: " in line)
        ]

    args = ("--schema-only", "--create", f"--use-list={toc_file}",
            f"--restrict-key={key}", "--file=-")
    full = definition_lines(pg_restore(archive, *args))
    no_owner = definition_lines(pg_restore(archive, *args, "--no-owner"))
    for operation, i, j, k, end in SequenceMatcher(None, no_owner, full, autojunk=False).get_opcodes():
        if operation == "equal":
            continue
        if any(line.strip() for line in no_owner[i:j]):
            raise ValueError("El modo sin propietario cambió SQL no esperado")
        for line in full[k:end]:
            if line.strip():
                if not (line.startswith(b"ALTER ") and b" OWNER TO " in line):
                    raise ValueError("El cambio de propietario no es un ALTER OWNER aislado")
                yield line


def export(work):
    archive = work / "origen.dump"
    scripts = work / "scripts"
    blocks = scripts / ".orden"
    blocks.mkdir(parents=True)
    reference = scripts / ".referencia"
    reference.mkdir()
    for name in ("esquema.sql", "roles-vivos.sql", "metadatos.tsv"):
        shutil.copyfile(work / name, reference / name)
    shutil.copyfile("backups/roles-local.sql", scripts / "roles.sql")

    entries = list(read_toc(archive))
    listing = work / "catalogo.list"
    listing.write_text("".join(f"{e[4]}\n" for e in entries))
    selection = work / "seleccion.list"
    key = secrets.token_hex()
    owners = list(owner_commands(archive, listing, key))
    if owners:
        (scripts / "propietarios.sql").write_bytes(
            b"-- Referencia: se aplican dentro de los bloques ordenados.\n" + b"".join(owners)
        )

    order = []
    data_written = False
    database_written = False
    groups = groupby(entries, lambda e: (e[0], "-" if e[0] == "datos" else e[1]))
    for number, ((category, schema), group) in enumerate(groups, start=1):
        selection.write_text("".join(f"{e[4]}\n" for e in group))
        args = ["--exit-on-error", f"--use-list={selection}", "--file=-"]
        heading = f"-- {category}; esquema: {schema}\n".encode()
        if category == "base-datos":
            if database_written or order:
                raise ValueError("Entrada DATABASE fuera de posición")
            database_written = True
            (scripts / "base-datos.sql").write_bytes(heading + pg_restore(archive, *args, "--create"))
        elif category == "datos":
            if data_written:
                raise ValueError("TOC contiene más de un bloque de datos no contiguo")
            data_written = True
            (work / "datos.sql").write_bytes(heading + pg_restore(archive, *args))
            order.append("../data/datos.sql")
        else:
            name = f".orden/{number:03d}-{category}.sql"
            sql = heading + pg_restore(archive, *args)
            (scripts / name).write_bytes(sql)
            with (scripts / f"{category}.sql").open("ab") as file:
                file.write(sql)
            order.append(name)
    if not database_written or not data_written:
        raise ValueError("El catálogo no contiene la base y los datos requeridos")
    (scripts / "orden.txt").write_text("\n".join(order) + "\n")

    totals = Counter(entry[0] for entry in entries)
    totals["propietarios"] = len(owners)
    totals["roles"] = sum(l.startswith(b"CREATE ROLE ") for l in (scripts / "roles.sql").read_bytes().splitlines())
    (scripts / "inventario.tsv").write_text(
        "script\tentradas\n" + "".join(f"{name}.sql\t{count}\n" for name, count in sorted(totals.items()))
    )
    files = ["orden.txt", "roles.sql", "base-datos.sql", ".referencia/esquema.sql",
             ".referencia/roles-vivos.sql", ".referencia/metadatos.tsv", *order]
    with (scripts / "integridad.sha256").open("w") as manifest:
        for name in files:
            path = work / "datos.sql" if name == "../data/datos.sql" else scripts / name
            manifest.write(f"{sha256(path.read_bytes()).hexdigest()}  {name}\n")
    print(f"{len(entries)} entradas TOC; {len(order)} bloques en el manifiesto.")


def data_inventory(path):
    copies, sequences = {}, {}
    current = None
    for line in path.read_bytes().split(b"\n"):
        if current is not None:
            if line == b"\\.":
                copies[current] = len(rows), sha256(b"\n".join(sorted(rows))).hexdigest()
                current = None
            else:
                rows.append(line)
        elif line.startswith(b"COPY ") and line.endswith(b" FROM stdin;"):
            current = line
            rows = []
        elif line.startswith(b"SELECT pg_catalog.setval("):
            sequences[line.split(b",", 1)[0]] = line
    if current is not None:
        raise ValueError("Bloque COPY incompleto")
    return copies, sequences


def verify(work):
    reference = Path("scripts/.referencia")
    expected_data = data_inventory(Path("data/datos.sql"))
    actual_data = data_inventory(work / "datos.sql")
    checks = {
        "estructura, firmas, definiciones, propietarios y ACL":
            (reference / "esquema.sql").read_bytes() == (work / "esquema.sql").read_bytes(),
        "roles y membresías":
            (reference / "roles-vivos.sql").read_bytes() == (work / "roles-vivos.sql").read_bytes(),
        "extensiones instaladas y configuración de base":
            (reference / "metadatos.tsv").read_bytes() == (work / "metadatos.tsv").read_bytes(),
        "conteo y hash de filas por tabla": expected_data[0] == actual_data[0],
        "valores y estados de secuencia": expected_data[1] == actual_data[1],
    }
    for label, passed in checks.items():
        print(f"{'OK' if passed else 'DIFERENCIA'}: {label}")
    print(f"{len(actual_data[0])} tablas, {sum(n for n, _ in actual_data[0].values())} filas, "
          f"{len(actual_data[1])} secuencias. Comparación privada: {work}.")
    if not all(checks.values()):
        raise SystemExit(1)


if __name__ == "__main__":
    {"exportar": export, "verificar": verify}[sys.argv[1]](Path(sys.argv[2]))
