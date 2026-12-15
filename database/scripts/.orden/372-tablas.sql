-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict yDJudTTxlwXbLh5aAxcQZB6qKBjOXEpAerqym2Sf4A1T1rjaZQIPq04QhJgt8qQ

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
-- Name: tbareastrabajos; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbareastrabajos (
    idareatrabajo integer NOT NULL,
    numeroarea character(5) NOT NULL,
    disponibilidad character(1) DEFAULT 'D'::bpchar NOT NULL,
    capacidad integer NOT NULL,
    planta smallint NOT NULL,
    areatrabajo character varying(25) NOT NULL,
    idareaacademica integer NOT NULL,
    idtipoareatrabajo integer NOT NULL,
    CONSTRAINT tbareastrabajos_disponibilidad_check CHECK ((disponibilidad = ANY (ARRAY['O'::bpchar, 'D'::bpchar])))
);


ALTER TABLE reforzamiento.tbareastrabajos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict yDJudTTxlwXbLh5aAxcQZB6qKBjOXEpAerqym2Sf4A1T1rjaZQIPq04QhJgt8qQ

