-- tablas; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict fKJciskwbc8uhddJ7hyd7egmu1639Voi6n0fUnuSr68qTl8HAn8HMKXJqz2qKhE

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
-- Name: tbrecursosrefuerzosprogramados; Type: TABLE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TABLE reforzamiento.tbrecursosrefuerzosprogramados (
    idrecursorefuerzoprogramado integer NOT NULL,
    urlarchivorefuerzoprogramado text NOT NULL,
    idrefuerzoprogramado integer
);


ALTER TABLE reforzamiento.tbrecursosrefuerzosprogramados OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict fKJciskwbc8uhddJ7hyd7egmu1639Voi6n0fUnuSr68qTl8HAn8HMKXJqz2qKhE

