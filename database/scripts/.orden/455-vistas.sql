-- vistas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict p1oagSlHeodFyyyPhpji0rLcvfb6YXyLoUdYRNCoZYyePxmTxr7OiqhvrnByoXZ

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
-- Name: vw_dashboard_modalidad; Type: VIEW; Schema: reforzamiento; Owner: sgra_backup
--

CREATE VIEW reforzamiento.vw_dashboard_modalidad AS
 SELECT sr.idperiodo,
    COALESCE(m_prog.modalidad, m_car.modalidad, 'No Definida'::character varying) AS modalidad,
    count(DISTINCT sr.idsolicitudrefuerzo) AS total
   FROM ((((((reforzamiento.tbsolicitudesrefuerzos sr
     JOIN academico.tbestudiantes e ON ((sr.idestudiante = e.idestudiante)))
     JOIN academico.tbcarreras c ON ((e.idcarrera = c.idcarrera)))
     LEFT JOIN academico.tbmodalidades m_car ON ((c.idmodalidad = m_car.idmodalidad)))
     LEFT JOIN reforzamiento.tbdetallesrefuerzosprogramadas drp ON ((sr.idsolicitudrefuerzo = drp.idsolicitudrefuerzo)))
     LEFT JOIN reforzamiento.tbrefuerzosprogramados rp ON ((drp.idrefuerzoprogramado = rp.idrefuerzoprogramado)))
     LEFT JOIN academico.tbmodalidades m_prog ON ((rp.idmodalidad = m_prog.idmodalidad)))
  GROUP BY sr.idperiodo, COALESCE(m_prog.modalidad, m_car.modalidad, 'No Definida'::character varying);


ALTER VIEW reforzamiento.vw_dashboard_modalidad OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict p1oagSlHeodFyyyPhpji0rLcvfb6YXyLoUdYRNCoZYyePxmTxr7OiqhvrnByoXZ

