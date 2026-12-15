-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 8QB9JHl9NTVwpXDIg3kP2bzAPobYIINIAoL7ULBqsLBnVcnagGEzo5MLBx7nqHU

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
-- Name: fn_sl_recursos_por_solicitud_estudiante(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_recursos_por_solicitud_estudiante(p_user_id integer, p_request_id integer) RETURNS TABLE(resource_type text, resource_url text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_request_owner_user_id integer;
BEGIN
    -- Validar que la solicitud pertenezca al estudiante autenticado
    SELECT e.idusuario
    INTO v_request_owner_user_id
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN academico.tbestudiantes e ON e.idestudiante = sr.idestudiante
    WHERE sr.idsolicitudrefuerzo = p_request_id
      AND e.estado = true
    LIMIT 1;

    IF v_request_owner_user_id IS NULL THEN
        RAISE EXCEPTION 'La solicitud % no existe', p_request_id;
    END IF;

    IF v_request_owner_user_id <> p_user_id THEN
        RAISE EXCEPTION 'La solicitud % no pertenece al usuario autenticado', p_request_id;
    END IF;

    RETURN QUERY
    SELECT
        'STUDENT_FILE'::text AS resource_type,
        rs.urlarchivosolicitudrefuerzo::text AS resource_url
    FROM reforzamiento.tbrecursossolicitudesrefuerzos rs
    WHERE rs.idsolicitudrefuerzo = p_request_id
    UNION ALL
    SELECT
        CASE
            WHEN rp.urlarchivorefuerzoprogramado LIKE 'virtual_link:%' THEN 'VIRTUAL_LINK'::text
            ELSE 'TEACHER_RESOURCE'::text
        END AS resource_type,
        CASE
            WHEN rp.urlarchivorefuerzoprogramado LIKE 'virtual_link:%'
                THEN replace(rp.urlarchivorefuerzoprogramado, 'virtual_link:', '')::text
            ELSE rp.urlarchivorefuerzoprogramado::text
        END AS resource_url
    FROM reforzamiento.tbdetallesrefuerzosprogramadas d
    JOIN reforzamiento.tbrecursosrefuerzosprogramados rp
      ON rp.idrefuerzoprogramado = d.idrefuerzoprogramado
    WHERE d.idsolicitudrefuerzo = p_request_id
      AND d.estado = true;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_recursos_por_solicitud_estudiante(p_user_id integer, p_request_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 8QB9JHl9NTVwpXDIg3kP2bzAPobYIINIAoL7ULBqsLBnVcnagGEzo5MLBx7nqHU

