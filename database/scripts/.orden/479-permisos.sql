-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict L2jWkYmZn0jTh3qr2hbZ1OUyf7o8KhVHYDSReiSPyYVudAubh2k58g8ERamm8md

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
-- Name: TABLE tbauditoriadatos; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE seguridad.tbauditoriadatos TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict L2jWkYmZn0jTh3qr2hbZ1OUyf7o8KhVHYDSReiSPyYVudAubh2k58g8ERamm8md

