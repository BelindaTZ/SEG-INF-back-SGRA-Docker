-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict rXAUD0KCzBK2GgT4Rr3eK4GIK5QUa50hIINcagJ7Z082Hcq9sEztFmxzYL32tyM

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
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: general; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA general GRANT ALL ON SEQUENCES TO role_administrador;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: general; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA general GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLES TO role_administrador;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA general GRANT SELECT,INSERT,UPDATE ON TABLES TO role_coordinador;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA general GRANT SELECT ON TABLES TO role_docente;
ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA general GRANT SELECT ON TABLES TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict rXAUD0KCzBK2GgT4Rr3eK4GIK5QUa50hIINcagJ7Z082Hcq9sEztFmxzYL32tyM

