-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict f5FlaH4C0UVahpWb9DPaZcYDfHJLAsjvvGh4npU04MC9u6ErdcKdn3Cbdy4zivQ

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
-- Name: PROCEDURE sp_up_asignar_areatrabajo(IN p_idrefuerzopresencial integer, IN p_idareatrabajo integer, OUT p_mensaje text, OUT p_exito boolean); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE reforzamiento.sp_up_asignar_areatrabajo(IN p_idrefuerzopresencial integer, IN p_idareatrabajo integer, OUT p_mensaje text, OUT p_exito boolean) TO l_pedro_gestor;
GRANT ALL ON PROCEDURE reforzamiento.sp_up_asignar_areatrabajo(IN p_idrefuerzopresencial integer, IN p_idareatrabajo integer, OUT p_mensaje text, OUT p_exito boolean) TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict f5FlaH4C0UVahpWb9DPaZcYDfHJLAsjvvGh4npU04MC9u6ErdcKdn3Cbdy4zivQ

