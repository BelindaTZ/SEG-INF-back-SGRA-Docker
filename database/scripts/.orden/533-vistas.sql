-- vistas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict gFAwDG48QzZJsVe71tKLGTH0KjFxFGigthkBr5hpn35My8maCAL33YaFZPj9iNC

-- Dumped from database version 17.12 (Debian 17.12-1.pgdg13+1)
-- Dumped by pg_dump version 17.12 (Debian 17.12-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: vw_vw_privilegios_tablas_roles; Type: VIEW; Schema: seguridad; Owner: sgra_backup
--

CREATE VIEW seguridad.vw_vw_privilegios_tablas_roles AS
 SELECT n.nspname AS esquema,
    c.relname AS tabla,
    concat(n.nspname, '.', c.relname) AS esquematabla,
    ((d.description)::json ->> 'nombre'::text) AS nombre,
    ((d.description)::json ->> 'descripcion'::text) AS descripcion,
    ((d.description)::json ->> 'tipo'::text) AS tipo,
    COALESCE(bool_or(((iesr.privilege_type)::text = 'SELECT'::text)), false) AS pselect,
    COALESCE(bool_or(((iesr.privilege_type)::text = 'INSERT'::text)), false) AS pinsert,
    COALESCE(bool_or(((iesr.privilege_type)::text = 'UPDATE'::text)), false) AS pupdate,
    COALESCE(bool_or(((iesr.privilege_type)::text = 'DELETE'::text)), false) AS pdelete,
    gr.rolservidor,
    gr.grol AS rolmostrar
   FROM ((((pg_class c
     JOIN pg_namespace n ON ((n.oid = c.relnamespace)))
     JOIN pg_description d ON ((d.objoid = c.oid)))
     CROSS JOIN seguridad.tbgestionroles gr)
     LEFT JOIN information_schema.role_table_grants iesr ON ((((iesr.table_schema)::name = n.nspname) AND ((iesr.table_name)::name = c.relname) AND (TRIM(BOTH FROM lower((iesr.grantee)::text)) = TRIM(BOTH FROM lower((gr.rolservidor)::text))))))
  WHERE ((c.relkind = 'r'::"char") AND (d.description ~~* '{%'::text))
  GROUP BY n.nspname, c.relname, d.description, gr.rolservidor, gr.grol;


ALTER VIEW seguridad.vw_vw_privilegios_tablas_roles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gFAwDG48QzZJsVe71tKLGTH0KjFxFGigthkBr5hpn35My8maCAL33YaFZPj9iNC

