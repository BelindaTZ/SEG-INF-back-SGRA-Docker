-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict z9ETkQZdkQ3fneg2JLlk106giIzXEUbTeHQJVqciC464vGqM8xdvya2n6JKthPR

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
-- Name: fn_vlboolean_docente_clase_asignada(character varying, integer, integer, integer); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer) RETURNS boolean
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_existe integer;
BEGIN
    SELECT count(*) INTO v_existe
    FROM academico.tbclases c
    JOIN academico.tbdocentes d ON c.iddocente = d.iddocente
    JOIN general.tbusuarios u ON d.idusuario = u.idusuario
    WHERE u.identificador = p_identificador
      AND c.idasignatura = p_id_asignatura
      AND c.idperiodo = p_id_periodo
      AND c.idparalelo = p_id_paralelo
      AND c.estado = true;

    IF v_existe > 0 THEN
        RETURN true; -- Ya tiene la clase asignada
    ELSE
        RETURN false; -- Está libre para asignar
    END IF;
END;
$$;


ALTER FUNCTION academico.fn_vlboolean_docente_clase_asignada(p_identificador character varying, p_id_asignatura integer, p_id_periodo integer, p_id_paralelo integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict z9ETkQZdkQ3fneg2JLlk106giIzXEUbTeHQJVqciC464vGqM8xdvya2n6JKthPR

