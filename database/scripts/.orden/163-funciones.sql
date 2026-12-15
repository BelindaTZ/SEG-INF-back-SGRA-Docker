-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict qdVx6FlzdbB6bvfGDdedJz8bavt8jleRoFWxi2gfVXue6Fof0gvTS0S5EnjEkCR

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
-- Name: fn_tx_teacher_save_availability(integer, integer, jsonb); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_tx_teacher_save_availability(p_userid integer, p_periodid integer, p_slots jsonb) RETURNS TABLE(entity_id integer, status text, message text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_docente_id INTEGER;
    slot         JSONB;
BEGIN
    -- Resolver iddocente desde idusuario
    SELECT iddocente INTO v_docente_id
    FROM academico.tbdocentes
    WHERE idusuario = p_userid AND estado = TRUE
    LIMIT 1;

    IF v_docente_id IS NULL THEN
        RETURN QUERY SELECT 0, 'ERROR'::TEXT, 'Docente no encontrado para el usuario'::TEXT;
        RETURN;
    END IF;

    -- Validar que el periodo existe
    IF NOT EXISTS (SELECT 1 FROM academico.tbperiodos WHERE idperiodo = p_periodid) THEN
        RETURN QUERY SELECT 0, 'ERROR'::TEXT, 'Periodo no encontrado'::TEXT;
        RETURN;
    END IF;

    -- Borrar slots existentes del docente para ese periodo
    DELETE FROM reforzamiento.tbdisponibilidaddocente
    WHERE iddocente = v_docente_id AND idperiodo = p_periodid;

    -- Insertar nuevos slots
    FOR slot IN SELECT * FROM jsonb_array_elements(p_slots)
    LOOP
        INSERT INTO reforzamiento.tbdisponibilidaddocente
            (iddocente, idperiodo, diasemana, idfranjahoraria, estado)
        VALUES (
            v_docente_id,
            p_periodid,
            (slot->>'dayOfWeek')::SMALLINT,
            (slot->>'timeSlotId')::INTEGER,
            TRUE
        )
        ON CONFLICT (iddocente, idperiodo, diasemana, idfranjahoraria) DO NOTHING;
    END LOOP;

    RETURN QUERY SELECT v_docente_id, 'OK'::TEXT, 'Disponibilidad guardada correctamente'::TEXT;
END;
$$;


ALTER FUNCTION reforzamiento.fn_tx_teacher_save_availability(p_userid integer, p_periodid integer, p_slots jsonb) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict qdVx6FlzdbB6bvfGDdedJz8bavt8jleRoFWxi2gfVXue6Fof0gvTS0S5EnjEkCR

