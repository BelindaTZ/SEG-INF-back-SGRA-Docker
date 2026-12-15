-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict LOzoAYv2GCBDhvvF1r0ZmWH65HF5NH4kGmDXZShA3v5rYIpbZ8K21QBpxZIq3xZ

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
-- Name: tbcanalesnotificaciones; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbcanalesnotificaciones (
    idcanalnotificacion integer NOT NULL,
    nombrecanal character varying(10) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE general.tbcanalesnotificaciones OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict LOzoAYv2GCBDhvvF1r0ZmWH65HF5NH4kGmDXZShA3v5rYIpbZ8K21QBpxZIq3xZ

