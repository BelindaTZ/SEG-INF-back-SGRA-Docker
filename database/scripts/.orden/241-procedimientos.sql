-- procedimientos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 9l0pWExLoFQ1Xg38CCmP5T4BcGI0EJd8Vm5xGlr6WDrxoQU5nr2mBSW0ApaoFfU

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
-- Name: sp_up_recuperar_contrasena(integer, text); Type: PROCEDURE; Schema: seguridad; Owner: sgra_backup
--

CREATE PROCEDURE seguridad.sp_up_recuperar_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean)
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_idaccesso     integer;
    v_estado_actual character(1);
BEGIN

    IF p_nueva_contrasena IS NULL OR trim(p_nueva_contrasena) = '' THEN
        p_mensaje := 'Error: La nueva contraseña no puede estar vacía.';
        p_exito   := false;
        RETURN;
    END IF;

    SELECT idaccesso, estado
    INTO v_idaccesso, v_estado_actual
    FROM seguridad.tbaccesos
    WHERE idusuario = p_idusuario
    LIMIT 1;

    IF NOT FOUND THEN
        p_mensaje := 'Error: El usuario no tiene credenciales registradas.';
        p_exito   := false;
        RETURN;
    END IF;

    IF v_estado_actual = 'I' THEN
        p_mensaje := 'Error: La cuenta está inactiva. Contacte al administrador.';
        p_exito   := false;
        RETURN;
    END IF;

	IF v_estado_actual = 'C' THEN
    p_mensaje := 'Error: Tu cuenta aún no ha sido activada. Revisa tu correo con las credenciales temporales e inicia sesión por primera vez.';
    p_exito   := false;
    RETURN;
	END IF;

    UPDATE seguridad.tbaccesos
    SET contrasena = public.crypt(p_nueva_contrasena, public.gen_salt('bf', 12)),
        estado     = 'A'
    WHERE idaccesso = v_idaccesso;

    p_mensaje := 'Contraseña actualizada exitosamente.';
    p_exito   := true;

EXCEPTION WHEN OTHERS THEN
    p_mensaje := 'Error inesperado: ' || SQLERRM;
    p_exito   := false;
END;
$$;


ALTER PROCEDURE seguridad.sp_up_recuperar_contrasena(IN p_idusuario integer, IN p_nueva_contrasena text, OUT p_mensaje text, OUT p_exito boolean) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 9l0pWExLoFQ1Xg38CCmP5T4BcGI0EJd8Vm5xGlr6WDrxoQU5nr2mBSW0ApaoFfU

