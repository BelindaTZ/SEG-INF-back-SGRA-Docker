-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict CM2b8w4Bu9jSh439jGxrdQdTF5d7TWh5LVdeGv9HDw1KWeQ2DGzHMzRTBgvtdK0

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
-- Name: tbareasacademicas; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbareasacademicas (
    idareaacademica integer NOT NULL,
    abreviatura character(10) NOT NULL,
    ubicacion character varying(150) NOT NULL,
    nombre character varying(200) NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idinstitucion integer
);


ALTER TABLE academico.tbareasacademicas OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict CM2b8w4Bu9jSh439jGxrdQdTF5d7TWh5LVdeGv9HDw1KWeQ2DGzHMzRTBgvtdK0

