-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict c1yzqKG7tW7xAC94iiNPLxtuzzej7AW8hVxJ2d5ytSn8h1lidR3VD1E088ws5yc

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
-- Name: fn_sl_auditoriaacceso(); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_sl_auditoriaacceso() RETURNS TABLE(aidauditoriaacceso integer, ausuario character varying, adireccionip character varying, anavegador text, afechaacceso timestamp without time zone, afechacierre timestamp without time zone, aaccion character varying, aso character varying, asesion text)
    LANGUAGE plpgsql
    AS $$
begin
    return query
        select AA.idauditoriaacceso,
               GU.usuario usuario,
               AA.direccionip,
               AA.navegador,
               AA.fechaacceso,
               AA.fechacierre,
               AA.accion,
               AA.so,
               AA.sesion
        from seguridad.tbauditoriaacceso AA
                 inner join seguridad.tbusuariosgestionusuarios UGU on UGU.idusuario = AA.idusuario
                 inner join seguridad.tbgestionusuarios GU on GU.idgusuario = UGU.idgusuario
        order by fechaacceso DESC;
end;
$$;


ALTER FUNCTION seguridad.fn_sl_auditoriaacceso() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict c1yzqKG7tW7xAC94iiNPLxtuzzej7AW8hVxJ2d5ytSn8h1lidR3VD1E088ws5yc

