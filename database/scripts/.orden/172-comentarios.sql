-- comentarios; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict mjecLJ4XjncbeI7gIlhZkzc6iGDaJhGnjOfygKiOM2cKpnoSYpCEfDRvKQzPtBT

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
-- Name: FUNCTION fn_credenciales_batch(p_idrol integer); Type: COMMENT; Schema: seguridad; Owner: sgra_backup
--

COMMENT ON FUNCTION seguridad.fn_credenciales_batch(p_idrol integer) IS 'Genera credenciales en lote para todos los usuarios sin acceso de un rol dado.
   Uso: SELECT * FROM seguridad.fn_credenciales_batch(4) → todos los Estudiantes nuevos.
   SELECT * FROM seguridad.fn_credenciales_batch() → todos los roles.';


--
-- PostgreSQL database dump complete
--

\unrestrict mjecLJ4XjncbeI7gIlhZkzc6iGDaJhGnjOfygKiOM2cKpnoSYpCEfDRvKQzPtBT

