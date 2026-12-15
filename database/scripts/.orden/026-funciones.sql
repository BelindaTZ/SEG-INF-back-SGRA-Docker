-- funciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict oZbmKMGVqgwjDBMob6RU0DIYKGqkL4gGDJDmSw4IaqxW2dPETTiOg3me8LGAK1d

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
-- Name: fn_vlinteger_existe_asignatura_periodo(character varying, integer); Type: FUNCTION; Schema: academico; Owner: sgra_backup
--

CREATE FUNCTION academico.fn_vlinteger_existe_asignatura_periodo(p_nombre_asignatura character varying, p_id_carrera integer) RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_idasignatura integer;
BEGIN
    SELECT a.idasignatura INTO v_idasignatura
    FROM academico.tbasignaturas a
    JOIN academico.tbasignaturacarreras ac ON a.idasignatura = ac.idasignatura
    WHERE ac.idcarrera = p_id_carrera
      AND lower(a.asignatura) = lower(p_nombre_asignatura)
      AND a.estado = true
    LIMIT 1;
    
    RETURN v_idasignatura;
END;
$$;


ALTER FUNCTION academico.fn_vlinteger_existe_asignatura_periodo(p_nombre_asignatura character varying, p_id_carrera integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict oZbmKMGVqgwjDBMob6RU0DIYKGqkL4gGDJDmSw4IaqxW2dPETTiOg3me8LGAK1d

