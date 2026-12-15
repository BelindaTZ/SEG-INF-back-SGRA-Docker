-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict DQO0432dpVUedEdlmw7cFFNwM0JGOn9A5uyca2amO90buP46w5YTXg8gM15KX1e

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
-- Name: tbsolicitudesrefuerzos; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbsolicitudesrefuerzos (
    idsolicitudrefuerzo integer NOT NULL,
    fechahoracreacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    motivo character varying(500) NOT NULL,
    idperiodo integer,
    idestadosolicitudrefuerzo integer,
    idtiposesion integer,
    idestudiante integer,
    idasignatura integer,
    iddocente integer,
    diasemana_preferida smallint,
    idfranjahoraria_preferida integer
);


ALTER TABLE reforzamiento.tbsolicitudesrefuerzos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict DQO0432dpVUedEdlmw7cFFNwM0JGOn9A5uyca2amO90buP46w5YTXg8gM15KX1e

