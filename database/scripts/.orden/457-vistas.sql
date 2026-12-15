-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict sfQ2a4e7EjLXsA8Nlh41gSbGrlhpX3ELVi2eMVgPlsxLdRmhBFwXaItG0ta2x88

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
-- Name: vw_dashboard_solicitudes_materia; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_dashboard_solicitudes_materia AS
 SELECT sr.idperiodo,
    a.asignatura,
    count(sr.idsolicitudrefuerzo) AS total_materia,
    sum(
        CASE
            WHEN ((esr.nombreestado)::text = 'Pendiente'::text) THEN 1
            ELSE 0
        END) AS pendientes,
    sum(
        CASE
            WHEN ((esr.nombreestado)::text <> 'Pendiente'::text) THEN 1
            ELSE 0
        END) AS gestionadas
   FROM ((reforzamiento.tbsolicitudesrefuerzos sr
     JOIN academico.tbasignaturas a ON ((sr.idasignatura = a.idasignatura)))
     JOIN reforzamiento.tbestadossolicitudesrefuerzos esr ON ((sr.idestadosolicitudrefuerzo = esr.idestadosolicitudrefuerzo)))
  GROUP BY sr.idperiodo, a.asignatura
  ORDER BY (count(sr.idsolicitudrefuerzo)) DESC;


ALTER VIEW reforzamiento.vw_dashboard_solicitudes_materia OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict sfQ2a4e7EjLXsA8Nlh41gSbGrlhpX3ELVi2eMVgPlsxLdRmhBFwXaItG0ta2x88

