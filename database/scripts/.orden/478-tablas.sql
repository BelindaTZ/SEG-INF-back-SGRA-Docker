-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict kT1nDnzFLQnVVO3EuFPweKswlKXZQUNJ1DRobnyTgcJ5cRXkRnJ4CfqdrvCLTTy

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
-- Name: tbauditoriadatos; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbauditoriadatos (
    idauditoria integer NOT NULL,
    idusuario integer NOT NULL,
    idauditoriaacceso integer NOT NULL,
    tablaafectada character varying(100) NOT NULL,
    fechahora timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    accion character varying(50) NOT NULL,
    datosnuevos jsonb,
    datosantiguos jsonb,
    idregistro integer NOT NULL
);


ALTER TABLE seguridad.tbauditoriadatos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict kT1nDnzFLQnVVO3EuFPweKswlKXZQUNJ1DRobnyTgcJ5cRXkRnJ4CfqdrvCLTTy

