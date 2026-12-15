-- restricciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict jj2Zfszi6cCddULEO3ux5ztfgiCEhtz7rFaBqpc4DhWBC7xIrCXPnYdD6eBIQvx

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
-- Name: tbareastrabajos fk_areatrabajo_areaacademica; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbareastrabajos
    ADD CONSTRAINT fk_areatrabajo_areaacademica FOREIGN KEY (idareaacademica) REFERENCES academico.tbareasacademicas(idareaacademica);


--
-- Name: tbareastrabajos fk_areatrabajo_tipoareatrabajo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbareastrabajos
    ADD CONSTRAINT fk_areatrabajo_tipoareatrabajo FOREIGN KEY (idtipoareatrabajo) REFERENCES reforzamiento.tbtiposareastrabajos(idtipoareatrabajo);


--
-- Name: tbasistenciasrefuerzos fk_asistencia_participante; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbasistenciasrefuerzos
    ADD CONSTRAINT fk_asistencia_participante FOREIGN KEY (idparticipante) REFERENCES reforzamiento.tbparticipantes(idparticipante);


--
-- Name: tbasistenciasrefuerzos fk_asistencia_programado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbasistenciasrefuerzos
    ADD CONSTRAINT fk_asistencia_programado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado) NOT VALID;


--
-- Name: tbdetallesrefuerzosprogramadas fk_detallerefuerzoprogramado_refuerzoprogramado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdetallesrefuerzosprogramadas
    ADD CONSTRAINT fk_detallerefuerzoprogramado_refuerzoprogramado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado);


--
-- Name: tbdetallesrefuerzosprogramadas fk_detallerefuerzoprogramado_solicitudrefuerzo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdetallesrefuerzosprogramadas
    ADD CONSTRAINT fk_detallerefuerzoprogramado_solicitudrefuerzo FOREIGN KEY (idsolicitudrefuerzo) REFERENCES reforzamiento.tbsolicitudesrefuerzos(idsolicitudrefuerzo);


--
-- Name: tbdisponibilidaddocente fk_disp_docente; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente
    ADD CONSTRAINT fk_disp_docente FOREIGN KEY (iddocente) REFERENCES academico.tbdocentes(iddocente);


--
-- Name: tbdisponibilidaddocente fk_disp_franja; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente
    ADD CONSTRAINT fk_disp_franja FOREIGN KEY (idfranjahoraria) REFERENCES academico.tbfranjashorarias(idfranjahoraria);


--
-- Name: tbdisponibilidaddocente fk_disp_periodo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente
    ADD CONSTRAINT fk_disp_periodo FOREIGN KEY (idperiodo) REFERENCES academico.tbperiodos(idperiodo);


--
-- Name: tbgestorareastrabajos fk_gestorareatrabajo_areaacademica; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbgestorareastrabajos
    ADD CONSTRAINT fk_gestorareatrabajo_areaacademica FOREIGN KEY (idareaacademica) REFERENCES academico.tbareasacademicas(idareaacademica);


--
-- Name: tbgestorareastrabajos fk_gestorareatrabajo_usuario; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbgestorareastrabajos
    ADD CONSTRAINT fk_gestorareatrabajo_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbparticipantes fk_participantes_estudiante; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbparticipantes
    ADD CONSTRAINT fk_participantes_estudiante FOREIGN KEY (idestudiante) REFERENCES academico.tbestudiantes(idestudiante);


--
-- Name: tbparticipantes fk_participantes_solicitud; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbparticipantes
    ADD CONSTRAINT fk_participantes_solicitud FOREIGN KEY (idsolicitudrefuerzo) REFERENCES reforzamiento.tbsolicitudesrefuerzos(idsolicitudrefuerzo);


--
-- Name: tbrefuerzospresenciales fk_presencial_areatrabajo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzospresenciales
    ADD CONSTRAINT fk_presencial_areatrabajo FOREIGN KEY (idareatrabajo) REFERENCES reforzamiento.tbareastrabajos(idareatrabajo);


--
-- Name: tbrefuerzospresenciales fk_presencial_programado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzospresenciales
    ADD CONSTRAINT fk_presencial_programado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado);


