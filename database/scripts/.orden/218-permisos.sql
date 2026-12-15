-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict m8A8ctRUzRSWAii7fR2PdGsCDp9jS7x8JccKUDwI5EDPJG0K8Hw0t7eJfD2KbnT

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
-- Name: PROCEDURE sp_in_creargusuario(IN p_gusuario character varying, IN p_gcontrasena text, IN p_roles text, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_in_creargusuario(IN p_gusuario character varying, IN p_gcontrasena text, IN p_roles text, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict m8A8ctRUzRSWAii7fR2PdGsCDp9jS7x8JccKUDwI5EDPJG0K8Hw0t7eJfD2KbnT

