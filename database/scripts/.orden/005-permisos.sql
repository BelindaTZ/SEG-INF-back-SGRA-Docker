-- permisos; esquema: -
--
-- PostgreSQL database dump
--

\restrict yawxv7gO8srry0bDSHVLdob9paNcSBgzovvkc8rnIqAcoi5zFFC0L13TQKwfZPK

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
-- Name: SCHEMA general; Type: ACL; Schema: -; Owner: sgra_backup
--

GRANT ALL ON SCHEMA general TO role_administrador;
GRANT USAGE ON SCHEMA general TO role_estudiante;
GRANT USAGE ON SCHEMA general TO role_coordinador;
GRANT USAGE ON SCHEMA general TO role_docente;
GRANT USAGE ON SCHEMA general TO sgra_app;
GRANT USAGE ON SCHEMA general TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict yawxv7gO8srry0bDSHVLdob9paNcSBgzovvkc8rnIqAcoi5zFFC0L13TQKwfZPK

