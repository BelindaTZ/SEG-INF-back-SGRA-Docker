-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict Xge5FKhahFoOVqW3fadgVXOystgf9O8m3RbPtVoL5I1dsfx1bb2CJqoyE22XbUa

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
-- Name: tbconfiguracionescorreos; Type: TABLE; Schema: seguridad; Owner: sgra_backup
--

CREATE TABLE seguridad.tbconfiguracionescorreos (
    idconfiguracioncorreo integer NOT NULL,
    contrasenaaplicacion text NOT NULL,
    fechahoracreacion timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    correoemisor text NOT NULL,
    estado boolean DEFAULT true NOT NULL,
    idusuario integer,
    servidorsmtp character varying(150),
    puertosmtp integer,
    ssl boolean,
    nombreremitente character varying(100)
);


ALTER TABLE seguridad.tbconfiguracionescorreos OWNER TO sgra_backup;

--
-- PostgreSQL database dump complete
--

\unrestrict Xge5FKhahFoOVqW3fadgVXOystgf9O8m3RbPtVoL5I1dsfx1bb2CJqoyE22XbUa

