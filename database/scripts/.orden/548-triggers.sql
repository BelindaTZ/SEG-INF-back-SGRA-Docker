-- triggers; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict nDCmaKEkHevpc3Rnsv76lhdR7xgS7QdhoD6nHv2V7NgaqplFjZGThzG3nNlcldJ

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
-- Name: tbasistenciasrefuerzos tg_in_up_del_auditar_asistenciasrefuerzos; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_asistenciasrefuerzos AFTER INSERT OR DELETE OR UPDATE ON reforzamiento.tbasistenciasrefuerzos FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbasistenciasrefuerzos();


--
-- Name: tbdetallesrefuerzosprogramadas tg_in_up_del_auditar_detallesrefuerzosprogramadas; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_detallesrefuerzosprogramadas AFTER INSERT OR DELETE OR UPDATE ON reforzamiento.tbdetallesrefuerzosprogramadas FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbdetallesrefuerzosprogramadas();


--
-- Name: tbestadosrefuerzosprogramados tg_in_up_del_auditar_estadosrefuerzosprogramados; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_estadosrefuerzosprogramados AFTER INSERT OR DELETE OR UPDATE ON reforzamiento.tbestadosrefuerzosprogramados FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbestadosrefuerzosprogramados();


--
-- Name: tbestadossolicitudesrefuerzos tg_in_up_del_auditar_estadossolicitudesrefuerzos; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_estadossolicitudesrefuerzos AFTER INSERT OR DELETE OR UPDATE ON reforzamiento.tbestadossolicitudesrefuerzos FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbestadossolicitudesrefuerzos();


--
-- Name: tbrefuerzospresenciales tg_in_up_del_auditar_refuerzopresencial; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_refuerzopresencial AFTER INSERT OR DELETE OR UPDATE ON reforzamiento.tbrefuerzospresenciales FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbrefuerzospresenciales();


--
-- Name: tbrefuerzosprogramados tg_in_up_del_auditar_refuerzosprogramados; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_refuerzosprogramados AFTER INSERT OR DELETE OR UPDATE ON reforzamiento.tbrefuerzosprogramados FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbrefuerzosprogramados();


--
-- Name: tbrefuerzosrealizados tg_in_up_del_auditar_refuerzosrealizados; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_refuerzosrealizados AFTER INSERT OR DELETE OR UPDATE ON reforzamiento.tbrefuerzosrealizados FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbrefuerzosrealizados();


--
-- Name: tbsolicitudesrefuerzos tg_in_up_del_auditar_solicitudesrefuerzos; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_solicitudesrefuerzos AFTER INSERT OR DELETE OR UPDATE ON reforzamiento.tbsolicitudesrefuerzos FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbsolicitudesrefuerzos();


--
-- Name: tbtiposareastrabajos tg_in_up_del_auditar_tiposareastrabajos; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_tiposareastrabajos AFTER INSERT OR DELETE OR UPDATE ON reforzamiento.tbtiposareastrabajos FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbtiposareastrabajos();


--
-- Name: tbtipossesiones tg_in_up_del_auditar_tipossesiones; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_tipossesiones AFTER INSERT OR DELETE OR UPDATE ON reforzamiento.tbtipossesiones FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbtipossesiones();


--
-- Name: tbparticipantes tg_up_del_auditar_participantes; Type: TRIGGER; Schema: reforzamiento; Owner: sgra_backup
--

CREATE TRIGGER tg_up_del_auditar_participantes AFTER DELETE OR UPDATE ON reforzamiento.tbparticipantes FOR EACH ROW EXECUTE FUNCTION reforzamiento.fn_tg_auditoriadatos_tbparticipantes();


--
-- PostgreSQL database dump complete
--

\unrestrict nDCmaKEkHevpc3Rnsv76lhdR7xgS7QdhoD6nHv2V7NgaqplFjZGThzG3nNlcldJ

