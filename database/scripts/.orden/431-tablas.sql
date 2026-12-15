-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 41lmaiZ4IYXmYi0qQKfXYEME0dptPYY4B2ynvb6AKZQGTTttarYUFMSbND9YJlC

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
-- Name: tbrefuerzosrealizados; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbrefuerzosrealizados (
    idrefuerzorealizado integer NOT NULL,
    duracion time without time zone NOT NULL,
    observacion text NOT NULL,
    estado character(1) DEFAULT 'E'::bpchar NOT NULL,
    idrefuerzoprogramado integer NOT NULL,
    CONSTRAINT tbrefuerzosrealizados_estado_check CHECK ((estado = ANY (ARRAY['F'::bpchar, 'E'::bpchar, 'I'::bpchar])))
);


ALTER TABLE reforzamiento.tbrefuerzosrealizados OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 41lmaiZ4IYXmYi0qQKfXYEME0dptPYY4B2ynvb6AKZQGTTttarYUFMSbND9YJlC

