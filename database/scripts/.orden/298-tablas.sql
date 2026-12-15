-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict 7uMW1g2EzBF2ROOggWIqVekCY04hpl8qCH92hIwHu9dJYaJFRdKNF48ZSAzad11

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
-- Name: tbmatriculas; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbmatriculas (
    idmatricula integer NOT NULL,
    fechainscripcion date NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idperiodo integer,
    idestudiante integer
);


ALTER TABLE academico.tbmatriculas OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict 7uMW1g2EzBF2ROOggWIqVekCY04hpl8qCH92hIwHu9dJYaJFRdKNF48ZSAzad11

