-- vistas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict l4afJYaGDdI6rTgESWoGmUqeKUNjNfKZYirFenUBpCTV5vgmFtvM8ZkTZYz7LK4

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
-- Name: vw_gusuariosgroles; Type: VIEW; Schema: seguridad; Owner: sgra_backup
--

CREATE VIEW seguridad.vw_gusuariosgroles AS
 SELECT gu.idgusuario,
    (gu.usuario)::text AS usuario,
    (gu.fechahoracreacion)::date AS fechahoracreacion,
        CASE
            WHEN (gu.estado = true) THEN 'Activo'::text
            ELSE 'Inactivo'::text
        END AS estadousuario,
    gr.idgrol,
    gr.grol,
        CASE
            WHEN (gur.estado = true) THEN 'activo'::text
            ELSE 'inactivo'::text
        END AS estadousuariorol
   FROM ((seguridad.tbgestionusuarios gu
     JOIN seguridad.tbgestionusuariosroles gur ON ((gu.idgusuario = gur.idgusuario)))
     JOIN seguridad.tbgestionroles gr ON ((gur.idgrol = gr.idgrol)));


ALTER VIEW seguridad.vw_gusuariosgroles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict l4afJYaGDdI6rTgESWoGmUqeKUNjNfKZYirFenUBpCTV5vgmFtvM8ZkTZYz7LK4

