-- funciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict 46tLCzZWgouJHe3UDVQKKWn7jtaMrScHSNId4m1qenQk4moFvXTcYeFUpmckjlS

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
-- Name: fn_get_server_credential(integer, text); Type: FUNCTION; Schema: seguridad; Owner: sgra_backup
--

CREATE FUNCTION seguridad.fn_get_server_credential(p_idusuario integer, p_master_key text) RETURNS TABLE(db_usuario character varying, db_password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'seguridad', 'public'
    AS $$
BEGIN
  RETURN QUERY
  SELECT
    CASE
      WHEN gu.usuario ILIKE 'l\_%' ESCAPE '\' THEN gu.usuario::varchar
      ELSE ('l_' || gu.usuario)::varchar
    END AS db_usuario,
    public.pgp_sym_decrypt(public.dearmor(gu.contrasena), p_master_key)::text AS db_password
  FROM seguridad.tbusuariosgestionusuarios ug
  JOIN seguridad.tbgestionusuarios gu
    ON gu.idgusuario = ug.idgusuario
  WHERE ug.idusuario = p_idusuario
    AND ug.estado = TRUE
    AND gu.estado = TRUE
  ORDER BY ug.idusuariogusuario DESC
  LIMIT 1;

  -- Si no existe, devuelve 0 filas (backend maneja "no sincronizadas").
END;
$$;


ALTER FUNCTION seguridad.fn_get_server_credential(p_idusuario integer, p_master_key text) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 46tLCzZWgouJHe3UDVQKKWn7jtaMrScHSNId4m1qenQk4moFvXTcYeFUpmckjlS

