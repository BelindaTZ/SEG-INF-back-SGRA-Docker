-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict B63awP7SM57wL2qnddoWbvFgo7YGGWNK7mLQbhVetIh5X0ETzEwWum3jB3MiETW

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
-- Name: fn_credenciales_batch(integer); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_credenciales_batch(p_idrol integer DEFAULT NULL::integer) RETURNS TABLE(idusuario_r integer, nombreusuario_r character varying, correo_r character varying, exito_r boolean, mensaje_r text)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_rec           RECORD;
    v_nombreusuario character varying;
    v_mensaje       text;
    v_exito         boolean;
BEGIN
    FOR v_rec IN
        SELECT DISTINCT u.idusuario, ur.idrol
        FROM general.tbusuarios u
        JOIN seguridad.tbusuariosroles ur ON u.idusuario = ur.idusuario
        WHERE ur.estado = true
          AND (p_idrol IS NULL OR ur.idrol = p_idrol)
          AND NOT EXISTS (
              SELECT 1 FROM seguridad.tbaccesos a
              WHERE a.idusuario = u.idusuario
          )
        ORDER BY u.idusuario
    LOOP
        CALL seguridad.sp_in_credenciales_nuevo_usuario(
            v_rec.idusuario,
            v_rec.idrol,
            v_nombreusuario,
            v_mensaje,
            v_exito
        );

        idusuario_r     := v_rec.idusuario;
        nombreusuario_r := v_nombreusuario;
        correo_r        := (SELECT correo FROM general.tbusuarios WHERE idusuario = v_rec.idusuario);
        exito_r         := v_exito;
        mensaje_r       := v_mensaje;
        RETURN NEXT;
    END LOOP;
END;
$$;


ALTER FUNCTION seguridad.fn_credenciales_batch(p_idrol integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict B63awP7SM57wL2qnddoWbvFgo7YGGWNK7mLQbhVetIh5X0ETzEwWum3jB3MiETW

