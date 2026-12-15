-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict WwjEADc12DzGfSUoSlidr2MahQU9LMGsIBdL5SVE3gMRMofzQOcBcGYlS6SUeiG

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
-- Name: tbgestionroles; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbgestionroles (
    idgrol integer NOT NULL,
    fechahoracreacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    descripcion text NOT NULL,
    grol character varying(100) NOT NULL,
    rolservidor character varying(100) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE seguridad.tbgestionroles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict WwjEADc12DzGfSUoSlidr2MahQU9LMGsIBdL5SVE3gMRMofzQOcBcGYlS6SUeiG

