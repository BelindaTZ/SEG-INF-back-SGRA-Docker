-- funciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict gSTbi9qwjpo3eUpW6EvoEaw8VaqVPkACMLENf9IFMareanWNIi2kpAqwN5C1Qe2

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
-- Name: fn_sl_cat_tipos_sesion(); Type: FUNCTION; Schema: reforzamiento; Owner: sgra_backup
--

CREATE FUNCTION reforzamiento.fn_sl_cat_tipos_sesion() RETURNS TABLE(idtiposesion integer, tiposesion character varying)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    RETURN QUERY
    SELECT ts.idtiposesion, ts.tiposesion::VARCHAR
    FROM reforzamiento.tbtipossesiones ts
    WHERE ts.estado = true
    ORDER BY ts.idtiposesion;
END;
$$;


ALTER FUNCTION reforzamiento.fn_sl_cat_tipos_sesion() OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict gSTbi9qwjpo3eUpW6EvoEaw8VaqVPkACMLENf9IFMareanWNIi2kpAqwN5C1Qe2

