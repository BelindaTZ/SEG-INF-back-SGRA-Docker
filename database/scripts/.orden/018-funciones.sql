-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict cXQt8Gz3Gzp9CIx3SKcZkqcJF2lhcmhCf0zGy3MNRZztQcJigMAYVPUf2VZS50i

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
-- Name: fn_sl_info_usuario_carga(character varying); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_sl_info_usuario_carga(p_identificador character varying) RETURNS TABLE(existe_usuario boolean, id_usuario integer, nombres_actuales character varying, es_estudiante boolean, id_estudiante integer, es_docente boolean, id_docente integer)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        CASE WHEN u.idusuario IS NOT NULL THEN true ELSE false END,
        u.idusuario,
        (u.nombres || ' ' || u.apellidos)::varchar,
        CASE WHEN e.idestudiante IS NOT NULL THEN true ELSE false END,
        e.idestudiante,
        CASE WHEN d.iddocente IS NOT NULL THEN true ELSE false END,
        d.iddocente
    FROM general.tbusuarios u
    LEFT JOIN academico.tbestudiantes e ON u.idusuario = e.idusuario AND e.estado = true
    LEFT JOIN academico.tbdocentes d ON u.idusuario = d.idusuario AND d.estado = true
    WHERE u.identificador = p_identificador;
END;
$$;


ALTER FUNCTION academico.fn_sl_info_usuario_carga(p_identificador character varying) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict cXQt8Gz3Gzp9CIx3SKcZkqcJF2lhcmhCf0zGy3MNRZztQcJigMAYVPUf2VZS50i

