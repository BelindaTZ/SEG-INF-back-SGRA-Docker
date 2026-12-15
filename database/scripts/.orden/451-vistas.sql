-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict CJxbdNNwSt860DFUgwTuS6T52sZdd5ISln7206C2Q2WFheivO4fbgmyekdSwFaG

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
-- Name: vw_dashboard_asistencia; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_dashboard_asistencia AS
 SELECT sr.idperiodo,
    count(ar.idasistencia) AS total_sesiones_registradas,
    sum(
        CASE
            WHEN (ar.asistencia = true) THEN 1
            ELSE 0
        END) AS total_asistencias,
    sum(
        CASE
            WHEN (ar.asistencia = false) THEN 1
            ELSE 0
        END) AS total_inasistencias,
    COALESCE(round((((sum(
        CASE
            WHEN (ar.asistencia = true) THEN 1
            ELSE 0
        END))::numeric / (NULLIF(count(ar.idasistencia), 0))::numeric) * (100)::numeric), 2), (0)::numeric) AS porcentaje_asistencia,
    COALESCE(round((((sum(
        CASE
            WHEN (ar.asistencia = false) THEN 1
            ELSE 0
        END))::numeric / (NULLIF(count(ar.idasistencia), 0))::numeric) * (100)::numeric), 2), (0)::numeric) AS tasa_inasistencia
   FROM ((reforzamiento.tbasistenciasrefuerzos ar
     JOIN reforzamiento.tbparticipantes p ON ((ar.idparticipante = p.idparticipante)))
     JOIN reforzamiento.tbsolicitudesrefuerzos sr ON ((p.idsolicitudrefuerzo = sr.idsolicitudrefuerzo)))
  GROUP BY sr.idperiodo;


ALTER VIEW reforzamiento.vw_dashboard_asistencia OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict CJxbdNNwSt860DFUgwTuS6T52sZdd5ISln7206C2Q2WFheivO4fbgmyekdSwFaG

