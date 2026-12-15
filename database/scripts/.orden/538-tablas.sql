-- tablas; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict jJGKeKl8XSjGCdcuJReGUclEfLwhoJHUAqfds0PzPr3a1aqLJQle2jnlXodeMF1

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
-- Name: tbauditoriaacceso idauditoriaacceso; Type: DEFAULT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriaacceso ALTER COLUMN idauditoriaacceso SET DEFAULT nextval('seguridad.tbauditoriaacceso_idauditoriaacceso_seq'::regclass);


--
-- Name: tbauditoriadatos idauditoria; Type: DEFAULT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriadatos ALTER COLUMN idauditoria SET DEFAULT nextval('seguridad.tbauditoriadatos_idauditoria_seq'::regclass);


--
-- PostgreSQL database dump complete
--

\unrestrict jJGKeKl8XSjGCdcuJReGUclEfLwhoJHUAqfds0PzPr3a1aqLJQle2jnlXodeMF1

