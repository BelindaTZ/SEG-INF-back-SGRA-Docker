-- triggers; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict gsr3y7ZBWNMk8nbfTR7onPwdgn8pAw59dap7kZe68S7I0G6du6G2G61CRvEa30i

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
-- Name: tbconfiguracionescorreos tg_in_up_del_auditar_configuracionescorreos; Type: TRIGGER; Schema: seguridad; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_configuracionescorreos AFTER INSERT OR DELETE OR UPDATE ON seguridad.tbconfiguracionescorreos FOR EACH ROW EXECUTE FUNCTION seguridad.fn_tg_auditoriadatos_tbconfiguracionescorreos();


--
-- Name: tbgestionroles tg_in_up_del_auditar_gestionroles; Type: TRIGGER; Schema: seguridad; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_gestionroles AFTER INSERT OR DELETE OR UPDATE ON seguridad.tbgestionroles FOR EACH ROW EXECUTE FUNCTION seguridad.fn_tg_auditoriadatos_tbgestionroles();


--
-- Name: tbgestionrolesroles tg_in_up_del_auditar_gestionrolesroles; Type: TRIGGER; Schema: seguridad; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_gestionrolesroles AFTER INSERT OR DELETE OR UPDATE ON seguridad.tbgestionrolesroles FOR EACH ROW EXECUTE FUNCTION seguridad.fn_tg_auditoriadatos_tbgestionrolesroles();


--
-- Name: tbgestionusuarios tg_in_up_del_auditar_gestionusuarios; Type: TRIGGER; Schema: seguridad; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_gestionusuarios AFTER DELETE OR UPDATE ON seguridad.tbgestionusuarios FOR EACH ROW EXECUTE FUNCTION seguridad.fn_tg_auditoriadatos_tbgestionusuarios();


--
-- PostgreSQL database dump complete
--

\unrestrict gsr3y7ZBWNMk8nbfTR7onPwdgn8pAw59dap7kZe68S7I0G6du6G2G61CRvEa30i

