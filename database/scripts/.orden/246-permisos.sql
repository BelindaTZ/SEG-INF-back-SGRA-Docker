-- permisos; esquema: academico
--
-- PostgreSQL database dump
--

\restrict psAnLh4oJt3Gg8k2eqoOzkt7t6XK3ZXkKqyxnfiC1AiEa6bpMkx3uaSlPzhoJBp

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
-- Name: TABLE tbareasacademicas; Type: ACL; Schema: academico; Owner: sgra_backup
--

GRANT SELECT,INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,UPDATE ON TABLE academico.tbareasacademicas TO role_administrador;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_estudiante;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_coordinador;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_docente;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_gestor_espacios_fisicos;
GRANT SELECT,DELETE ON TABLE academico.tbareasacademicas TO role_probando;
GRANT SELECT,INSERT ON TABLE academico.tbareasacademicas TO role_futbolista;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_barbaro10101;
GRANT SELECT ON TABLE academico.tbareasacademicas TO role_pruebaprese;


--
-- PostgreSQL database dump complete
--

\unrestrict psAnLh4oJt3Gg8k2eqoOzkt7t6XK3ZXkKqyxnfiC1AiEa6bpMkx3uaSlPzhoJBp

