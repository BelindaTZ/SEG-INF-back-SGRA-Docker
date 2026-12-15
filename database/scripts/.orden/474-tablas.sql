-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict JVseG9SaowKebh7Fipgw7IQhNwk61QHPnfleUkodZBy81pyObClDf6jfY5IahHE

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
-- Name: tbauditoriaacceso; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbauditoriaacceso (
    idauditoriaacceso integer NOT NULL,
    idusuario integer,
    direccionip character varying(50) NOT NULL,
    navegador text NOT NULL,
    fechaacceso timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    accion character varying(50) NOT NULL,
    sesion text NOT NULL,
    so character varying(15) NOT NULL,
    fechacierre timestamp without time zone
);


ALTER TABLE seguridad.tbauditoriaacceso OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict JVseG9SaowKebh7Fipgw7IQhNwk61QHPnfleUkodZBy81pyObClDf6jfY5IahHE

