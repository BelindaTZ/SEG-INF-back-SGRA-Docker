-- secuencias; esquema: academico
--
-- PostgreSQL database dump
--

\restrict yXUHPFWW7ya7z0gX0eYbf3g4X6z3DuFH8ttxVq7Lhggojjqzv543RMbNHIeDnY3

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

--
-- Name: tbhorarioclases_idhorarioclases_seq; Type: SEQUENCE; Schema: academico; Owner: sgra_backup
--

CREATE SEQUENCE academico.tbhorarioclases_idhorarioclases_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE academico.tbhorarioclases_idhorarioclases_seq OWNER TO sgra_backup;

--
-- Name: tbhorarioclases_idhorarioclases_seq; Type: SEQUENCE OWNED BY; Schema: academico; Owner: sgra_backup
--

ALTER SEQUENCE academico.tbhorarioclases_idhorarioclases_seq OWNED BY academico.tbhorarioclases.idhorarioclases;


--
-- PostgreSQL database dump complete
--

\unrestrict yXUHPFWW7ya7z0gX0eYbf3g4X6z3DuFH8ttxVq7Lhggojjqzv543RMbNHIeDnY3

