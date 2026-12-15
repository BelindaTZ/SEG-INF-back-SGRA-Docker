-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict AAhOnVanY6Vtu1y1a2ddcFkkzPU6UoyoLDWOLIkZZ1flP9CK1lNcc6vD6UW7u1R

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
-- Name: tbdisponibilidaddocente; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbdisponibilidaddocente (
    iddisponibilidad integer NOT NULL,
    iddocente integer NOT NULL,
    idperiodo integer NOT NULL,
    diasemana smallint NOT NULL,
    idfranjahoraria integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    CONSTRAINT tbdisponibilidaddocente_diasemana_check CHECK (((diasemana >= 1) AND (diasemana <= 7)))
);


ALTER TABLE reforzamiento.tbdisponibilidaddocente OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict AAhOnVanY6Vtu1y1a2ddcFkkzPU6UoyoLDWOLIkZZ1flP9CK1lNcc6vD6UW7u1R

