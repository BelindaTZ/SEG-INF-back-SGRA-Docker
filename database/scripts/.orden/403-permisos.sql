-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict NODgK3wkdGAEFIhMdr12xsA1qeLNCy3nL0N805amxRCZxDe6ECjnVnpRMgnyRxf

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
-- Name: TABLE tbgestorareastrabajos; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT SELECT,INSERT,UPDATE ON TABLE reforzamiento.tbgestorareastrabajos TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE reforzamiento.tbgestorareastrabajos TO role_coordinador;
GRANT SELECT ON TABLE reforzamiento.tbgestorareastrabajos TO role_docente;
GRANT SELECT ON TABLE reforzamiento.tbgestorareastrabajos TO role_estudiante;
GRANT SELECT ON TABLE reforzamiento.tbgestorareastrabajos TO role_pruebaprese;
GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE reforzamiento.tbgestorareastrabajos TO role_administrador;
GRANT SELECT ON TABLE reforzamiento.tbgestorareastrabajos TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict NODgK3wkdGAEFIhMdr12xsA1qeLNCy3nL0N805amxRCZxDe6ECjnVnpRMgnyRxf

