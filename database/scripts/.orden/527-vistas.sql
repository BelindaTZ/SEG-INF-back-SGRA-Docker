-- vistas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict fAVA9xemEFAM0kGwEVjDb7UoxF0vv7xKFPGSZ8bzhZL2ra5MIJy3Guf43aeZTYG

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
-- Name: vw_conexion_rol_grol; Type: VIEW; Schema: seguridad; Owner: sgra_backup
--

CREATE VIEW seguridad.vw_conexion_rol_grol AS
 SELECT r.idrol,
    r.rol,
    r.estado AS estadorol,
    gr.idgrol,
    gr.grol,
    gr.descripcion,
    gr.estado AS estadorolg,
        CASE
            WHEN (grr.idgrolrol IS NULL) THEN false
            ELSE grr.estado
        END AS relacion
   FROM ((seguridad.tbroles r
     CROSS JOIN seguridad.tbgestionroles gr)
     LEFT JOIN seguridad.tbgestionrolesroles grr ON (((grr.idgrol = gr.idgrol) AND (grr.idrol = r.idrol))));


ALTER VIEW seguridad.vw_conexion_rol_grol OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict fAVA9xemEFAM0kGwEVjDb7UoxF0vv7xKFPGSZ8bzhZL2ra5MIJy3Guf43aeZTYG

