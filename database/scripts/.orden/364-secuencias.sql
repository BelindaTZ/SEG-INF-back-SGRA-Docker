-- secuencias; esquema: general
--
-- PostgreSQL database dump
--

\restrict YlQVpZs3qicOLi1fn42vNSVeb6Xray9iq6yLzb7q9aeTdsdv4X7WVOMskbQx3En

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
-- Name: tbschedulesbackup_id_seq; Type: SEQUENCE; Schema: general; Owner: sgra_backup
--

CREATE SEQUENCE general.tbschedulesbackup_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE general.tbschedulesbackup_id_seq OWNER TO sgra_backup;

--
-- Name: tbschedulesbackup_id_seq; Type: SEQUENCE OWNED BY; Schema: general; Owner: sgra_backup
--

ALTER SEQUENCE general.tbschedulesbackup_id_seq OWNED BY general.tbprogramacionrespaldo.idprogramacionrespaldo;


--
-- PostgreSQL database dump complete
--

\unrestrict YlQVpZs3qicOLi1fn42vNSVeb6Xray9iq6yLzb7q9aeTdsdv4X7WVOMskbQx3En

