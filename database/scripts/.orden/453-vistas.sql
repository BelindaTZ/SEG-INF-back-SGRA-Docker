-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict iM2E8rDcUet1IXjO8nJhvuzfjJDAsKYwBjWACjEVSud3ShuXoG2keFuVxMJgaqu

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
-- Name: vw_dashboard_kpis_solicitudes; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_dashboard_kpis_solicitudes AS
 SELECT sr.idperiodo,
    count(sr.idsolicitudrefuerzo) AS total_solicitudes,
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
   FROM (reforzamiento.tbsolicitudesrefuerzos sr
     JOIN reforzamiento.tbestadossolicitudesrefuerzos esr ON ((sr.idestadosolicitudrefuerzo = esr.idestadosolicitudrefuerzo)))
  GROUP BY sr.idperiodo;


ALTER VIEW reforzamiento.vw_dashboard_kpis_solicitudes OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict iM2E8rDcUet1IXjO8nJhvuzfjJDAsKYwBjWACjEVSud3ShuXoG2keFuVxMJgaqu

