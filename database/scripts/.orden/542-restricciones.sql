-- restricciones; esquema: reforzamiento
--
-- PostgreSQL database dump
--

\restrict fJD4Q6XwgQlxWGnRuucpLFK7IaxtRie032U6ub02Z1MH1nPub4ktFZCLDMcbEqs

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

SET default_tablespace = '';

--
-- Name: tbareastrabajos tbareastrabajos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbareastrabajos
    ADD CONSTRAINT tbareastrabajos_pkey PRIMARY KEY (idareatrabajo);


--
-- Name: tbasistenciasrefuerzos tbasistenciasrefuerzos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbasistenciasrefuerzos
    ADD CONSTRAINT tbasistenciasrefuerzos_pkey PRIMARY KEY (idasistencia);


--
-- Name: tbdetallesrefuerzosprogramadas tbdetallesrefuerzosprogramadas_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdetallesrefuerzosprogramadas
    ADD CONSTRAINT tbdetallesrefuerzosprogramadas_pkey PRIMARY KEY (iddetallerefuerzoprogramado);


--
-- Name: tbdisponibilidaddocente tbdisponibilidaddocente_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente
    ADD CONSTRAINT tbdisponibilidaddocente_pkey PRIMARY KEY (iddisponibilidad);


--
-- Name: tbestadosrefuerzosprogramados tbestadosrefuerzosprogramados_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbestadosrefuerzosprogramados
    ADD CONSTRAINT tbestadosrefuerzosprogramados_pkey PRIMARY KEY (idestadorefuerzoprogramado);


--
-- Name: tbestadossolicitudesrefuerzos tbestadossolicitudesrefuerzos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbestadossolicitudesrefuerzos
    ADD CONSTRAINT tbestadossolicitudesrefuerzos_pkey PRIMARY KEY (idestadosolicitudrefuerzo);


--
-- Name: tbgestorareastrabajos tbgestorareastrabajos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbgestorareastrabajos
    ADD CONSTRAINT tbgestorareastrabajos_pkey PRIMARY KEY (idgestorareatrabajo);


--
-- Name: tbparticipantes tbparticipantes_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbparticipantes
    ADD CONSTRAINT tbparticipantes_pkey PRIMARY KEY (idparticipante);


--
-- Name: tbrecursosrefuerzosprogramados tbrecursosrefuerzosprogramados_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrecursosrefuerzosprogramados
    ADD CONSTRAINT tbrecursosrefuerzosprogramados_pkey PRIMARY KEY (idrecursorefuerzoprogramado);


--
-- Name: tbrecursossolicitudesrefuerzos tbrecursossolicitudesrefuerzos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrecursossolicitudesrefuerzos
    ADD CONSTRAINT tbrecursossolicitudesrefuerzos_pkey PRIMARY KEY (idrecursosolicitudrefuerzo);


--
-- Name: tbrefuerzospresenciales tbrefuerzospresenciales_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzospresenciales
    ADD CONSTRAINT tbrefuerzospresenciales_pkey PRIMARY KEY (idrefuerzopresencial);


--
-- Name: tbrefuerzosprogramados tbrefuerzosprogramados_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosprogramados
    ADD CONSTRAINT tbrefuerzosprogramados_pkey PRIMARY KEY (idrefuerzoprogramado);


--
-- Name: tbrefuerzosrealizados tbrefuerzosrealizados_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbrefuerzosrealizados
    ADD CONSTRAINT tbrefuerzosrealizados_pkey PRIMARY KEY (idrefuerzorealizado);


--
-- Name: tbsolicitudesrefuerzos tbsolicitudesrefuerzos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbsolicitudesrefuerzos
    ADD CONSTRAINT tbsolicitudesrefuerzos_pkey PRIMARY KEY (idsolicitudrefuerzo);


--
-- Name: tbtiposareastrabajos tbtiposareastrabajos_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbtiposareastrabajos
    ADD CONSTRAINT tbtiposareastrabajos_pkey PRIMARY KEY (idtipoareatrabajo);


--
-- Name: tbtipossesiones tbtipossesiones_pkey; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbtipossesiones
    ADD CONSTRAINT tbtipossesiones_pkey PRIMARY KEY (idtiposesion);


--
-- Name: tbestadosrefuerzosprogramados ukmk0covoau0hb8j9hagejdqsij; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbestadosrefuerzosprogramados
    ADD CONSTRAINT ukmk0covoau0hb8j9hagejdqsij UNIQUE (estadorefuerzoprogramado);


--
-- Name: tbgestorareastrabajos ukni8mapv0qep1by1878kh0iuj8; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbgestorareastrabajos
    ADD CONSTRAINT ukni8mapv0qep1by1878kh0iuj8 UNIQUE (idusuario);


--
-- Name: tbtipossesiones uko0ph74lffh53re4t233ej54av; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbtipossesiones
    ADD CONSTRAINT uko0ph74lffh53re4t233ej54av UNIQUE (tiposesion);


--
-- Name: tbestadossolicitudesrefuerzos uksaey28fwdbpavohyuehqtqg7s; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbestadossolicitudesrefuerzos
    ADD CONSTRAINT uksaey28fwdbpavohyuehqtqg7s UNIQUE (nombreestado);


--
-- Name: tbdisponibilidaddocente uq_disp_slot; Type: CONSTRAINT; Schema: reforzamiento; Owner: sgra_backup
--

ALTER TABLE ONLY reforzamiento.tbdisponibilidaddocente
    ADD CONSTRAINT uq_disp_slot UNIQUE (iddocente, idperiodo, diasemana, idfranjahoraria);


--
-- PostgreSQL database dump complete
--

\unrestrict fJD4Q6XwgQlxWGnRuucpLFK7IaxtRie032U6ub02Z1MH1nPub4ktFZCLDMcbEqs

