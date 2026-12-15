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

