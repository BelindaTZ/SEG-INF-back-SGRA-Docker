-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Qg9PN14wZhPg2fwlLsIdcoO1gvaE7cDtrtplbYDTVaIEAcgQpHPVUDbUd2QxLma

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
-- Name: tbaccesos; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbaccesos (
    idaccesso integer NOT NULL,
    contrasena text NOT NULL,
    estado character(1) DEFAULT 'A'::bpchar NOT NULL,
    nombreusuario character varying(50) NOT NULL,
    idusuario integer,
    CONSTRAINT tbaccesos_estado_check CHECK ((estado = ANY (ARRAY['A'::bpchar, 'I'::bpchar, 'C'::bpchar])))
);


ALTER TABLE seguridad.tbaccesos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Qg9PN14wZhPg2fwlLsIdcoO1gvaE7cDtrtplbYDTVaIEAcgQpHPVUDbUd2QxLma

