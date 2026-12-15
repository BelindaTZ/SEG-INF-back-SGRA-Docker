-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 2pa7eYRgpOFcgeS7hqv6jGwr0hlOnZC71pfiNVtigHKTDBx8nVm5yHlgunDBzlq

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
-- Name: fn_sl_refuerzo_areas_trabajo(integer, integer, integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_refuerzo_areas_trabajo(p_idusuario integer, p_idtipoareatrabajo integer, p_refuerzoprogramado integer) RETURNS TABLE(pidareatrabajo integer, pnumeroarea character, pdisponibilidad text, pcapacidad integer, pplanta smallint, pareatrabajo character varying)
    LANGUAGE plpgsql
    AS $$
declare
    v_idareacademica integer;
	v_horainicio time;
	v_horafin time;
	v_fechaprogramada date;
begin

    select idareaacademica
    into v_idareacademica
    from reforzamiento.tbgestorareastrabajos
    where idusuario = p_idusuario;

	select FH.horainicio, FH.horariofin, RP.fechaprogramadarefuerzo into v_horainicio, v_horafin, v_fechaprogramada
	from reforzamiento.tbrefuerzosprogramados RP 
	inner join academico.tbfranjashorarias FH on RP.idfranjahoraria = FH.idfranjahoraria
	where RP.idrefuerzoprogramado = p_refuerzoprogramado;

    return query
        select ATR.idareatrabajo, ATR.numeroarea, case when upper(trim(ATR.disponibilidad)) = 'D' then 'Disponibles' else 'Ocupado' end disponible, 
		ATR.capacidad, ATR.planta, ATR.areatrabajo
        from reforzamiento.tbareastrabajos ATR
        where ATR.idareaacademica = v_idareacademica
          and ATR.idtipoareatrabajo = p_idtipoareatrabajo
		  and upper(trim(ATR.disponibilidad)) = 'D'
		  and not exists (
				Select 1
				from reforzamiento.tbrefuerzospresenciales RPRE
				inner join reforzamiento.tbrefuerzosprogramados RPRO on RPRE.idrefuerzoprogramado = RPRO.idrefuerzoprogramado
				inner join academico.tbfranjashorarias FH on RPRO.idfranjahoraria = FH.idfranjahoraria
				where RPRE.idareatrabajo = ATR.idareatrabajo
				and RPRO.fechaprogramadarefuerzo = v_fechaprogramada
				and FH.horainicio < v_horafin and FH.horariofin > v_horainicio
		  )
        order by numeroarea ASC;
end;
$$;


ALTER FUNCTION reforzamiento.fn_sl_refuerzo_areas_trabajo(p_idusuario integer, p_idtipoareatrabajo integer, p_refuerzoprogramado integer) OWNER TO sgra_backup;

--
-- Name: fn_sl_refuerzo_presencial_areatrabajo(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_refuerzo_presencial_areatrabajo(p_userid integer) RETURNS TABLE(pidrefuerzopresencial integer, pidrefuerzoprogramado integer, pidtipoareatrabajo integer, phorainicio time without time zone, phorariofin time without time zone, pfechaprogramadarefuerzo date, ptiposesion character varying, pdocente text, pparticipantesesperados bigint, participantesconfirmados bigint)
    LANGUAGE plpgsql
    AS $$
declare v_idareacademica integer;
begin
	
	select idareaacademica into v_idareacademica
	from reforzamiento.tbgestorareastrabajos
	where idusuario = p_userid;

    return query
        select idrefuerzopresencial,
               idrefuerzoprogramado,
			   idtipoareatrabajo,
               horainicio,
               horariofin,
               fechaprogramadarefuerzo,
               tiposesion,
               docente,
               count(idparticipante)                                 participantesesperados,
               sum(case when participacion = true then 1 else 0 end) participantesconfirmados
        from reforzamiento.vw_refuerzo_presencial_areatrabajo
        where idareaacademica = v_idareacademica
		and idestadorefuerzoprogramado = 1
        group by idrefuerzopresencial, idrefuerzoprogramado, horainicio, horariofin,
                 fechaprogramadarefuerzo, tiposesion, docente,idtipoareatrabajo;
end;
$$;


ALTER FUNCTION reforzamiento.fn_sl_refuerzo_presencial_areatrabajo(p_userid integer) OWNER TO sgra_backup;

--
-- Name: fn_sl_reporte_detalles_asistencia(integer); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_reporte_detalles_asistencia(p_periodo_id integer) RETURNS TABLE(session_id integer, student_name text, subject_name text, teacher_name text, session_date text, session_type text, attended boolean, duration text, notes text)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT 
        v.idrefuerzorealizado AS session_id,
        v.nombre_estudiante::TEXT AS student_name,
        v.asignatura::TEXT AS subject_name,
        v.nombre_docente::TEXT AS teacher_name,
        v.fecha_programada::TEXT AS session_date,
        v.tiposesion::TEXT AS session_type,
        v.asistencia AS attended,
        v.duracion::TEXT AS duration,
        v.observacion::TEXT AS notes
    FROM reforzamiento.vw_sl_base_asistencias_completa v
    WHERE v.idperiodo = p_periodo_id AND v.idestudiante IS NOT NULL
    ORDER BY v.fecha_programada DESC, v.nombre_estudiante ASC;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_reporte_detalles_asistencia(p_periodo_id integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 2pa7eYRgpOFcgeS7hqv6jGwr0hlOnZC71pfiNVtigHKTDBx8nVm5yHlgunDBzlq

