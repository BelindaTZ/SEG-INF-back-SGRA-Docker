-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict leuyTer6mBXfxVzZcIx8YYOTqp3CRdotdX8qibOEZfQHrnbb3Zn0L7H2gzXL99w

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
-- Name: fn_get_estudiante_request_context(integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_get_estudiante_request_context(p_request_id integer, p_user_id integer) RETURNS json
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
    v_student_id INTEGER;
    v_result     JSON;
BEGIN
    SELECT e.idestudiante INTO v_student_id
    FROM academico.tbestudiantes e
    WHERE e.idusuario = p_user_id AND e.estado = true;

    IF v_student_id IS NULL THEN RETURN '{}'::json; END IF;

    -- Validar que la solicitud pertenece a este estudiante
    IF NOT EXISTS (
        SELECT 1 FROM reforzamiento.tbsolicitudesrefuerzos sr
        WHERE sr.idsolicitudrefuerzo = p_request_id
          AND sr.idestudiante = v_student_id
    ) THEN RETURN '{}'::json; END IF;

    SELECT json_build_object(

        'solicitud', json_build_object(
            'id',           sr.idsolicitudrefuerzo,
            'motivo',       sr.motivo,
            'fechaCreacion',TO_CHAR(sr.fechahoracreacion, 'DD/MM/YYYY HH24:MI'),
            'diasEspera',   EXTRACT(DAY FROM NOW() - sr.fechahoracreacion)::INTEGER,
            'estado',       esr.nombreestado,
            'tipo',         ts.tiposesion
        ),

        'asignatura', json_build_object(
            'codigo',  sr.idasignatura::TEXT,
            'nombre',  a.asignatura
        ),

        'docente',  CONCAT(u.nombres, ' ', u.apellidos),

        'periodo',  p.periodo,

        'sesionProgramada', (
            SELECT json_build_object(
                'idSesion',         rp.idrefuerzoprogramado,
                'fecha',            TO_CHAR(rp.fechaprogramadarefuerzo, 'DD/MM/YYYY'),
                'horaInicio',       TO_CHAR(fh.horainicio, 'HH24:MI'),
                'horaFin',          TO_CHAR(fh.horariofin, 'HH24:MI'),
                'modalidad',        m.modalidad,
                'estadoSesion',     erp.estadorefuerzoprogramado
            )
            FROM reforzamiento.tbdetallesrefuerzosprogramadas drp
            JOIN reforzamiento.tbrefuerzosprogramados rp
                ON rp.idrefuerzoprogramado = drp.idrefuerzoprogramado
            JOIN reforzamiento.tbestadosrefuerzosprogramados erp
                ON erp.idestadorefuerzoprogramado = rp.idestadorefuerzoprogramado
            JOIN academico.tbmodalidades m ON m.idmodalidad = rp.idmodalidad
            JOIN academico.tbfranjashorarias fh ON fh.idfranjahoraria = rp.idfranjahoraria
            WHERE drp.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
              AND drp.estado = true
            ORDER BY rp.fechaprogramadarefuerzo DESC
            LIMIT 1
        ),

        'observacionDocente', (
            SELECT rr.observacion
            FROM reforzamiento.tbdetallesrefuerzosprogramadas drp
            JOIN reforzamiento.tbrefuerzosrealizados rr
                ON rr.idrefuerzoprogramado = drp.idrefuerzoprogramado
            WHERE drp.idsolicitudrefuerzo = sr.idsolicitudrefuerzo
              AND rr.estado = 'F'
            ORDER BY rr.idrefuerzorealizado DESC
            LIMIT 1
        )

    ) INTO v_result
    FROM reforzamiento.tbsolicitudesrefuerzos sr
    JOIN reforzamiento.tbestadossolicitudesrefuerzos esr
        ON esr.idestadosolicitudrefuerzo = sr.idestadosolicitudrefuerzo
    JOIN reforzamiento.tbtipossesiones ts ON ts.idtiposesion = sr.idtiposesion
    JOIN academico.tbasignaturas a ON a.idasignatura = sr.idasignatura
    JOIN academico.tbdocentes d ON d.iddocente = sr.iddocente
    JOIN general.tbusuarios u ON u.idusuario = d.idusuario
    JOIN academico.tbperiodos p ON p.idperiodo = sr.idperiodo
    WHERE sr.idsolicitudrefuerzo = p_request_id
      AND sr.idestudiante = v_student_id;

    RETURN COALESCE(v_result, '{}'::json);
END;
$$;


ALTER FUNCTION reforzamiento.fn_get_estudiante_request_context(p_request_id integer, p_user_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict leuyTer6mBXfxVzZcIx8YYOTqp3CRdotdX8qibOEZfQHrnbb3Zn0L7H2gzXL99w

