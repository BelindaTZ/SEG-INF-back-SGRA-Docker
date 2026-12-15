-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict faTnNb6GA5mszCRNbDdGACydjJemK5XPilh3qdx7Zz0LeaaVNzfB9n9zbuiRdOm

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
-- Name: FUNCTION fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text) TO sgra_app;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text) TO role_docente;
GRANT ALL ON FUNCTION reforzamiento.fn_tx_teacher_cancel_session(p_user_id integer, p_request_id integer, p_reason text) TO role_coordinador;


--
-- PostgreSQL database dump complete
--

\unrestrict faTnNb6GA5mszCRNbDdGACydjJemK5XPilh3qdx7Zz0LeaaVNzfB9n9zbuiRdOm