--
-- Name: tbrefuerzospresenciales fk_presencial_tipoareatrabajo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzospresenciales
    ADD CONSTRAINT fk_presencial_tipoareatrabajo FOREIGN KEY (idtipoareatrabajo) REFERENCES reforzamiento.tbtiposareastrabajos(idtipoareatrabajo);


--
-- Name: tbrecursosrefuerzosprogramados fk_recursosolicitudrefuerzo_refuerzoprogramado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrecursosrefuerzosprogramados
    ADD CONSTRAINT fk_recursosolicitudrefuerzo_refuerzoprogramado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado);


--
-- Name: tbrecursossolicitudesrefuerzos fk_recursosolicitudrefuerzo_solicitudrefuerzo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrecursossolicitudesrefuerzos
    ADD CONSTRAINT fk_recursosolicitudrefuerzo_solicitudrefuerzo FOREIGN KEY (idsolicitudrefuerzo) REFERENCES reforzamiento.tbsolicitudesrefuerzos(idsolicitudrefuerzo);


--
-- Name: tbrefuerzosprogramados fk_refuerzoprogramado_estadorefuerzoprogramado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosprogramados
    ADD CONSTRAINT fk_refuerzoprogramado_estadorefuerzoprogramado FOREIGN KEY (idestadorefuerzoprogramado) REFERENCES reforzamiento.tbestadosrefuerzosprogramados(idestadorefuerzoprogramado);


--
-- Name: tbrefuerzosprogramados fk_refuerzoprogramado_franjahoraria; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosprogramados
    ADD CONSTRAINT fk_refuerzoprogramado_franjahoraria FOREIGN KEY (idfranjahoraria) REFERENCES academico.tbfranjashorarias(idfranjahoraria);


--
-- Name: tbrefuerzosprogramados fk_refuerzoprogramado_modalidad; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosprogramados
    ADD CONSTRAINT fk_refuerzoprogramado_modalidad FOREIGN KEY (idmodalidad) REFERENCES academico.tbmodalidades(idmodalidad);


--
-- Name: tbrefuerzosprogramados fk_refuerzoprogramado_tiposesion; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosprogramados
    ADD CONSTRAINT fk_refuerzoprogramado_tiposesion FOREIGN KEY (idtiposesion) REFERENCES reforzamiento.tbtipossesiones(idtiposesion);


--
-- Name: tbrefuerzosrealizados fk_refuerzorealizado_refuerzoprogramado; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosrealizados
    ADD CONSTRAINT fk_refuerzorealizado_refuerzoprogramado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado);


--
-- Name: tbsolicitudesrefuerzos fk_sol_franja_preferida; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_sol_franja_preferida FOREIGN KEY (idfranjahoraria_preferida) REFERENCES academico.tbfranjashorarias(idfranjahoraria);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_asignatura; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_asignatura FOREIGN KEY (idasignatura) REFERENCES academico.tbasignaturas(idasignatura);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_docente; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_docente FOREIGN KEY (iddocente) REFERENCES academico.tbdocentes(iddocente);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_estadosolicitudrefuerzo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_estadosolicitudrefuerzo FOREIGN KEY (idestadosolicitudrefuerzo) REFERENCES reforzamiento.tbestadossolicitudesrefuerzos(idestadosolicitudrefuerzo);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_estudiante; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_estudiante FOREIGN KEY (idestudiante) REFERENCES academico.tbestudiantes(idestudiante);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_periodo; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_periodo FOREIGN KEY (idperiodo) REFERENCES academico.tbperiodos(idperiodo);


--
-- Name: tbsolicitudesrefuerzos fk_solicitudrefuerzo_tiposesion; Type: FK CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT fk_solicitudrefuerzo_tiposesion FOREIGN KEY (idtiposesion) REFERENCES reforzamiento.tbtipossesiones(idtiposesion);


--
-- PostgreSQL database dump complete
--

\unrestrict jj2Zfszi6cCddULEO3ux5ztfgiCEhtz7rFaBqpc4DhWBC7xIrCXPnYdD6eBIQvx

