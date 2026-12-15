-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict lpQoiKeVCkGV4uNq2ogpeeV1lEIxM7U51tq7JBCPEWdEH37gVBmnxg7QtqQdPVG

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
-- Name: PROCEDURE sp_up_primer_cambio_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean); Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON PROCEDURE seguridad.sp_up_primer_cambio_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) IS 'Procesa el primer cambio de contraseña (estado=''C'').
   Pipeline completo: actualiza tbaccesos a estado=''A'', crea usuario PostgreSQL SERVER
   vía sp_in_creargusuario, y vincula en tbusuariosgestionusuarios.
   Recibe la nueva contraseña en texto plano (el SP se encarga de ambos hasheos).';


--
-- PostgreSQL database dump complete
--

\unrestrict lpQoiKeVCkGV4uNq2ogpeeV1lEIxM7U51tq7JBCPEWdEH37gVBmnxg7QtqQdPVG

