-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict bKHV3itgbnEMRQ8TdGfEG3e5Yo48qylKCsW8Aubu22eLvgj545kf3pLEYNGs0lQ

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
-- Name: FUNCTION fn_get_estudiante_request_context(p_request_id integer, p_user_id integer); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_get_estudiante_request_context(p_request_id integer, p_user_id integer) TO role_estudiante;
GRANT ALL ON FUNCTION reforzamiento.fn_get_estudiante_request_context(p_request_id integer, p_user_id integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict bKHV3itgbnEMRQ8TdGfEG3e5Yo48qylKCsW8Aubu22eLvgj545kf3pLEYNGs0lQ

