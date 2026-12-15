-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict Qa6SsMzXuiIkz62NqxEt3b3jTxBwRi9Ngs0Ps1aleNq52ruxJTD7QFpsI4nShPv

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
-- Name: tbdetallematricula; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbdetallematricula (
    iddetallematricula integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idparalelo integer,
    idmatricula integer,
    idasignatura integer
);


ALTER TABLE academico.tbdetallematricula OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Qa6SsMzXuiIkz62NqxEt3b3jTxBwRi9Ngs0Ps1aleNq52ruxJTD7QFpsI4nShPv

