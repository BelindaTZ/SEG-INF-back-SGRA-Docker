-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict qyoOhduXKIA6ogqIHaKal3nGsG1pTmlvU6Lc0KOoKQEhfjq1UeDmQeG4DtqmtPH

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
-- Name: FUNCTION fn_get_server_credential(p_idusuario integer, p_master_key text); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

REVOKE ALL ON FUNCTION seguridad.fn_get_server_credential(p_idusuario integer, p_master_key text) FROM PUBLIC;
GRANT ALL ON FUNCTION seguridad.fn_get_server_credential(p_idusuario integer, p_master_key text) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_get_server_credential(p_idusuario integer, p_master_key text) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict qyoOhduXKIA6ogqIHaKal3nGsG1pTmlvU6Lc0KOoKQEhfjq1UeDmQeG4DtqmtPH

