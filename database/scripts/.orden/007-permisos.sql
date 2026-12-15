-- permisos; esquema: -
--
-- PostgreSQL database dump
--

\restrict 5QgyUcs2CqznIfCZz7eVgWgliPXz4zz8Ru0rXZ1dQ4RgpzOEx31bnXrrfPMfoJA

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
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: azure_pg_admin
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO role_admin;
GRANT USAGE ON SCHEMA public TO sgra_app;
GRANT USAGE ON SCHEMA public TO role_administrador;
GRANT USAGE ON SCHEMA public TO sgra;
GRANT USAGE ON SCHEMA public TO sgra_backup;


--
-- PostgreSQL database dump complete
--

\unrestrict 5QgyUcs2CqznIfCZz7eVgWgliPXz4zz8Ru0rXZ1dQ4RgpzOEx31bnXrrfPMfoJA

