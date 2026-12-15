-- procedimientos; esquema: general
--
-- PostgreSQL database dump
--

\restrict xkyqo7dq291IoxnZ7YedFo6l0At7IcxFD91TOhC9RBS1Ig5ZmbFnubR8lMj0CUQ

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
-- Name: sp_up_guardar_preferencia_unica(integer, integer, integer); Type: PROCEDURE; Schema: general; Owner: sgra_backup
--

CREATE PROCEDURE general.sp_up_guardar_preferencia_unica(IN p_user_id integer, IN p_channel_id integer, IN p_reminder_anticipation integer)
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    INSERT INTO general.tbpreferencias (idusuario, idcanalnotificacion, anticipacionrecordatorio)
    VALUES (p_user_id, p_channel_id, p_reminder_anticipation)
    ON CONFLICT (idusuario) DO UPDATE SET
        idcanalnotificacion = EXCLUDED.idcanalnotificacion,
        anticipacionrecordatorio = EXCLUDED.anticipacionrecordatorio;
END;
$$;


ALTER PROCEDURE general.sp_up_guardar_preferencia_unica(IN p_user_id integer, IN p_channel_id integer, IN p_reminder_anticipation integer) OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict xkyqo7dq291IoxnZ7YedFo6l0At7IcxFD91TOhC9RBS1Ig5ZmbFnubR8lMj0CUQ

