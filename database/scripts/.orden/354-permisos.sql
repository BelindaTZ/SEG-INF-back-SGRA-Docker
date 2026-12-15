-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict prf3a3iZk2JjWIl1qV5vtXOgRZago7NkuQ1VpmmAKgh2au9GzPwhFda5G2v5n7U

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
-- Name: TABLE tbnotificaciones; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.tbnotificaciones TO role_administrador;
GRANT SELECT,INSERT ON TABLE general.tbnotificaciones TO role_estudiante;
GRANT SELECT,INSERT ON TABLE general.tbnotificaciones TO role_docente;
GRANT SELECT,INSERT ON TABLE general.tbnotificaciones TO role_gestor_espacios_fisicos;
GRANT SELECT ON TABLE general.tbnotificaciones TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict prf3a3iZk2JjWIl1qV5vtXOgRZago7NkuQ1VpmmAKgh2au9GzPwhFda5G2v5n7U

