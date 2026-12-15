-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict nLi0B5mXlyUro7OwPTSIfB57V9AkZZogLmaGFaQ4Vb79FSdCqPOvaPwPnlWXt2h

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
-- Name: tbusuarios; Type: TABLE; Schema: general; Owner: sgra_backup
--

CREATE TABLE general.tbusuarios (
    idusuario integer NOT NULL,
    correo character varying(200) NOT NULL,
    nombres character varying(100) NOT NULL,
    identificador character varying(13) NOT NULL,
    apellidos character varying(100) NOT NULL,
    telefono character(10),
    idgenero integer,
    idinstitucion integer
);


ALTER TABLE general.tbusuarios OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict nLi0B5mXlyUro7OwPTSIfB57V9AkZZogLmaGFaQ4Vb79FSdCqPOvaPwPnlWXt2h

