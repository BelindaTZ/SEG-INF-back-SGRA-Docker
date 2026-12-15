-- permisos; esquema: -
--
-- PostgreSQL database dump
--

\restrict W0nG2hS3gRpQhVJAfg6FKvi0n8pN4PvSW8bhWKQxY0xL6KYywNqAMm7oBXcSmjy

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
-- Name: SCHEMA reforzamiento; Type: ACL; Schema: -; Owner: sgra_backup
--

GRANT USAGE ON SCHEMA reforzamiento TO role_estudiante;
GRANT USAGE ON SCHEMA reforzamiento TO role_coordinador;
GRANT USAGE ON SCHEMA reforzamiento TO role_docente;
GRANT USAGE ON SCHEMA reforzamiento TO sgra_app;
GRANT USAGE ON SCHEMA reforzamiento TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict W0nG2hS3gRpQhVJAfg6FKvi0n8pN4PvSW8bhWKQxY0xL6KYywNqAMm7oBXcSmjy

