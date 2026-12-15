-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict lrnraLGlroAGZXcT2ZlkveuhglS84YCvEMkElXULS6y8p85ToXYJHKiBFqSjxMT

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
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: reforzamiento; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA reforzamiento GRANT SELECT ON TABLES TO role_coordinador;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA reforzamiento GRANT SELECT,INSERT,UPDATE ON TABLES TO role_docente;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA reforzamiento GRANT SELECT ON TABLES TO role_estudiante;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA reforzamiento GRANT SELECT ON TABLES TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict lrnraLGlroAGZXcT2ZlkveuhglS84YCvEMkElXULS6y8p85ToXYJHKiBFqSjxMT

