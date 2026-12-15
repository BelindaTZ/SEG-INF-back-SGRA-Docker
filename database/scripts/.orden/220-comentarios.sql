-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict V8DDekbuSjGeCJvDzLflcBFMWoCVeViVt1VE81Vh4pzcckc2XaDBenrglfYaURW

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
-- Name: PROCEDURE sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean); Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_idrol integer, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) IS 'Crea credenciales de acceso APP (tbaccesos) para un usuario nuevo cargado vía Excel.
   Estado inicial = ''C'' (Cambiar contraseña). Contraseña temporal = cédula hasheada con bcrypt.
   Llamar DESPUÉS de que el usuario ya exista en general.tbusuarios.';


--
-- PostgreSQL database dump complete
--

\unrestrict V8DDekbuSjGeCJvDzLflcBFMWoCVeViVt1VE81Vh4pzcckc2XaDBenrglfYaURW

