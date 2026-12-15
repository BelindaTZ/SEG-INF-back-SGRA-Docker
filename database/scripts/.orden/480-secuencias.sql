-- secuencias; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict MM6oGqMEitQIG4HfooMRjRSWeTsDEiZHiopMZGu0N9dIc2tJCzCFa0XuNuyzaPe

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
-- Name: tbauditoriadatos_idauditoria_seq; Type: SEQUENCE; Schema: seguridad; Owner: sgra_backup
--

CREATE SEQUENCE seguridad.tbauditoriadatos_idauditoria_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE seguridad.tbauditoriadatos_idauditoria_seq OWNER TO sgra_backup;

--
-- Name: tbauditoriadatos_idauditoria_seq; Type: SEQUENCE OWNED BY; Schema: seguridad; Owner: sgra_backup
--

ALTER SEQUENCE seguridad.tbauditoriadatos_idauditoria_seq OWNED BY seguridad.tbauditoriadatos.idauditoria;


--
-- PostgreSQL database dump complete
--

\unrestrict MM6oGqMEitQIG4HfooMRjRSWeTsDEiZHiopMZGu0N9dIc2tJCzCFa0XuNuyzaPe

