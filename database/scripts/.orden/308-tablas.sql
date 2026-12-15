-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict HSw1cxZVUfyNfFbYbYoS3SRuDt08UYSFGOah3e5c6mNhdXhCYJ9uQ3PODDBmD9n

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
-- Name: tbparalelos; Type: TABLE; Schema: academico; Owner: sgra_backup
--

CREATE TABLE academico.tbparalelos (
    idparalelo integer NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    paralelo character(5) NOT NULL
);


ALTER TABLE academico.tbparalelos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict HSw1cxZVUfyNfFbYbYoS3SRuDt08UYSFGOah3e5c6mNhdXhCYJ9uQ3PODDBmD9n

