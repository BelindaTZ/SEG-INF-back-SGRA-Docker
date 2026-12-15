-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict CWvZdp8Obf3APghZQ77ogbRc1ALPC9Zsqj74b6AIBNhrsx3lajeF7AHWf8TQbF9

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
-- Name: SEQUENCE tbareasacademicas_idareaacademica_seq; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE academico.tbareasacademicas_idareaacademica_seq TO role_administrador;
GRANT ALL ON SEQUENCE academico.tbareasacademicas_idareaacademica_seq TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict CWvZdp8Obf3APghZQ77ogbRc1ALPC9Zsqj74b6AIBNhrsx3lajeF7AHWf8TQbF9

