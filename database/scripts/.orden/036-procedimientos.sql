-- procedimientos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict lR5b2hTf3EHZHh2futN8OmOoBFCMKciPph0GYmwsenqqOnCCp4NMN7bHYR8RRnH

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
-- Name: sp_in_periodoacademico(character varying, text, text); Type: PROCEDURE; Schema: academico; Owner: sgra_backup
--

CREATE PROCEDURE academico.sp_in_periodoacademico(IN p_periodo character varying, IN p_fechainicio text, IN p_fechafin text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia integer;
	p_estado boolean := false;
begin

    select count(*) into v_existencia 
	from academico.tbperiodos 
	where upper(periodo) = upper(trim(p_periodo));

    if (v_existencia > 0) then
        p_mensaje := 'Ya existe un periodo académico con el nombre ingresado';
        p_exito := false;
        return;
    end if;

	if (p_fechainicio::date > p_fechafin::date or p_fechainicio::date = p_fechafin::date) then
		p_mensaje := 'La fecha de inicio debe ser menor a la fecha fin del periodo';
		p_exito := false;
		return;
	end if;

	if (p_fechainicio::date <= CURRENT_TIMESTAMP::date and CURRENT_TIMESTAMP::date > p_fechainicio::date) then
		update academico.tbperiodos
		set estado = false;
		p_estado := true;
	end if;

    insert into academico.tbperiodos (periodo,fechainicio, fechafin, estado)
	values (trim(p_periodo), trim(p_fechainicio)::date, trim(p_fechafin)::date, p_estado);

    p_mensaje := 'Periodo académico creado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al crear el periodo académico: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE academico.sp_in_periodoacademico(IN p_periodo character varying, IN p_fechainicio text, IN p_fechafin text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict lR5b2hTf3EHZHh2futN8OmOoBFCMKciPph0GYmwsenqqOnCCp4NMN7bHYR8RRnH

