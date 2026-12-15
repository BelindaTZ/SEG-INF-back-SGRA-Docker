-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict eCGRLqHgmEBXEnFVHn2MMzIeObwTF4tcG6iy0gDAWhyV1SUHMZ2pGi3QqOoqlnf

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
-- Name: PROCEDURE sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_nombre_rol character varying, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_nombre_rol character varying, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) TO sgra_app;
GRANT ALL ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_nombre_rol character varying, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) TO role_administrador;
GRANT ALL ON PROCEDURE seguridad.sp_in_credenciales_nuevo_usuario(IN p_idusuario integer, IN p_nombre_rol character varying, OUT p_nombreusuario character varying, OUT p_mensaje text, OUT p_exito boolean) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict eCGRLqHgmEBXEnFVHn2MMzIeObwTF4tcG6iy0gDAWhyV1SUHMZ2pGi3QqOoqlnf

