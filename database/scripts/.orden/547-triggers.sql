-- triggers; esquema: general
--
-- PostgreSQL database dump
--

\restrict ixPK0bJhxwz82jjMsvxGHbQbdgnOviWFnWqYi9gLqXTajpF8Tdo8hc7NIX2C73E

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
-- Name: tbcanalesnotificaciones tg_in_up_del_auditar_canalesnotificaciones; Type: TRIGGER; Schema: general; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_canalesnotificaciones AFTER INSERT OR DELETE OR UPDATE ON general.tbcanalesnotificaciones FOR EACH ROW EXECUTE FUNCTION general.fn_tg_auditoriadatos_tbcanalesnotificaciones();


--
-- Name: tbgeneros tg_in_up_del_auditar_generos; Type: TRIGGER; Schema: general; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_generos AFTER INSERT OR DELETE OR UPDATE ON general.tbgeneros FOR EACH ROW EXECUTE FUNCTION general.fn_tg_auditoriadatos_tbgeneros();


--
-- Name: tbinstituciones tg_in_up_del_auditar_instituciones; Type: TRIGGER; Schema: general; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_instituciones AFTER INSERT OR DELETE OR UPDATE ON general.tbinstituciones FOR EACH ROW EXECUTE FUNCTION general.fn_tg_auditoriadatos_tbinstituciones();


--
-- Name: tbusuarios tg_in_up_del_auditar_usuarios; Type: TRIGGER; Schema: general; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_usuarios AFTER DELETE OR UPDATE ON general.tbusuarios FOR EACH ROW EXECUTE FUNCTION general.fn_tg_auditoriadatos_tbusuarios();


--
-- PostgreSQL database dump complete
--

\unrestrict ixPK0bJhxwz82jjMsvxGHbQbdgnOviWFnWqYi9gLqXTajpF8Tdo8hc7NIX2C73E

