-- secuencias; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict Q87ccrQl4Bb6sZuRSwXlOeKHP0A5zRUxItuAXEW0h3vLw84qF63vdHPDGngnMAg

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
-- Name: tbdisponibilidaddocente_iddisponibilidad_seq; Type: SEQUENCE; Schema: reforzamiento; Owner: sgra_backup
--

CREATE SEQUENCE reforzamiento.tbdisponibilidaddocente_iddisponibilidad_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE reforzamiento.tbdisponibilidaddocente_iddisponibilidad_seq OWNER TO sgra_backup;

--
-- Name: tbdisponibilidaddocente_iddisponibilidad_seq; Type: SEQUENCE OWNED BY; Schema: reforzamiento; Owner: sgra_backup
--

ALTER SEQUENCE reforzamiento.tbdisponibilidaddocente_iddisponibilidad_seq OWNED BY reforzamiento.tbdisponibilidaddocente.iddisponibilidad;


--
-- PostgreSQL database dump complete
--

\unrestrict Q87ccrQl4Bb6sZuRSwXlOeKHP0A5zRUxItuAXEW0h3vLw84qF63vdHPDGngnMAg

