-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict FeQfyk5JN3lgI0Qh7bVv6X7vUJkQ9NdRi5RbCYPVYRUOpcrGDP2MBx7fUgXdMrT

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
-- Name: SEQUENCE tbtipossesiones_idtiposesion_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbtipossesiones_idtiposesion_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbtipossesiones_idtiposesion_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbtipossesiones_idtiposesion_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict FeQfyk5JN3lgI0Qh7bVv6X7vUJkQ9NdRi5RbCYPVYRUOpcrGDP2MBx7fUgXdMrT

