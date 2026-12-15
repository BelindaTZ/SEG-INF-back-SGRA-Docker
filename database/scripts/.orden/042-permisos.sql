-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict 0IAopPn4YHfBxMzcgHJFSWv6S0sWfYSxcbOcAP9ZwC5dzRdMPsbf3Eo9vTJagC4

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
-- Name: FUNCTION fn_vlboolean_disponibilidad_correo(p_correo character varying, p_identificador_actual character varying); Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON FUNCTION general.fn_vlboolean_disponibilidad_correo(p_correo character varying, p_identificador_actual character varying) TO sgra_app;
GRANT ALL ON FUNCTION general.fn_vlboolean_disponibilidad_correo(p_correo character varying, p_identificador_actual character varying) TO role_coordinador;
GRANT ALL ON FUNCTION general.fn_vlboolean_disponibilidad_correo(p_correo character varying, p_identificador_actual character varying) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict 0IAopPn4YHfBxMzcgHJFSWv6S0sWfYSxcbOcAP9ZwC5dzRdMPsbf3Eo9vTJagC4

