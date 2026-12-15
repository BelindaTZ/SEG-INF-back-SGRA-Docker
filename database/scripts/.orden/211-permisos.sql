-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict gaLRvEnji3MBUS1u0f2bqkneuXdCYcbaz1kahxDSkUE1vDWRW2mA1FFFO3aHOXr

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
-- Name: FUNCTION fn_vlinteger_usuarioidusuario(p_usuario text); Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON FUNCTION seguridad.fn_vlinteger_usuarioidusuario(p_usuario text) TO l_pedro_gestor;
GRANT ALL ON FUNCTION seguridad.fn_vlinteger_usuarioidusuario(p_usuario text) TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict gaLRvEnji3MBUS1u0f2bqkneuXdCYcbaz1kahxDSkUE1vDWRW2mA1FFFO3aHOXr

