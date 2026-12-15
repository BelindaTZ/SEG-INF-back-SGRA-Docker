-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict 02s0oJ0v5eBBiVi2uY6l9Y9G1hRw1U6G7bylz03VepCOmGAZeamhMvptTR0WboM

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
-- Name: FUNCTION fn_sl_reporte_preview_materia(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone); Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON FUNCTION reforzamiento.fn_sl_reporte_preview_materia(p_periodo_id integer, p_date_from timestamp without time zone, p_date_to timestamp without time zone) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict 02s0oJ0v5eBBiVi2uY6l9Y9G1hRw1U6G7bylz03VepCOmGAZeamhMvptTR0WboM

