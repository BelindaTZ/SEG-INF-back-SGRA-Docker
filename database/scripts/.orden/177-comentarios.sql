-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict u37dOaz31KPeVInK7dsRt51V52XdGOvrmyDB6KycQUuudWNbedkRErx04AJZvL6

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
-- Name: FUNCTION fn_generar_nombreusuario(p_nombres text, p_apellidos text); Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON FUNCTION seguridad.fn_generar_nombreusuario(p_nombres text, p_apellidos text) IS 'Genera un nombreusuario único para tbaccesos basado en nombres y apellidos del usuario.';


--
-- PostgreSQL database dump complete
--

\unrestrict u37dOaz31KPeVInK7dsRt51V52XdGOvrmyDB6KycQUuudWNbedkRErx04AJZvL6

