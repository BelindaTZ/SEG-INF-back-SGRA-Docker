-- permisos; esquema: general
--
-- PostgreSQL database dump
--

\restrict O05tLVIsmuNgnk1vI5hvNkxsc74Rg5248Zk491kpohVuLJfmdhCuVEeGTTs9iB2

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
-- Name: SEQUENCE tbcanalesnotificaciones_idcanalnotificacion_seq; Type: ACL; Schema: general; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE general.tbcanalesnotificaciones_idcanalnotificacion_seq TO role_administrador;
GRANT SELECT,USAGE ON SEQUENCE general.tbcanalesnotificaciones_idcanalnotificacion_seq TO role_estudiante;
GRANT ALL ON SEQUENCE general.tbcanalesnotificaciones_idcanalnotificacion_seq TO role_coordinador;
GRANT SELECT,USAGE ON SEQUENCE general.tbcanalesnotificaciones_idcanalnotificacion_seq TO role_docente;
GRANT SELECT,USAGE ON SEQUENCE general.tbcanalesnotificaciones_idcanalnotificacion_seq TO role_gestor_espacios_fisicos;


--
-- PostgreSQL database dump complete
--

\unrestrict O05tLVIsmuNgnk1vI5hvNkxsc74Rg5248Zk491kpohVuLJfmdhCuVEeGTTs9iB2

