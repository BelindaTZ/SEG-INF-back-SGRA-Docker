-- permisos; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict vKG48k9CPLEvQ6aS4V67zqRdSVA2GNAtztMVfU1JToeU9cZPfq8uvTiJLEYD6md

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
-- Name: SEQUENCE tbdetallesrefuerzosprogramadas_iddetallerefuerzoprogramado_seq; Type: ACL; Schema: reforzamiento; Owner: sgra_backup
--

GRANT ALL ON SEQUENCE reforzamiento.tbdetallesrefuerzosprogramadas_iddetallerefuerzoprogramado_seq TO role_docente;
GRANT ALL ON SEQUENCE reforzamiento.tbdetallesrefuerzosprogramadas_iddetallerefuerzoprogramado_seq TO role_gestor_espacios_fisicos;
GRANT SELECT,USAGE ON SEQUENCE reforzamiento.tbdetallesrefuerzosprogramadas_iddetallerefuerzoprogramado_seq TO role_estudiante;


--
-- PostgreSQL database dump complete
--

\unrestrict vKG48k9CPLEvQ6aS4V67zqRdSVA2GNAtztMVfU1JToeU9cZPfq8uvTiJLEYD6md

