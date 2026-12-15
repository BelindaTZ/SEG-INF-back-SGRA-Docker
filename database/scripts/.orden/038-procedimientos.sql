-- procedimientos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict ZH8negOWSKawduAHSNDLBHaaug3k3TRLuKZTkZvn7tqny1h8EJZ6xLucIWh3LXK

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
-- Name: sp_up_periodoacademico(integer, character varying, text, text, boolean); Type: PROCEDURE; Schema: academico; Owner: sgra_backup
--

CREATE PROCEDURE academico.sp_up_periodoacademico(IN p_idperiodo integer, IN p_periodo character varying, IN p_fecha_inicio text, IN p_fecha_fin text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia_periodo   integer;
    v_existencia_idperiodo integer;
begin

    select count(*)
    into v_existencia_idperiodo
    from academico.tbperiodos
    where idperiodo = p_idperiodo;

    if (v_existencia_idperiodo = 0) then
        p_mensaje := 'El periodo académico seleccionado no existe.';
        p_exito := false;
        return;
    end if;

    select count(*)
    into v_existencia_periodo
    from academico.tbperiodos
    where trim(upper(periodo)) = trim(upper(p_periodo)) and idperiodo != p_idperiodo;

    if (v_existencia_periodo > 0) then
        p_mensaje := 'El periodo académico ingresado ya existe.';
        p_exito := false;
        return;
    end if;

    if (p_fecha_fin::date <= p_fecha_inicio::date) then
        p_mensaje := 'La fecha de inicio debe ser menor a la fecha fin del periodo';
        p_exito := false;
        return;
    end if;

	if(p_estado) then
		update academico.tbperiodos
		set estado      = false;
	end if;

    update academico.tbperiodos
    set periodo     = trim(p_periodo),
        fechainicio = p_fecha_inicio::date,
        fechafin    = p_fecha_fin::date,
        estado      = p_estado
    where idperiodo = p_idperiodo;

    p_mensaje := 'Periodo académico actualizado exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al actualizar el periodo académico: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE academico.sp_up_periodoacademico(IN p_idperiodo integer, IN p_periodo character varying, IN p_fecha_inicio text, IN p_fecha_fin text, IN p_estado boolean, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ZH8negOWSKawduAHSNDLBHaaug3k3TRLuKZTkZvn7tqny1h8EJZ6xLucIWh3LXK

