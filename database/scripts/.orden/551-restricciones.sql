-- restricciones; esquema: general
--
-- PostgreSQL database dump
--

\restrict XTvXJQnBTWnVfgUpdMTDnZ8vFYyJh22V85BVY8xTfVRBGryHiDjmuJEpyA3MmlI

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
-- Name: tbnotificaciones fk_notificacion_refuerzoprogramado; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbnotificaciones
    ADD CONSTRAINT fk_notificacion_refuerzoprogramado FOREIGN KEY (idrefuerzoprogramado) REFERENCES reforzamiento.tbrefuerzosprogramados(idrefuerzoprogramado);


--
-- Name: tbnotificaciones fk_notificacion_usuario; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbnotificaciones
    ADD CONSTRAINT fk_notificacion_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbpreferencias fk_preferencias_canal; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbpreferencias
    ADD CONSTRAINT fk_preferencias_canal FOREIGN KEY (idcanalnotificacion) REFERENCES general.tbcanalesnotificaciones(idcanalnotificacion);


--
-- Name: tbpreferencias fk_preferencias_usuario; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbpreferencias
    ADD CONSTRAINT fk_preferencias_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbprogramacionrespaldo fk_programacionrespaldo_usuario; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbprogramacionrespaldo
    ADD CONSTRAINT fk_programacionrespaldo_usuario FOREIGN KEY (idusuario) REFERENCES general.tbusuarios(idusuario);


--
-- Name: tbusuarios fk_usuario_genero; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbusuarios
    ADD CONSTRAINT fk_usuario_genero FOREIGN KEY (idgenero) REFERENCES general.tbgeneros(idgenero);


--
-- Name: tbusuarios fk_usuario_institucion; Type: FK CONSTRAINT; Schema: general; Owner: sgra_backup
--

ALTER TABLE ONLY general.tbusuarios
    ADD CONSTRAINT fk_usuario_institucion FOREIGN KEY (idinstitucion) REFERENCES general.tbinstituciones(idinstitucion);


--
-- PostgreSQL database dump complete
--

\unrestrict XTvXJQnBTWnVfgUpdMTDnZ8vFYyJh22V85BVY8xTfVRBGryHiDjmuJEpyA3MmlI

