-- vistas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict hDhJpVEvTdijWTDxrijiF8cKcdarE5izUo7g29ZcOMnN6XjIhYLaVt58L6UPRX9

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
-- Name: vw_groles; Type: VIEW; Schema: seguridad; Owner: sgra_backup
--

CREATE VIEW seguridad.vw_groles AS
 SELECT gr.idgrol,
    gr.grol AS nombre,
    gr.descripcion,
    gr.estado,
    count(DISTINCT rtg.table_schema) AS permisos,
    (gr.fechahoracreacion)::date AS fechahoracreacion
   FROM (seguridad.tbgestionroles gr
     LEFT JOIN information_schema.role_table_grants rtg ON ((((gr.rolservidor)::text = (rtg.grantee)::name) AND ((rtg.table_schema)::name <> ALL (ARRAY['information_schema'::name, 'pg_catalog'::name])))))
  GROUP BY gr.idgrol, gr.grol, gr.descripcion, gr.estado, ((gr.fechahoracreacion)::date);


ALTER VIEW seguridad.vw_groles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict hDhJpVEvTdijWTDxrijiF8cKcdarE5izUo7g29ZcOMnN6XjIhYLaVt58L6UPRX9

