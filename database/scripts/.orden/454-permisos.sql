-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict QRf4y3lJFhvEnklUtmJ2cZeoq9ag1dOQ2caNLw3pIUAZsQHRj3Af4QGUSKMhmtD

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
-- Name: TABLE vw_dashboard_kpis_solicitudes; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO role_administrador;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO sgra_app;
GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.vw_dashboard_kpis_solicitudes TO role_docente;


--
-- PostgreSQL database dump complete
--

\unrestrict QRf4y3lJFhvEnklUtmJ2cZeoq9ag1dOQ2caNLw3pIUAZsQHRj3Af4QGUSKMhmtD

