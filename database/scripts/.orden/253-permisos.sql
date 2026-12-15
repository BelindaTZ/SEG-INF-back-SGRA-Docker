-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict HqX1B6qElggAcYzR771wV5FBB9czcgzsETXqKynfNpsH8Qxnu7ukhEg6H2AfIJq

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
-- Name: SEQUENCE tbasignaturacarreras_idasignaturacarrera_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbasignaturacarreras_idasignaturacarrera_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbasignaturacarreras_idasignaturacarrera_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict HqX1B6qElggAcYzR771wV5FBB9czcgzsETXqKynfNpsH8Qxnu7ukhEg6H2AfIJq

