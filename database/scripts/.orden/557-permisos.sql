-- permisos; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict dTgYFwrzxEMb0DQVk8c3MtrvKfZmPx8gDPQ7vL5wc077FQGYFoLQLA7BW8aw1cC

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
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: seguridad; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA seguridad GRANT ALL ON SEQUENCES TO role_administrador;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: seguridad; Owner: sgra
--

ALTER DEFAULT PRIVILEGES FOR ROLE sgra IN SCHEMA seguridad GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLES TO role_administrador;


--
-- PostgreSQL database dump complete
--

\unrestrict dTgYFwrzxEMb0DQVk8c3MtrvKfZmPx8gDPQ7vL5wc077FQGYFoLQLA7BW8aw1cC

