-- restricciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict HoZ1aMpEK8TgU77mZFCCQ75YBt6e4mzXkJ6Ksb6SAELdomm34W4Z8r6NQ5h96Mh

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
-- Name: tbaccesos fk_acceso_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbaccesos
    ADD CONSTRAINT fk_acceso_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbauditoriaacceso fk_auditacceso_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriaacceso
    ADD CONSTRAINT fk_auditacceso_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbauditoriadatos fk_auditdatos_auditacceso; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriadatos
    ADD CONSTRAINT fk_auditdatos_auditacceso FOREIGN KEY (idauditoriaacceso) REFERENCES seguridad.tbauditoriaacceso(idauditoriaacceso);


--
-- Name: tbauditoriadatos fk_auditdatos_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriadatos
    ADD CONSTRAINT fk_auditdatos_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbconfiguracionescorreos fk_configuracionemail_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbconfiguracionescorreos
    ADD CONSTRAINT fk_configuracionemail_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbgestionrolesroles fk_gestionrolrol_gestionrol; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionrolesroles
    ADD CONSTRAINT fk_gestionrolrol_gestionrol FOREIGN KEY (idgrol) REFERENCES seguridad.tbgestionroles(idgrol);


--
-- Name: tbgestionrolesroles fk_gestionrolrol_rol; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionrolesroles
    ADD CONSTRAINT fk_gestionrolrol_rol FOREIGN KEY (idrol) REFERENCES seguridad.tbroles(idrol);


--
-- Name: tbgestionusuariosroles fk_gestionusuariorol_gestionrol; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionusuariosroles
    ADD CONSTRAINT fk_gestionusuariorol_gestionrol FOREIGN KEY (idgrol) REFERENCES seguridad.tbgestionroles(idgrol);


--
-- Name: tbgestionusuariosroles fk_gestionusuariorol_gestionusuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionusuariosroles
    ADD CONSTRAINT fk_gestionusuariorol_gestionusuario FOREIGN KEY (idgusuario) REFERENCES seguridad.tbgestionusuarios(idgusuario);


--
-- Name: tblogoinstituciones fk_logoinstitucion_institucion; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tblogoinstituciones
    ADD CONSTRAINT fk_logoinstitucion_institucion FOREIGN KEY (idinstitucion) REFERENCES general.tbinstituciones(idinstitucion);


--
-- Name: tbusuariosgestionusuarios fk_usuariogestionusuario_gestionusuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosgestionusuarios
    ADD CONSTRAINT fk_usuariogestionusuario_gestionusuario FOREIGN KEY (idgusuario) REFERENCES seguridad.tbgestionusuarios(idgusuario);


--
-- Name: tbusuariosgestionusuarios fk_usuariogestionusuario_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosgestionusuarios
    ADD CONSTRAINT fk_usuariogestionusuario_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbusuariosroles fk_usuariorol_rol; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosroles
    ADD CONSTRAINT fk_usuariorol_rol FOREIGN KEY (idrol) REFERENCES seguridad.tbroles(idrol);


--
-- Name: tbusuariosroles fk_usuariorol_usuario; Type: FK CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosroles
    ADD CONSTRAINT fk_usuariorol_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- PostgreSQL database dump complete
--

\unrestrict HoZ1aMpEK8TgU77mZFCCQ75YBt6e4mzXkJ6Ksb6SAELdomm34W4Z8r6NQ5h96Mh

