-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict Xp3FiDcQRB6HWS3yBamxCqjNJi3vAhdyWlvbtuMghbOj9exHNmGaKC5Gz1a9rql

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
-- Name: PROCEDURE sp_up_guardar_preferencia_unica(IN p_user_id integer, IN p_channel_id integer, IN p_reminder_anticipation integer); Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON PROCEDURE general.sp_up_guardar_preferencia_unica(IN p_user_id integer, IN p_channel_id integer, IN p_reminder_anticipation integer) TO role_estudiante;
GRANT ALL ON PROCEDURE general.sp_up_guardar_preferencia_unica(IN p_user_id integer, IN p_channel_id integer, IN p_reminder_anticipation integer) TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict Xp3FiDcQRB6HWS3yBamxCqjNJi3vAhdyWlvbtuMghbOj9exHNmGaKC5Gz1a9rql

