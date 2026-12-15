-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict TpPwRMSRpcR0ZOodbbMh2ifgf6zF9RMC37YhD9j7TEu70lUso4GQN29aoA5zwCQ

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
-- Name: TABLE tbroles; Type: ACL; Schema: seguridad; Owner: sgra_backup
--

GRANT ALL ON TABLE seguridad.tbroles TO role_administrador;
GRANT SELECT ON TABLE seguridad.tbroles TO role_coordinador;
GRANT SELECT ON TABLE seguridad.tbroles TO sgra_app;


--
-- PostgreSQL database dump complete
--

\unrestrict TpPwRMSRpcR0ZOodbbMh2ifgf6zF9RMC37YhD9j7TEu70lUso4GQN29aoA5zwCQ

