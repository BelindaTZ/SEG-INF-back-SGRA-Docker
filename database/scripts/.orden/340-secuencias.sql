-- secuencias; esquema: general
--
-- PostgreSQL database dump
--

\restrict Is70rfnAK6MBwSZHHqvbCKcVekriLcyiy225zasud7dRNavIExj2Zxd1TSLndN7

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
-- Name: tbconfigrespaldolocal_idconfigrespaldolocal_seq; Type: SEQUENCE; Schema: general; Owner: sgra_backup
--

CREATE SEQUENCE general.tbconfigrespaldolocal_idconfigrespaldolocal_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE general.tbconfigrespaldolocal_idconfigrespaldolocal_seq OWNER TO sgra_backup;

--
-- Name: tbconfigrespaldolocal_idconfigrespaldolocal_seq; Type: SEQUENCE OWNED BY; Schema: general; Owner: sgra_backup
--

ALTER SEQUENCE general.tbconfigrespaldolocal_idconfigrespaldolocal_seq OWNED BY general.tbconfigrespaldolocal.idconfigrespaldolocal;


--
-- PostgreSQL database dump complete
--

\unrestrict Is70rfnAK6MBwSZHHqvbCKcVekriLcyiy225zasud7dRNavIExj2Zxd1TSLndN7

