-- procedimientos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict ZbJ8c1ocEqgBOHzFBaeOf4HjJXGxygIzPocKgTjkiqA3VZJmg3tEglvnaLpmeGX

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
-- Name: sp_up_asignar_areatrabajo(integer, integer); Type: PROCEDURE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE PROCEDURE reforzamiento.sp_up_asignar_areatrabajo(IN p_idrefuerzopresencial integer, IN p_idareatrabajo integer, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
    v_existencia_presencial integer := 0;
	v_existencia_areatrabajo integer := 0;
	v_idrefuerzoprogramado integer := 0;
begin

    select count(*) into v_existencia_presencial 
	from reforzamiento.tbrefuerzospresenciales
	where idrefuerzopresencial = p_idrefuerzopresencial;

    if (v_existencia_presencial = 0) then
        p_mensaje := 'La solicitud seleccionada no existe.';
        p_exito := false;
        return;
    end if;

	select count(*) into v_existencia_areatrabajo 
	from reforzamiento.tbareastrabajos
	where idareatrabajo = p_idareatrabajo;

	if (v_existencia_areatrabajo = 0 ) then 
		p_mensaje := 'El area de trabajo seleccionada no existe.';
        p_exito := false;
        return;
	end if;

	select idrefuerzoprogramado into v_idrefuerzoprogramado 
	from reforzamiento.tbrefuerzospresenciales
	where idrefuerzopresencial = p_idrefuerzopresencial;
	
	update reforzamiento.tbrefuerzospresenciales
	set idareatrabajo = p_idareatrabajo	
	where idrefuerzopresencial = p_idrefuerzopresencial;

	update reforzamiento.tbrefuerzosprogramados
	set idestadorefuerzoprogramado = 5
	where idrefuerzoprogramado = v_idrefuerzoprogramado;

    p_mensaje := 'Area académica asignada exitosamente';
    p_exito := true;

exception
    when others then
        p_mensaje := concat('Error inesperado al asignarle el area académica a la solicitud de refuerzo presencial: ', SQLERRM);
        p_exito := false;
end;
$$;


ALTER PROCEDURE reforzamiento.sp_up_asignar_areatrabajo(IN p_idrefuerzopresencial integer, IN p_idareatrabajo integer, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ZbJ8c1ocEqgBOHzFBaeOf4HjJXGxygIzPocKgTjkiqA3VZJmg3tEglvnaLpmeGX

