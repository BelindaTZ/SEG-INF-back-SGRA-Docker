-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict NUOk4FKsS0cRDcp8GsSQzY0fBK2hfmRdm2gyyRXIXusnNQqs0oEZbX3BhgkDxME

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
-- Name: TABLE tbconfigrespaldolocal; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT SELECT ON TABLE general.tbconfigrespaldolocal TO role_estudiante;
GRANT SELECT ON TABLE general.tbconfigrespaldolocal TO role_docente;
GRANT SELECT,INSERT,UPDATE ON TABLE general.tbconfigrespaldolocal TO role_coordinador;
GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE general.tbconfigrespaldolocal TO role_administrador;
GRANT SELECT,INSERT,UPDATE ON TABLE general.tbconfigrespaldolocal TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict NUOk4FKsS0cRDcp8GsSQzY0fBK2hfmRdm2gyyRXIXusnNQqs0oEZbX3BhgkDxME

