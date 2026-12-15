-- triggers; esquema: academico
--
-- PostgreSQL database dump
--

\restrict N7MIfs40qgKDCmr2gwTIoFu1MZdWjL6zsxQE49s598Fnfj1WzVwvXHRhGmsk5c8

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
-- Name: tbareasacademicas tg_in_up_del_auditar_areasacademicas; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_areasacademicas AFTER INSERT OR DELETE OR UPDATE ON academico.tbareasacademicas FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbareasacademicas();


--
-- Name: tbasignaturacarreras tg_in_up_del_auditar_asignaturacarreras; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_asignaturacarreras AFTER INSERT OR DELETE OR UPDATE ON academico.tbasignaturacarreras FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbasignaturacarreras();


--
-- Name: tbasignaturas tg_in_up_del_auditar_asignaturas; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_asignaturas AFTER INSERT OR DELETE OR UPDATE ON academico.tbasignaturas FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbasignaturas();


--
-- Name: tbcarreras tg_in_up_del_auditar_carreras; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_carreras AFTER INSERT OR DELETE OR UPDATE ON academico.tbcarreras FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbcarreras();


--
-- Name: tbclases tg_in_up_del_auditar_clases; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_clases AFTER INSERT OR DELETE OR UPDATE ON academico.tbclases FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbclases();


--
-- Name: tbdetallematricula tg_in_up_del_auditar_detallematricula; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_detallematricula AFTER INSERT OR DELETE OR UPDATE ON academico.tbdetallematricula FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbdetallematricula();


--
-- Name: tbdocentes tg_in_up_del_auditar_docentes; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_docentes AFTER DELETE OR UPDATE ON academico.tbdocentes FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbdocentes();


--
-- Name: tbestudiantes tg_in_up_del_auditar_estudiantes; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_estudiantes AFTER DELETE OR UPDATE ON academico.tbestudiantes FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbestudiantes();


--
-- Name: tbmatriculas tg_in_up_del_auditar_matriculas; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_matriculas AFTER INSERT OR DELETE OR UPDATE ON academico.tbmatriculas FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbmatriculas();


--
-- Name: tbmodalidades tg_in_up_del_auditar_modalidades; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_modalidades AFTER INSERT OR DELETE OR UPDATE ON academico.tbmodalidades FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbmodalidades();


--
-- Name: tbparalelos tg_in_up_del_auditar_paralelos; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_paralelos AFTER INSERT OR DELETE OR UPDATE ON academico.tbparalelos FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbparalelos();


--
-- Name: tbperiodos tg_in_up_del_auditar_periodos; Type: TRIGGER; Schema: academico; Owner: sgra_backup
--

CREATE TRIGGER tg_in_up_del_auditar_periodos AFTER INSERT OR DELETE OR UPDATE ON academico.tbperiodos FOR EACH ROW EXECUTE FUNCTION academico.fn_tg_auditoriadatos_tbperiodos();


--
-- PostgreSQL database dump complete
--

\unrestrict N7MIfs40qgKDCmr2gwTIoFu1MZdWjL6zsxQE49s598Fnfj1WzVwvXHRhGmsk5c8

