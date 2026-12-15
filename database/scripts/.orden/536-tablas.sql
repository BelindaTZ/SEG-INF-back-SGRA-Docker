-- tablas; esquema: general
--
-- PostgreSQL database dump
--

\restrict qHwmLbGCBNTdfEQ7taveBDLpcOugdicbnwqaHlPVLdgAaBUhmLNTK245fJvesfh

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
-- Name: tbconfigrespaldolocal idconfigrespaldolocal; Type: DEFAULT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbconfigrespaldolocal ALTER COLUMN idconfigrespaldolocal SET DEFAULT nextval('general.tbconfigrespaldolocal_idconfigrespaldolocal_seq'::regclass);


--
-- Name: tbprogramacionrespaldo idprogramacionrespaldo; Type: DEFAULT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbprogramacionrespaldo ALTER COLUMN idprogramacionrespaldo SET DEFAULT nextval('general.tbschedulesbackup_id_seq'::regclass);


--
-- PostgreSQL database dump complete
--

\unrestrict qHwmLbGCBNTdfEQ7taveBDLpcOugdicbnwqaHlPVLdgAaBUhmLNTK245fJvesfh

