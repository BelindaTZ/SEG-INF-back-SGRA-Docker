-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict ZZYl3DWXYO4owOg5jIrkxhH2GCRF6a85IfkdoijehQ7XnYgjblglZchs8ZGk1F0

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
-- Name: tbroles; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbroles (
    idrol integer NOT NULL,
    rol character varying(27) NOT NULL,
    estado boolean DEFAULT true NOT NULL
);


ALTER TABLE seguridad.tbroles OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict ZZYl3DWXYO4owOg5jIrkxhH2GCRF6a85IfkdoijehQ7XnYgjblglZchs8ZGk1F0

