-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict WbIECSiTeFBRqRRyzGVfahQS97iLXvGk1c8oTHit4DcyS1aF59dRg6DLslKMTX5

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
-- Name: TABLE vw_gusuariosgroles; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.vw_gusuariosgroles TO role_administrador;
GRANT ALL ON TABLE seguridad.vw_gusuariosgroles TO sgra_app;
GRANT SELECT ON TABLE seguridad.vw_gusuariosgroles TO role_admin;


--
-- PostgreSQL database dump complete
--

\unrestrict WbIECSiTeFBRqRRyzGVfahQS97iLXvGk1c8oTHit4DcyS1aF59dRg6DLslKMTX5

