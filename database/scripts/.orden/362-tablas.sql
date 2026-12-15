-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict 9UOxeBoSOw9sXxBFaOEi1IjJNOCKnwbYwdgemOJaO73e4jXKWOYK6OvdqHP2V2j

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: tbprogramacionrespaldo; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbprogramacionrespaldo (
    idprogramacionrespaldo integer NOT NULL,
    habilitado boolean DEFAULT true NOT NULL,
    frecuencia character varying(10) DEFAULT 'DIARIO'::character varying NOT NULL,
    dia_semana character varying(200),
    dia_mes character varying(200),
    hora integer DEFAULT 2 NOT NULL,
    minuto integer DEFAULT 0 NOT NULL,
    fecha_ultima_ejecucion timestamp without time zone,
    resultado_ultima_ejecucion character varying(500),
    fecha_creacion timestamp without time zone DEFAULT now(),
    idusuario integer,
    meses character varying(200) DEFAULT '*'::character varying,
    CONSTRAINT tbschedulesbackup_hora_check CHECK (((hora >= 0) AND (hora <= 23))),
    CONSTRAINT tbschedulesbackup_minuto_check CHECK (((minuto >= 0) AND (minuto <= 59)))
);


ALTER TABLE general.tbprogramacionrespaldo OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 9UOxeBoSOw9sXxBFaOEi1IjJNOCKnwbYwdgemOJaO73e4jXKWOYK6OvdqHP2V2j

