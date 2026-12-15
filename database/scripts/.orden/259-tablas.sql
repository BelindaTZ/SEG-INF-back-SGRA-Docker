-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict xB7qjIR4e7z2X8InFfFvYUUZF9miCh9lF9yPtFecbdq8ILFgITDQ5kiuU12vUhv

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
-- Name: tbcarreras; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbcarreras (
    idcarrera integer NOT NULL,
    nombrecarrera character varying(200) NOT NULL,
    semestres smallint NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idareaacademica integer,
    idmodalidad integer
);


ALTER TABLE academico.tbcarreras OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict xB7qjIR4e7z2X8InFfFvYUUZF9miCh9lF9yPtFecbdq8ILFgITDQ5kiuU12vUhv

