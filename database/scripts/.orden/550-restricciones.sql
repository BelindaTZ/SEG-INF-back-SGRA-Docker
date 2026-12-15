-- restricciones; esquema: academico
--
-- PostgreSQL database dump
--

\restrict sNdc5TCIry2RenzIVktF0buP2ZJzZxDC40TFlODYIaATe65QZzYZxA12JPuhiOf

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
-- Name: tbasignaturacarreras fk_asignatiracarrera_carrera; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbasignaturacarreras
    ADD CONSTRAINT fk_asignatiracarrera_carrera FOREIGN KEY (idcarrera) REFERENCES academico.tbcarreras(idcarrera);


--
-- Name: tbasignaturacarreras fk_asignaturacarrera_asignatura; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbasignaturacarreras
    ADD CONSTRAINT fk_asignaturacarrera_asignatura FOREIGN KEY (idasignatura) REFERENCES academico.tbasignaturas(idasignatura);


--
-- Name: tbcarreras fk_carrera_areacademica; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcarreras
    ADD CONSTRAINT fk_carrera_areacademica FOREIGN KEY (idareaacademica) REFERENCES academico.tbareasacademicas(idareaacademica);


--
-- Name: tbcarreras fk_carrera_modalidad; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcarreras
    ADD CONSTRAINT fk_carrera_modalidad FOREIGN KEY (idmodalidad) REFERENCES academico.tbmodalidades(idmodalidad);


--
-- Name: tbclases fk_clases_asignaturas; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbclases
    ADD CONSTRAINT fk_clases_asignaturas FOREIGN KEY (idasignatura) REFERENCES academico.tbasignaturas(idasignatura);


--
-- Name: tbclases fk_clases_docentes; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbclases
    ADD CONSTRAINT fk_clases_docentes FOREIGN KEY (iddocente) REFERENCES academico.tbdocentes(iddocente);


--
-- Name: tbclases fk_clases_periodos; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbclases
    ADD CONSTRAINT fk_clases_periodos FOREIGN KEY (idperiodo) REFERENCES academico.tbperiodos(idperiodo);


--
-- Name: tbcoordinaciones fk_coordinaciones_carreras; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcoordinaciones
    ADD CONSTRAINT fk_coordinaciones_carreras FOREIGN KEY (idcarrera) REFERENCES academico.tbcarreras(idcarrera);


--
-- Name: tbcoordinaciones fk_coordinaciones_usuarios; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbcoordinaciones
    ADD CONSTRAINT fk_coordinaciones_usuarios FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbdetallematricula fk_detallematricula_asignaturas; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdetallematricula
    ADD CONSTRAINT fk_detallematricula_asignaturas FOREIGN KEY (idasignatura) REFERENCES academico.tbasignaturas(idasignatura);


--
-- Name: tbdetallematricula fk_detallematricula_matriculas; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdetallematricula
    ADD CONSTRAINT fk_detallematricula_matriculas FOREIGN KEY (idmatricula) REFERENCES academico.tbmatriculas(idmatricula);


--
-- Name: tbclases fk_detallematricula_paralelo; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbclases
    ADD CONSTRAINT fk_detallematricula_paralelo FOREIGN KEY (idparalelo) REFERENCES academico.tbparalelos(idparalelo);


--
-- Name: tbdetallematricula fk_detallematricula_paralelo; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdetallematricula
    ADD CONSTRAINT fk_detallematricula_paralelo FOREIGN KEY (idparalelo) REFERENCES academico.tbparalelos(idparalelo);


--
-- Name: tbdocentes fk_docentes_usuarios; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbdocentes
    ADD CONSTRAINT fk_docentes_usuarios FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbestudiantes fk_estudiantes_carreras; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbestudiantes
    ADD CONSTRAINT fk_estudiantes_carreras FOREIGN KEY (idcarrera) REFERENCES academico.tbcarreras(idcarrera);


--
-- Name: tbestudiantes fk_estudiantes_usuarios; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbestudiantes
    ADD CONSTRAINT fk_estudiantes_usuarios FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbhorarioclases fk_horarioclases_clases; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbhorarioclases
    ADD CONSTRAINT fk_horarioclases_clases FOREIGN KEY (idclases) REFERENCES academico.tbclases(idclase);


--
-- Name: tbhorarioclases fk_horarioclases_franjas; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbhorarioclases
    ADD CONSTRAINT fk_horarioclases_franjas FOREIGN KEY (idfranjahorario) REFERENCES academico.tbfranjashorarias(idfranjahoraria);


--
-- Name: tbhorarioclases fk_horarioclases_periodos; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbhorarioclases
    ADD CONSTRAINT fk_horarioclases_periodos FOREIGN KEY (idperiodo) REFERENCES academico.tbperiodos(idperiodo);


--
-- Name: tbmatriculas fk_matriculas_estudiantes; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbmatriculas
    ADD CONSTRAINT fk_matriculas_estudiantes FOREIGN KEY (idestudiante) REFERENCES academico.tbestudiantes(idestudiante);


--
-- Name: tbmatriculas fk_matriculas_periodos; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbmatriculas
    ADD CONSTRAINT fk_matriculas_periodos FOREIGN KEY (idperiodo) REFERENCES academico.tbperiodos(idperiodo);


--
-- Name: tbareasacademicas fk_tbareasacademicas_tbinstituciones; Type: FK CONSTRAINT; Schema: academico; Owner: sgra_backup
--

ALTER TABLE ONLY academico.tbareasacademicas
    ADD CONSTRAINT fk_tbareasacademicas_tbinstituciones FOREIGN KEY (idinstitucion) REFERENCES general.tbinstituciones(idinstitucion);


--
-- PostgreSQL database dump complete
--

\unrestrict sNdc5TCIry2RenzIVktF0buP2ZJzZxDC40TFlODYIaATe65QZzYZxA12JPuhiOf

