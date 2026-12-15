# Migraciones de PostgreSQL

Esta carpeta contiene cambios SQL revisados y aplicados manualmente. No tiene
un ejecutor automático configurado.

1. Escribe cada cambio como un archivo nuevo, con un prefijo ordenable y un
   nombre descriptivo, por ejemplo `001_descripcion.sql`. No edites una
   migración que ya se aplicó.
2. Documenta precondiciones, impacto sobre datos y roles, y recuperación.
   Usa transacciones donde PostgreSQL lo permita; separa las operaciones que
   deban ejecutarse fuera de ellas.
3. Revisa el SQL para impedir que se publiquen datos, credenciales o
   identidades personales. Valida la migración en una instancia aislada
   reconstruida a partir de los scripts.
4. Tras aprobar el cambio, aplícalo de forma controlada y vuelve a exportar
   la base resultante. No edites manualmente los archivos de `scripts/`,
   `data/` ni su manifiesto.

Los cambios de seguridad pendientes se tratarán como migraciones
independientes. No se ha incorporado Flyway.

La línea base vigente (`scripts/` y `data/`) **ya incorpora `001` a `004`**.
Al usar `tools/reconstruir.sh` sobre esa línea base, no las apliques de nuevo.
Para partir de la exportación archivada de fase 3, aplícalas en orden como
administrador de `SGRA-PRUEBA-03`. Las tres primeras aportaron los
permisos de `pgcrypto`, lectura de autenticación y configuración de la ruta
local de respaldos. Registra qué nuevas migraciones incorpora cada línea
base antes de distribuirla; no las deduzcas únicamente del nombre del archivo.

`005_lectura_periodos_y_logo_sgra_app.sql` es posterior a la línea base
distribuida. Otorga solo `SELECT` a `sgra_app` sobre
`academico.tbperiodos`, `seguridad.tblogoinstituciones` y
`general.tbinstituciones`, porque el listado de periodos y el logo usan el
datasource principal del backend. Sin esa migración, el módulo de
configuración responde HTTP 500 al cargar periodos. Aplícala después de
reconstruir y verificar la base; es idempotente. Al reexportar `scripts/` y
`data/`, quedará incorporada en la nueva línea base.

`004_lectura_relaciones_de_autenticacion.sql` se validó en la instancia
aislada antes de aplicarla en la principal. Al retirar cualquiera de sus cinco
concesiones `SELECT`, el login ordinario volvió a responder HTTP 401 al
cargar una relación inversa de Hibernate. No otorga escritura. El combo de
roles no requirió una migración adicional: usa la función de catálogo y
los roles PostgreSQL autorizados existentes.
