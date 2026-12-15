-- restricciones; esquema: seguridad
--
-- PostgreSQL database dump
--

\restrict ZErGuFYOpeM6qYu1g0bHGuir19DdPAdsLN7lDyyuETN5X1MsZJGQc4hgE5IRiqN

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
-- Name: tbaccesos tbaccesos_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbaccesos
    ADD CONSTRAINT tbaccesos_pkey PRIMARY KEY (idaccesso);


--
-- Name: tbauditoriaacceso tbauditoriaacceso_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriaacceso
    ADD CONSTRAINT tbauditoriaacceso_pkey PRIMARY KEY (idauditoriaacceso);


--
-- Name: tbauditoriadatos tbauditoriadatos_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbauditoriadatos
    ADD CONSTRAINT tbauditoriadatos_pkey PRIMARY KEY (idauditoria);


--
-- Name: tbconfiguracionescorreos tbconfiguracionescorreos_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbconfiguracionescorreos
    ADD CONSTRAINT tbconfiguracionescorreos_pkey PRIMARY KEY (idconfiguracioncorreo);


--
-- Name: tbgestionroles tbgestionroles_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionroles
    ADD CONSTRAINT tbgestionroles_pkey PRIMARY KEY (idgrol);


--
-- Name: tbgestionrolesroles tbgestionrolesroles_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionrolesroles
    ADD CONSTRAINT tbgestionrolesroles_pkey PRIMARY KEY (idgrolrol);


--
-- Name: tbgestionusuarios tbgestionusuarios_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionusuarios
    ADD CONSTRAINT tbgestionusuarios_pkey PRIMARY KEY (idgusuario);


--
-- Name: tbgestionusuariosroles tbgestionusuariosroles_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionusuariosroles
    ADD CONSTRAINT tbgestionusuariosroles_pkey PRIMARY KEY (idgusuariorol);


--
-- Name: tblogoinstituciones tblogoinstitucion_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tblogoinstituciones
    ADD CONSTRAINT tblogoinstitucion_pkey PRIMARY KEY (idlogoinstitucion);


--
-- Name: tbroles tbroles_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbroles
    ADD CONSTRAINT tbroles_pkey PRIMARY KEY (idrol);


--
-- Name: tbusuariosgestionusuarios tbusuariosgestionusuarios_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosgestionusuarios
    ADD CONSTRAINT tbusuariosgestionusuarios_pkey PRIMARY KEY (idusuariogusuario);


--
-- Name: tbusuariosroles tbusuariosroles_pkey; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosroles
    ADD CONSTRAINT tbusuariosroles_pkey PRIMARY KEY (idusuariorol);


--
-- Name: tbusuariosgestionusuarios uk57j9nq9utof2gxbjxg7yrybtg; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosgestionusuarios
    ADD CONSTRAINT uk57j9nq9utof2gxbjxg7yrybtg UNIQUE (idusuario);


--
-- Name: tbaccesos ukb5cd2594jombcg1isa946w8gg; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbaccesos
    ADD CONSTRAINT ukb5cd2594jombcg1isa946w8gg UNIQUE (idusuario);


--
-- Name: tbusuariosgestionusuarios ukksjiaq127rle1e087xolsrg2v; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbusuariosgestionusuarios
    ADD CONSTRAINT ukksjiaq127rle1e087xolsrg2v UNIQUE (idgusuario);


--
-- Name: tbgestionusuarios uknjqsroq2c5wc6j1hmu9afu61y; Type: CONSTRAINT; Schema: seguridad; Owner: sgra_backup
--

ALTER TABLE ONLY seguridad.tbgestionusuarios
    ADD CONSTRAINT uknjqsroq2c5wc6j1hmu9afu61y UNIQUE (usuario);


--
-- PostgreSQL database dump complete
--

\unrestrict ZErGuFYOpeM6qYu1g0bHGuir19DdPAdsLN7lDyyuETN5X1MsZJGQc4hgE5IRiqN

