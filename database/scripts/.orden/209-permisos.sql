-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict PTXqa9tldf5B6KHEElqzGApcmVZt9rZbvQEXoN0zsLDJFGWjOl9SnvMfaigGrz5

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
-- Name: FUNCTION fn_sl_up_gusuariosroles(p_iduserg integer); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_sl_up_gusuariosroles(p_iduserg integer) TO sgra_app;
GRANT ALL ON FUNCTION seguridad.fn_sl_up_gusuariosroles(p_iduserg integer) TO role_admin;
GRANT ALL ON FUNCTION seguridad.fn_sl_up_gusuariosroles(p_iduserg integer) TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict PTXqa9tldf5B6KHEElqzGApcmVZt9rZbvQEXoN0zsLDJFGWjOl9SnvMfaigGrz5

