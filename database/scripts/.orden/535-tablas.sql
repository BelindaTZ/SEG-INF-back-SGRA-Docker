-- tablas; esquema: academico
--
-- PostgreSQL database dump
--

\restrict w0mQmtfE4Q3Xve8kI6dzUGBeuXe7cENd80UYK6XsmScXhlNoCLSx6jOaPCknguJ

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
-- Name: tbhorarioclases idhorarioclases; Type: DEFAULT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbhorarioclases ALTER COLUMN idhorarioclases SET DEFAULT nextval('academico.tbhorarioclases_idhorarioclases_seq'::regclass);


--
-- PostgreSQL database dump complete
--

\unrestrict w0mQmtfE4Q3Xve8kI6dzUGBeuXe7cENd80UYK6XsmScXhlNoCLSx6jOaPCknguJ

