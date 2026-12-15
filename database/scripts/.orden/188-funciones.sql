-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 51QukPicVHtEWVsqalvXuurnQIdyidS9RbrV2SsYWv8xcB88YQtXsoMo2FyXU3o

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
-- Name: fn_sl_auditoriadatos(date); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_auditoriadatos(p_fechafiltro date DEFAULT NULL::date) RETURNS TABLE(ausuario character varying, afechaacceso timestamp without time zone, afechacierre timestamp without time zone, aaccion character varying, atablaafectada character varying, aidregistro integer, afechahoraaccion timestamp without time zone, adatosnuevos jsonb, adatosantiguos jsonb)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select GU.usuario, AA.fechaacceso, AA.fechacierre, AD.accion, AD.tablaafectada, AD.idregistro, AD.fechahora, AD.datosnuevos, AD.datosantiguos
		from seguridad.tbauditoriadatos AD
		left join seguridad.tbauditoriaacceso AA on AA.idauditoriaacceso = AD.idauditoriaacceso
		inner join seguridad.tbusuariosgestionusuarios UGU on UGU.idusuario = AD.idusuario
		inner join seguridad.tbgestionusuarios GU on GU.idgusuario = UGU.idgusuario
		where AD.fechahora::date = coalesce(p_fechafiltro::date,AD.fechahora::date)
		order by AD.fechahora desc;
end;
$$;


ALTER FUNCTION seguridad.fn_sl_auditoriadatos(p_fechafiltro date) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 51QukPicVHtEWVsqalvXuurnQIdyidS9RbrV2SsYWv8xcB88YQtXsoMo2FyXU3o

