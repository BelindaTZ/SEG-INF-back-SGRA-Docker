-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict d1kJZfHiPyEs9crgNpAwMwxleLXlXWV63SaDVWjtFoIzGHwzeso7uRkPujQ8LJj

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
-- Name: tbnotificaciones; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbnotificaciones (
    idnotificacion integer NOT NULL,
    fechaenvio timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    mensaje text NOT NULL,
    titulo character varying(100) NOT NULL,
    idusuario integer NOT NULL,
    idrefuerzoprogramado integer
);


ALTER TABLE general.tbnotificaciones OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict d1kJZfHiPyEs9crgNpAwMwxleLXlXWV63SaDVWjtFoIzGHwzeso7uRkPujQ8LJj

